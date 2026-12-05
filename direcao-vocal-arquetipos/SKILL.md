---
name: direcao-vocal-arquetipos
description: Direção de voz por arquétipos da oratória — define o arquétipo de cada personagem/narrador e traduz em direção executável: no ElevenLabs v4 (motor único de locução desde 2026-11-07 — decisão do usuário: sempre ElevenLabs, sem exceção) por etiquetas de emoção + pontuação + stability/similarity, conforme a referência canônica LINGUAGEM-V4.md desta skill; os parâmetros dos motores locais (Kokoro, Chatterbox) ficam só como referência histórica de tradução — motores descontinuados. Inclui marcação de roteiro, arco emocional por cena e QC de escuta/transcrição. Usar ao escalar vozes de personagens, dirigir narrações ou melhorar a entrega de falas em séries e vídeos.
---

# Direção Vocal por Arquétipos da Oratória

Voz sem direção soa igual em toda cena. Esta skill transforma **arquétipo**
(em `arquetipos`) + **oratória** (em `oratoria`) em decisões concretas de
voz: timbre, ritmo, energia, pausas e masterização — por personagem e por ato.

## Princípio
Toda fala tem três camadas:
1. **Arquétipo** — quem fala (Sábio, Profeta, Discípulo, Arauto...).
2. **Intenção da cena** — ensinar, argumentar, confessar, consolar, proclamar.
3. **Entrega** — parâmetros do motor + marcação do texto. A mesma voz muda
   de entrega conforme a intenção; o timbre não muda (identidade do personagem).

## Arquétipos vocais (receitas base)
| Arquétipo | Timbre | Ritmo | Energia | Uso |
|---|---|---|---|---|
| Sábio/Ancião | grave, quente | lento, pausas longas | contida, peso por palavra | mentores, Paulo |
| Profeta | grave, firme | frases curtas, cortes secos | alta contida, denúncia | advertências, confronto |
| Discípulo/Testemunha | médio, claro | natural, curioso | média, sobe nas perguntas | quem aprende e relata, Lucas |
| Arauto/Apresentador | projetado | marcado, cadenciado | alta | aberturas, chamadas |
| Consolador | suave, próximo | lento, respiros audíveis | baixa, íntima | luto, conforto |
| Narrador Documental | neutro quente | constante | média-baixa | narração de apoio |

## Tradução para o ElevenLabs v4 (MOTOR ÚNICO de locução)

Desde 2026-11-07, **toda locução é `eleven_v4`, sem exceção** (de
2026-11-05 a 2026-11-07 o v4 já era o padrão das propagandas; os
motores locais foram descontinuados de vez). Nesse motor
**não existem `style` nem `speaker_boost`** — a direção é **etiquetas de
emoção no texto + pontuação como partitura + `stability`/`similarity`**.
A referência completa (sintaxe, vocabulário provado, receitas por
arquétipo, riscos) é **[LINGUAGEM-V4.md](LINGUAGEM-V4.md)**, nesta mesma
pasta — leia antes de dirigir qualquer peça. Mapa rápido:

| Arquétipo | Voz sugerida (ponto de partida) | Stability | Etiquetas-âncora |
|---|---|---|---|
| Sábio/Ancião | voz masculina grave | 0.50–0.60 | `[sereno, profundo]`, `[firme, sereno]` |
| Profeta | voz masculina grave | 0.45–0.55 | `[firme, solene]`, `[proclamando]` |
| Discípulo/Testemunha | voz masculina média, clara | 0.40–0.50 | `[curioso]`, `[admirado]` |
| Arauto/Apresentador | voz masculina projetada | 0.45 ★ | `[confiante, direto]`, `[confiante, caloroso]` |
| Consolador | voz feminina suave · voz masculina suave | 0.45–0.55 | `[carinhosa]`, `[sussurrando]` |
| Narrador Documental | voz neutra quente | 0.45–0.55 | poucas: `[sereno]`, `[contemplativo]` |
| Apresentador Show | voz animada · voz masculina média | 0.35–0.45 | `[empolgado]`, `[provocando]` |
| Vendedor Entusiasta | voz animada · voz masculina projetada | 0.35–0.45 | `[empolgado, convidativo]`, `[firme, orgulhoso]` |
| Anfitriã Acolhedora | voz feminina natural | 0.40 ★ | arco `[fofocando]`→`[rindo]`→`[orgulhosa]` |

(★ = valor de referência medido; receitas completas dos 13 arquétipos
no LINGUAGEM-V4.md §6.) **Princípio (usuário, 2026-11-06): arquétipo é
DIREÇÃO, não voz — a mesma voz faz todos os arquétipos; a coluna de
vozes acima é sugestão de ponto de partida, nunca amarração**
(formulação completa e fronteira honesta — direção não muda timbre nem
idade da voz — no LINGUAGEM-V4.md §6). **E o padrão das peças é arco de
arquétipos:** ao desenhar uma peça, montar o **mapa cena → arquétipo**
no arquivo de direção antes de gerar — a voz é a mesma; quem muda é a
postura por cena (abertura, demonstração, clímax, convite, assinatura).
Arquétipo único do início ao fim só quando a peça pedir explicitamente
(ex.: personagem fixo de série). Regras que não mudam: uma etiqueta por beat,
etiqueta curta no início da fala, palavras faladas idênticas ao roteiro
aprovado (etiqueta não entra na legenda), integridade de TODA fala
conferida por transcrição antes de montar.

## Motores locais — DESCONTINUADOS (referência histórica de tradução)

> Os parâmetros abaixo NÃO se aplicam ao ElevenLabs e **não regem mais
> produção nenhuma** (motores descontinuados em 2026-11-07). Ficam como
> referência histórica de tradução — foi com eles que os arquétipos
> nasceram. As vozes de série serão
> **redefinidas em ElevenLabs v4** antes da próxima geração.

- **Kokoro**: `speed` 0.78–0.84 = peso/solenidade (Sábio); 0.85–0.92 =
  conversa grave; 0.95–1.0 = natural (Discípulo jovem); 1.0–1.05 = energia.
  Pausas: `...` e quebras de frase no texto; Kokoro respeita pontuação.
- **Chatterbox** (referência): exaggeration por intenção — ensinar 0.45–0.55;
  narrar 0.55; argumentar 0.6–0.7; confessar/quebrar 0.65–0.8 (com temp
  0.85–0.95); proclamar 0.8–0.95. cfg 0.5 padrão; 0.7 para dicção firme.
  Masterizar com a cadeia do papel (ex.: a cadeia do narrador, na pasta
  de vozes, para Narrador/Discípulo adulto).
- **Nunca** trocar o timbre-base de um personagem no meio da obra; muda-se a
  entrega (speed/exaggeration/pausas — ou, no v4, etiquetas/pontuação), não a identidade.

## Marcação de roteiro (antes de gerar)
- `...` = pausa de respiro/peso (0,4–0,8 s na prática).
- Frase curta isolada = soco dramático ("Ele livra, Lucas. Ele livra.").
- Perguntas do Discípulo terminam com subida real: terminar a linha com a
  pergunta sozinha quando ela é o gancho da cena.
- A fala-âncora de cada ato é marcada com ★ no roteiro: é a que ganha close
  e, se houver lip-sync, prioridade de render.

> **Peças ElevenLabs (v4):** o arco é uma **progressão de etiquetas**,
> uma por beat de cena — ver LINGUAGEM-V4.md §7 (gancho → miolo → virada
> → clímax → fecho) e o modelo em um arquivo de direção de peça.

## Arco de entrega por ato (séries — modelo)
- Abertura: Narrador/Discípulo natural — convida, não impõe.
- Argumentação: Profeta firme — frases cortadas, dicção marcada.
- Confissão/luta: Sábio quebrado — speed −0,03, pausas maiores, energia cai.
- Virada (graça): Consolador→Arauto contido — a luz entra na voz antes da cena.
- Fechamento/gancho: frase curta, speed normal, silêncio depois (≥0,8 s).

## Fichas de personagem (modelo)
- **PAULO** — Arquétipos: Sábio + Profeta (valem). Voz: **a definir em
  ElevenLabs v4** antes da geração (a antiga era um motor local —
  descontinuado). Identidade fixa: ancião, barba grisalha, retrato-âncora
  na pasta de personagens do projeto.
- **LUCAS** — Arquétipos: Discípulo + Testemunha (valem). Voz: **a
  definir em ElevenLabs v4** antes da geração (a antiga era um motor
  local — descontinuado).

## QC de escuta (antes de montar)
1. A fala-âncora de cada ato sozinha: passa a intenção sem a imagem?
2. Troca de personagem é reconhecível de olhos fechados?
3. Pausas estão onde o roteiro marcou? (medir no arquivo, não de ouvido)
4. Nenhuma linha "corrida": se duas intenções moram na mesma linha, dividir.
5. Consistência: comparar a 1ª e a última linha do personagem (mesmo timbre).
6. **(v4) Integridade por transcrição:** transcrever TODA fala gerada
   (faster-whisper, receita da casa) e conferir palavra por palavra
   contra o roteiro aprovado — etiqueta que aparece na transcrição =
   fala rejeitada e regerada. Padrão: integridade total, vazamento 0.

## Regras da casa
- Motor de locução: **ElevenLabs v4, sempre, sem exceção** (padrão desde
  2026-11-05; **única rota desde 2026-11-07** — motores locais
  descontinuados, sem fallback).
- Voz de pessoa real/famosa: proibido clonar; arquétipo é gênero, não pessoa.
- Durações sempre medidas com ffprobe dos arquivos gerados em disco.
