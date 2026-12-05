#!/usr/bin/env python3
"""peaks.py — pré-computa picos de waveform de um arquivo de áudio (dado NOSSO, gerado localmente).

Uso: peaks.py <audio> <saida.json> [n_buckets=720]

Decodifica com ffmpeg p/ PCM mono 16 kHz e grava JSON:
  {"duration": <s>, "peaks": [<0..1> x n_buckets], "buckets": n}
Os picos são normalizados pelo pico global (teto 1.0). Determinístico: o mesmo
áudio gera sempre o mesmo JSON — a composição (HyperFrames/wavesurfer ou canvas)
desenha a onda a partir deste JSON dirigida pela timeline, nunca pelo relógio.
"""
import json
import struct
import subprocess
import sys

SR = 16000


def main() -> int:
    if len(sys.argv) < 3:
        print(__doc__)
        return 2
    src, out = sys.argv[1], sys.argv[2]
    n = int(sys.argv[3]) if len(sys.argv) > 3 else 720

    dur = float(subprocess.run(
        ["ffprobe", "-v", "error", "-show_entries", "format=duration",
         "-of", "csv=p=0", src],
        capture_output=True, text=True, check=True).stdout.strip())

    raw = subprocess.run(
        ["ffmpeg", "-v", "error", "-i", src, "-ac", "1", "-ar", str(SR),
         "-f", "s16le", "-"],
        capture_output=True, check=True).stdout
    samples = struct.unpack(f"<{len(raw) // 2}h", raw)
    total = len(samples)
    if total == 0:
        print("sem amostras decodificadas", file=sys.stderr)
        return 1

    peaks = []
    per = total / n
    gmax = 0
    vals = []
    for i in range(n):
        a = int(i * per)
        b = max(a + 1, int((i + 1) * per))
        m = max(abs(s) for s in samples[a:b])
        vals.append(m)
        gmax = max(gmax, m)
    peaks = [round(v / gmax, 4) if gmax else 0.0 for v in vals]

    with open(out, "w") as f:
        json.dump({"source": src, "duration": round(dur, 3),
                   "buckets": n, "peaks": peaks}, f)
    print(f"OK {out}: {n} buckets, duração {dur:.2f}s, pico global {gmax}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
