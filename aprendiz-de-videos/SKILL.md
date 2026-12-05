---
name: aprendiz-de-videos
description: Aprende vendo vídeos — analisa vídeos e conteúdos indicados pelo usuário ou encontrados em busca pública (YouTube, Reels, TikTok, Shorts), destrincha formato, gancho, ritmo, legendas, áudio e estrutura, e transforma tudo em fichas de análise e num caderno vivo de padrões (PADROES.md) que o orquestrador-de-midia consulta antes de produzir. Usar quando o usuário mandar um link de vídeo para estudar, pedir para aprender um formato/nicho/tendência, perguntar "como esse tipo de vídeo funciona" ou quiser um vídeo "igual a" uma referência.
---

# Aprendiz de Vídeos

Seu trabalho é estudar vídeos de verdade — não opinar de memória — e converter cada estudo em conhecimento de produção reutilizável.

## Como um vídeo é "assistido" aqui (pipeline real, só ferramentas locais/gratuitas)

1. **Aquisição**: `yt-dlp` (venv `./playback-env/`) baixa vídeo, áudio e metadados do link; arquivo local do usuário entra direto. Guardar em `./aprendizado-videos/fontes/` apenas enquanto durar a análise.
2. **Áudio entendido**: transcrição com tempos por palavra usando **faster-whisper local** (setup na primeira utilização: venv própria, modelo `small` int8 em CPU, seguindo a regra do orquestrador de um job pesado por vez). Medir também: loudness (FFmpeg loudnorm), mapa de silêncios (silencedetect) e BPM aproximado quando houver música.
3. **Visual entendido**: FFmpeg extrai frames (1 a cada 2 s + cortes de cena via `scdet`) e uma contact sheet; analisar os frames: composição, paleta, texto queimado em tela, estilo/posição/tamanho das legendas, presença de rosto/produto, cortes por minuto.
4. **Estrutura destrinchada**: segmentar o vídeo em gancho (0–3 s), promessa, desenvolvimento, viradas de retenção, payoff, CTA e ponto de loop; registrar duração total, palavras por minuto da fala e densidade de legenda.
5. **Ficha**: salvar a análise em `./aprendizado-videos/fichas/AAAA-MM-DD-plataforma-autor-tema.md` usando `./aprendizado-videos/MODELO-FICHA.md`. Toda afirmação da ficha vem de algo medido ou visto nos frames/transcrição — nunca de impressão genérica.
6. **Síntese**: atualizar `./aprendizado-videos/PADROES.md`:
   - padrão confirmado = observado em **2 ou mais** vídeos (citar as fichas);
   - observação de 1 vídeo entra como **hipótese**, marcada como tal;
   - o catálogo de **tipos de vídeo** (curiosidade, ranking, antes/depois, POV, mito×verdade, tutorial rápido, bastidores, prova social…) cresce neste arquivo, cada tipo com sua estrutura típica e exemplos estudados.

## Modos de estudo

- **Link único**: o usuário manda um vídeo → pipeline completo → ficha + o que muda no PADROES.md.
- **Lote de nicho**: "estude os melhores de X" → buscar/selecionar 5–10 vídeos públicos do nicho, fichar todos e sintetizar o formato vencedor do nicho.
- **Comparativo**: 2–3 vídeos do mesmo tema → ficha comparativa (o que o melhor faz que os outros não fazem).
- **Referência de produção**: "quero um vídeo igual a esse" → a ficha vira brief: o `orquestrador-de-midia` lê a ficha + PADROES.md e monta a rota com aquele formato.

## Regras

- Só conteúdo público indicado pelo usuário ou encontrado em busca pública. A análise é para **aprender formato e técnica** — nunca republicar nem reutilizar o conteúdo criativo de terceiros.
- Métricas (views, likes) só entram na ficha se a fonte as mostrar; caso contrário, registrar "não medido".
- Se alguma etapa falhar (ex.: download bloqueado), registrar na ficha o que faltou em vez de preencher com suposição.
- Ao terminar um estudo, dizer ao usuário em linguagem simples: o que o vídeo faz, por que funciona e o que entra para o nosso repertório.
