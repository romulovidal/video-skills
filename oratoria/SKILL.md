---
name: oratoria
description: Oratória e retórica aplicadas — estrutura de falas que prendem e persuadem (Aristóteles, Monroe, Duarte), técnica de entrega (voz, ritmo, pausa, ênfase) e preparo de roteiros para locução em vídeo: para o usuário gravando a própria voz e para a síntese no ElevenLabs v4 (motor único de locução desde 2026-11-07), com as técnicas traduzidas para etiquetas de emoção + pontuação (referência canônica: LINGUAGEM-V4.md da skill direcao-vocal-arquetipos). Usar quando o usuário for falar em vídeo/apresentação/live, pedir um roteiro para narrar, quiser melhorar uma fala existente, ou preparar a narração de um vídeo. Trabalha com copy-humanizada, video-talkcraft e as vozes do orquestrador-de-midia.
---

# Oratória

Oratória não é "falar bonito": é fazer a ideia atravessar. Três alavancas, desde Aristóteles: **ethos** (quem fala merece crédito), **pathos** (quem ouve sente algo), **logos** (o argumento se sustenta). Fala que só tem logos vira relatório; só pathos vira teatro; as três juntas viram presença.

## Estrutura de uma fala que prende

1. **Abertura (os primeiros 10%)** — decore palavra por palavra. Técnicas:
   - *Pergunta que dói*: "Quanto você pagou de taxa no mês passado?"
   - *Cena*: começar no meio de um momento ("Sexta, oito da noite, a cozinha pegando fogo…")
   - *Confissão*: algo que gera proximidade e verdade
   - *Dado que quebra a expectativa*: um número que a plateia não esperava
   Nunca comece com "hoje eu vou falar sobre…" — isso é sumário, não gancho.
2. **Alternância (Nancy Duarte)**: oscile entre *o que é* (a realidade atual, com sua dor) e *o que pode ser* (a vida depois da ideia). Cada ida e volta aumenta a tensão; termine no "pode ser".
3. **Sequência motivada de Monroe** (para persuadir): Atenção → Necessidade (o problema) → Satisfação (a saída) → Visualização (o futuro com e sem ela) → Ação (o passo concreto).
4. **Fechamento (os últimos 10%)** — também decorado. Feche com imagem, frase curta repetível ou o passo único. Jamais "então… é isso".

## Escrever para ser FALADO (não lido)

- Frases curtas e respiráveis; uma ideia por respiração. Frase que não cabe num fôlego está errada para vídeo.
- Pontuação é partitura: vírgula = respiro, ponto = pausa cheia, reticências = suspensão (com moderação).
- Ritmo de referência em PT: ~140–160 palavras/minuto narrando; mais lento no fechamento.
- Números e siglas por extenso do jeito que se fala ("duzentos metros", não "200 m").
- Marque a ênfase no roteiro (negrito nas 1–2 palavras-chave por frase) — serve para a voz humana e para quem dirige; no ElevenLabs v4, quem EXECUTA a ênfase é a etiqueta + a estrutura da frase (ver "Entrega — roteiro para o ElevenLabs v4").

## Entrega — quando o usuário grava a própria voz

- **Pausa é ênfase**: o silêncio antes da frase importante vale mais que gritar ela. Pausas de 1–2 s nos pontos de virada.
- **Variedade ou morte**: alterne velocidade (acelere na ação, desacelere no peso), volume e altura. Monotonia é o maior assassino de retenção.
- **Respiração baixa** (barriga, não peito) e água por perto; grave em pé ou sentado ereto — a postura aparece na voz.
- **Protocolo de ensaio**: gravar → ouvir uma vez sem julgar → marcar os 3 piores trechos → regravar só eles → cortar ~20% do texto (fala boa é texto enxuto, ver `copy-humanizada`).
- **Erros comuns**: ler slide/texto (a voz "lê" e o ouvido percebe), muletas ("né", "então", "tipo") em toda frase, acelerar no final com pressa de acabar, começar toda frase no mesmo tom.

## Entrega — roteiro para o ElevenLabs v4 (síntese padrão)

O motor padrão das locuções é o **eleven_v4** (desde 2026-11-05). Nele
**não há `style`, `speaker_boost`, `exaggeration` nem `speed`**: a
técnica de oratória se executa com **etiquetas de emoção + pontuação +
stability** (0.40 conversa animada · 0.45 autoridade calorosa, provados).
A gramática completa está na referência canônica **LINGUAGEM-V4.md**
(skill `direcao-vocal-arquetipos`). Aqui, a tradução técnica por técnica:

### Pausa retórica / respiro antes da palavra de impacto
- **ANTES (linguagem antiga):** instruir "pausa de 1–2 s" e executar com
  `speed −0,03` / reticências soltas no motor local.
- **DEPOIS (v4):** a pausa se ESCREVE — reticências coladas na virada +
  frase de impacto curta e sozinha:
  `[firme, orgulhoso] Frete grátis. O que você pede... chega na sua casa.` Silêncio com duração exata não se pede ao motor
  (sem SSML): se a pausa precisa de tempo garantido, ela se faz na
  montagem.

### Crescendo (subir a energia sem gritar)
- **ANTES:** "subir o exaggeration de 0,55 para 0,8 ao longo do ato".
- **DEPOIS:** escada de frases (longa → média → curta) + a etiqueta
  troca de família no degrau final:
  `[animada] Ela clicou no link da loja.` → `[empolgada] Aí ela chamou
  a atendente...` → `[orgulhosa] Confirmou! Pedido feito, sem sair
  de casa.` (arco de uma peça.)

### Ênfase sem teatralizar
- **ANTES:** negrito no roteiro + `exaggeration` 0,5–0,7 "para não
  teatralizar".
- **DEPOIS:** a palavra de impacto ganha **frase própria** e no máximo
  **uma exclamação** na fala; a etiqueta carrega a intenção
  (`[sorrindo, categórico] Não precisa de conta nem de senha. Escolheu,
  confirmou, pronto.`). Negrito continua existindo no roteiro — como
  instrução para humanos, não para o motor.

### Pergunta-gancho com subida real
- **ANTES:** "terminar a linha com a pergunta sozinha" (regra que
  continua) + ajuste de entonação no motor.
- **DEPOIS:** a mesma regra + etiqueta de curiosidade na abertura da
  linha: `[provocando] Quem disse que ela não sabia pedir?`
  A interrogação faz a subida; a etiqueta faz a atitude.

### Intimidade / confissão (pathos baixo)
- **ANTES:** "falar baixo, perto do microfone" (humano) ou temperature
  alta no Chatterbox para a voz "quebrar".
- **DEPOIS:** `[sussurrando]` ou `[carinhosa]` + frases curtas com
  reticências. Aproxima bem; soluço/respiro fino sob demanda o v4 não
  garante (ver limites no LINGUAGEM-V4.md §9).

### Arco emocional por cena
- **ANTES:** tabela de parâmetros por ato (speed/exagg por cena).
- **DEPOIS:** **arquivo de direção da peça** com uma etiqueta por beat
  (modelo: um arquivo de direção da peça):
  gancho tenso → miolo conversado → virada troca a família da etiqueta
  → clímax com a etiqueta mais firme + frase mais curta → fecho
  caloroso. 2 tomadas (gerações) nas cenas-chave; escolher na escuta.

### Prática que não muda
- Escrever no formato da seção "Escrever para ser FALADO"; testar a
  frase em voz alta antes de sintetizar.
- Se a síntese "engolir" uma palavra, reescreva a frase — não force o
  motor a dizer o indizível.
- Conferir TODA fala por transcrição antes de montar (integridade +
  caçar etiqueta vazada). Sincronia palavra-a-palavra com imagem:
  skill `video-talkcraft`.
- **Motores locais (Kokoro/Chatterbox) estão descontinuados**
  (2026-11-07): locução é **só ElevenLabs v4**; os parâmetros clássicos
  ficam como referência histórica na skill `direcao-vocal-arquetipos`.

## Storytelling oral (a história dentro da fala)

- Estrutura mínima: personagem em cena → complicação → virada → o que mudou. Sem complicação não há história, há resumo.
- **Mostre a cena, não o resumo**: 2 detalhes sensoriais (um som, um objeto) colocam o ouvinte dentro.
- Vulnerabilidade dosada cria ethos: um erro real seu ensina mais que dez acertos contados.

## Checklist final

- [ ] Abertura decorada e com gancho real (não é sumário)?
- [ ] Ethos, pathos e logos presentes e equilibrados?
- [ ] Alternância "o que é × o que pode ser" ao longo da fala?
- [ ] Toda frase cabe num fôlego?
- [ ] Pausas marcadas nos pontos de virada?
- [ ] Fechamento decorado, com imagem ou passo único?
- [ ] Se for gravação do usuário: ensaio com corte de 20% feito?
- [ ] Se for síntese v4: arquivo de direção com 1 etiqueta por beat, stability por voz definido, e conferência por transcrição prevista?
