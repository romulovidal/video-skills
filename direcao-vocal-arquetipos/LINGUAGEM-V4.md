# Linguagem de Direção — ElevenLabs v4 (referência canônica)

> **Status:** padrão vigente desde 2026-11-05 e **motor único desde
> 2026-11-07** (decisão: usar v4 a partir de agora).
> **Evidência:** duas peças entregues com integridade conferida por
> transcrição (11/11 e 16/16 falas íntegras, nenhuma etiqueta vazou
> como fala).
> **Escopo:** locuções geradas no ElevenLabs (`model_id eleven_v4`, via
> o conector ElevenLabs) — **todas, sem exceção** (decisão de
> 2026-11-07). Os motores locais (Kokoro/Chatterbox) foram
> **descontinuados**; as receitas deles ficam como referência histórica
> na seção própria do `SKILL.md` desta skill, e as vozes de série serão
> redefinidas neste motor antes da próxima geração.

## 1. O que mudou: tradução dos parâmetros mortos

| Linguagem antiga | Para que servia | No v4 vira |
|---|---|---|
| `style` 0–1 (Multilingual v2) | intensidade da interpretação | **NÃO EXISTE** (`can_use_style=false`). Passar `style=0` na chamada. A intensidade mora na etiqueta + no texto. |
| `use_speaker_boost` (v2) | reforço de identidade | **NÃO EXISTE** no v4. A API aceita/ignora o campo; identidade se ancora no `similarity_boost`. |
| `exaggeration` 0.45–0.95 (Chatterbox) | quantidade de emoção | Emoção **discreta, por etiqueta**: uma etiqueta por beat. O ajuste grosso de "quanto a voz pode variar" é o `stability` (menor = mais variação). |
| `cfg` / `temperature` (Chatterbox) | dicção firme / respiros e quebras | Sem equivalente. Dicção = texto bem escrito e frases curtas; quebra/respiro = pontuação e etiqueta de reação (`[suspirando]`, `[respirando fundo]` — candidatas, ver §5). |
| `speed` 0.78–1.05 (Kokoro) | peso × energia, ritmo | Sem controle numérico via o conector. Ritmo se **escreve**: frase curta = rápido/seco; frase longa com vírgulas = lento/pesado. |
| SSML `<break time="1s"/>` | pausa cronometrada | **Não suportado** no v3/v4. Pausa é interpretada: reticências, ponto, frase curta isolada, etiqueta `[pausa]`/`[pausa breve]` (candidatas EN: `[pause]`, `[slight pause]`). Nunca prometer duração exata de silêncio via texto — silêncio medido se faz na montagem. |
| `...` sozinho como direção | pausa de peso | Continua válido, mas no v4 rende mais **combinado** com etiqueta de virada (§6 da skill `oratoria`). |

## 2. Os três controles que restam

A entrega no v4 nasce de três coisas, nesta ordem de importância:

1. **A voz** (identidade). A voz entra com o **timbre** dela — e só com
   ele. **Arquétipo é direção, não voz** (princípio no §6): a mesma voz
   executa qualquer receita; quem carrega o arquétipo é o texto dirigido
   (item 2), não a escolha da voz.
2. **O texto dirigido** — etiquetas de emoção/ação + pontuação como
   partitura (§3 e §4). É onde a direção mora agora.
3. **`stability` + `similarity_boost`** — os únicos dois ajustes numéricos.
   - `similarity_boost`: **0.75** é o padrão (identidade firme nas falas de referência). Faixa útil 0.70–0.80; não mexer sem motivo.
   - `stability`: menor = mais variação emocional (etiquetas "pegam"
     mais forte); maior = leitura estável e neutra (etiquetas abafam).
     Faixas de partida (as duas primeiras são provadas):
     | Faixa | Uso |
     |---|---|
     | 0.30–0.40 | humor, show, esporte, conversa solta — variação máxima |
     | **0.40** | **conversa animada (provado)** |
     | **0.45** | **autoridade calorosa / assinatura e respostas (provado)** |
     | 0.45–0.55 | narração documental, vendedor seguro |
     | 0.50–0.60 | solenidade, âncora, sábio — compensar com pontuação, porque a etiqueta perde força |

**Chamada (conector ElevenLabs):**
```bash
tts <voice_id> <arquivo-da-fala.txt> <saida.mp3> eleven_v4 <stability> 0.75 0
```
O último `0` é o `style` zerado (o campo existe no conector, o modelo
ignora). Gerar **uma fala por arquivo/chamada**.

## 3. Etiquetas: sintaxe e posicionamento

- Formato: `[texto curto e descritivo]` — linguagem natural, lista
  aberta (a documentação oficial usa exemplos em inglês; **etiquetas
  descritivas em PT-BR estão provadas em produção**, §5).
  Referência oficial: até ~40 caracteres por etiqueta.
- **Início da fala = tom geral** (o padrão: as falas abrem com a etiqueta). É a posição segura.
- **Meio da fala = virada**: a etiqueta entra exatamente onde a entrega
  muda (`Texto... [virando] texto novo.`). Permitido, mas é a posição
  com mais risco de vazamento — conferir por transcrição (§7).
- **Par duplo com vírgula funciona**: `[desconfiada, curiosa]`,
  `[firme, orgulhoso]`, `[confiante, caloroso]` — dois tons que se
  somam, nunca que se contradizem.
- Etiqueta **não é fala**: ela não entra na legenda nem no texto que o
  público lê; e **conta caracteres** no custo/limite da geração.
- Reação não-verbal é etiqueta também: `[rindo]` (provado) é a versão
  curta de "ela ri enquanto fala". Para som puro sem fala (riso solto,
  suspiro), a etiqueta abre a linha sozinha — uso raro em propaganda.

## 4. Pontuação como direção (a partitura do v4)

- **Ponto final** = pausa cheia e pouso. Frase curta isolada = soco
  ("Frete grátis." / "Pronto. Pedido feito.").
- **Reticências `...`** = hesitação, peso, suspensão — o respiro antes
  da palavra de impacto mora aqui.
- **Exclamação `!`** = energia pontual. Uma por fala, no máximo duas;
  exclamação em toda frase anula o efeito.
- **Dois-pontos `:`** = "presta atenção no que vem": prepara revelação
  ou lista falada ("Anotou do jeitinho dela: sem pimenta.").
- **Vírgulas generosas** = respiro de conversa (Consolador, Radialista);
  **vírgulas escassas** = secura (Profeta, Trailer).
- **Pergunta isolada em linha própria** = gancho com subida real
  (Discípulo; e a virada da cliente: "Quem disse que ela não
  sabia pedir?").
- **MAIÚSCULA numa palavra** = ênfase bruta — usar raramente; o v4
  responde melhor a etiqueta + frase curta do que a grito tipográfico.
- **Quebra de frase** (uma ideia por linha/fala) = respiro estrutural:
  continua valendo a regra de ouro da oratória — frase que não cabe num
  fôlego está errada.

## 5. Vocabulário provado, por função

Legenda: **sem marca = provado em produção entregue** (integridade
conferida por transcrição). **○ = candidata** — equivalente canônico da
documentação oficial ou análogo direto de uma provada; testar em 1 fala
e conferir a transcrição antes de adotar em peça inteira.

### Abertura / gancho
| PT-BR | EN canônico | Nota |
|---|---|---|
| `[fofocando]` | `[gossiping]` ○ | abertura com tom de segredo bom |
| `[confiante, direto]` | `[confident]` | abertura de peça (pergunta e resposta) |
| `[empolgada]` | `[excited]` | apresentação/prova |
| `[curiosa]` | `[curious]` | pergunta-gancho da cliente |

### Conversa / apresentação (miolo)
| PT-BR | EN canônico |
|---|---|
| `[animada]` | `[cheerfully]` |
| `[contente]` | `[happily]` ○ |
| `[satisfeita]` | `[satisfied]` ○ |
| `[carinhosa]` | `[warmly]` ○ |
| `[tranquilo, seguro]` | `[calm, confident]` ○ |
| `[sorrindo, categórico]` | `[smiling]` ○ |
| `[aliviada, curiosa]` | `[relieved]` ○ |

### Dúvida / objeção (o lado de quem pergunta)
| PT-BR | EN canônico |
|---|---|
| `[desconfiada, curiosa]` | `[skeptical]` ○ |
| `[preocupada com o bolso]` | `[worried]` ○ — descritiva longa que funcionou: a preocupação concreta pega melhor que "preocupada" sozinha |
| `[ansiosa]` | `[nervous]` |

### Virada / clímax / prova
| PT-BR | EN canônico |
|---|---|
| `[admirada]` | `[amazed]` ○ |
| `[orgulhosa]` | `[proudly]` ○ |
| `[firme, orgulhoso]` | `[firm, proud]` ○ |
| `[provocando]` | `[teasing]` ○ — a virada final da peça |
| `[gritando]` ○ | `[shouting]` — só clímax esportivo/show; vale em qualquer voz (o que muda é o timbre do grito) |

### Fecho / assinatura
| PT-BR | EN canônico |
|---|---|
| `[confiante]` | `[confident]` |
| `[confiante, caloroso]` | `[confident, warm]` ○ |
| `[empolgado, convidativo]` | `[excited, inviting]` ○ |
| `[acolhedor, convidativo]` | `[welcoming]` ○ |
| `[esperançosa]` | `[hopeful]` — última pergunta da peça: abre a porta do fecho |

### Humor
| PT-BR | EN canônico |
|---|---|
| `[rindo]` | `[laughs]` — provado em peça, inclusive em teste isolado antes dela |
| `[sorrindo]` ○ | `[smiling]` ○ |
| `[rindo mais]` ○ | `[laughs harder]` — escalar o riso dentro da mesma fala |

### Intimidade / cuidado
| PT-BR | EN canônico |
|---|---|
| `[carinhosa]` | `[warmly]` ○ |
| `[suave]` ○ | `[softly]` |
| `[sussurrando]` ○ | `[whispers]` — o sussurro do v4 é etiqueta, não "falar baixo" |
| `[suspirando]` ○ | `[sighs]` — reação/peso, típica do Consolador e da confissão |

### Urgência
| PT-BR | EN canônico |
|---|---|
| `[urgente]` ○ | `[urgent]` ○ |
| `[animado, tranquilo]` | contraste provado em peça: energia sem desespero — urgência de propaganda é isso, não grito |
| `[direto]` ○ | `[direct]` ○ — cortar rodeio: frases curtas fazem o resto |

### Autoridade
| PT-BR | EN canônico |
|---|---|
| `[firme, orgulhoso]` | ver Virada |
| `[seguro, sorrindo]` | `[confident, smiling]` ○ |
| `[solene]` ○ | `[solemn]` ○ — Profeta/Sábio |
| `[neutro, seguro]` ○ | `[neutral]` ○ — Âncora: autoridade pela AUSÊNCIA de etiqueta na maioria das falas |

## 6. Receitas por arquétipo (v4)

> **PRINCÍPIO (usuário, 2026-11-06): um arquétipo é direção, não voz —
> a mesma voz faz todos os arquétipos; a receita mora nas etiquetas, no
> ritmo e na pontuação; a voz entra com o seu timbre.** Qualquer voz
> pode executar qualquer receita abaixo, com a mesma estrutura de
> etiquetas; as vozes listadas em cada receita são **sugestões de ponto
> de partida**, nunca amarração. Os `stability` marcados como provados
> (0,40 · 0,45) são a referência medida nas peças entregues — ponto de
> partida ao trocar de voz, não exigência do arquétipo. E dentro de uma mesma peça, o padrão é
> **arco de arquétipos por cena** (§7), não um arquétipo só.
> **Fronteira honesta:** a direção molda postura, energia e ritmo;
> **não muda timbre nem idade da voz** — uma voz masculina no arquétipo
> Sábio entrega a postura e a gravidade do sábio, não a voz de um ancião.

Formato de cada receita: **vozes sugeridas (ponto de partida)** ·
**stability** · etiquetas de abertura/meio/clímax · ritmo e pontuação ·
comprimento de fala. Similarity fixa em 0.75 e style em 0, salvo
menção contrária.

### Sábio / Ancião
- **Vozes sugeridas (ponto de partida):** voz masculina grave (principal) · voz masculina calma (alternativa)
- **Stability:** 0.50–0.60
- **Etiquetas:** abertura `[sereno, profundo]` ○ · meio `[ponderando]` ○ · clímax `[firme, sereno]` ○
- **Ritmo/pontuação:** frases médias-longas, reticências de peso antes da frase-âncora, pontos frequentes. Sem exclamações.
- **Fala:** 8–20 s por linha; é o arquétipo que mais tolera fala longa.

### Profeta
- **Vozes sugeridas (ponto de partida):** voz masculina grave
- **Stability:** 0.45–0.55
- **Etiquetas:** abertura `[firme, solene]` ○ · meio `[grave]` ○ · clímax `[proclamando]` ○
- **Ritmo/pontuação:** frases curtas, cortes secos, vírgulas escassas; exclamação rara e certeira (1 por peça, no clímax).
- **Fala:** 3–8 s; soco por linha.

### Discípulo / Testemunha
- **Vozes sugeridas (ponto de partida):** voz masculina média, clara
- **Stability:** 0.40–0.50
- **Etiquetas:** abertura `[curioso]` (provado) · perguntas `[intrigado]` ○ · virada `[admirado]` (provado) / `[compreendendo]` ○
- **Ritmo/pontuação:** conversa natural; a pergunta-gancho vai SOZINHA na linha, com a subida da interrogação.
- **Fala:** 3–7 s; quem pergunta não discursa.

### Arauto / Apresentador
- **Vozes sugeridas (ponto de partida):** voz masculina projetada
- **Stability:** 0.45 (provado)
- **Etiquetas:** abertura `[confiante, direto]` (provado) · meio `[animado, tranquilo]` (provado) · fecho `[confiante, caloroso]` (provado)
- **Ritmo/pontuação:** frases médias cadenciadas, dois-pontos antes do anúncio, fecho com frase curta repetível (o slogan).
- **Fala:** 4–8 s.

### Apresentador Show
- **Vozes sugeridas (ponto de partida):** voz animada · voz masculina média
- **Stability:** 0.35–0.45
- **Etiquetas:** abertura `[empolgado]` (provado: `[empolgada]`) · meio `[provocando]` (provado) · clímax `[eufórico]` ○ (EN `[excited]`)
- **Ritmo/pontuação:** frases curtas e médias alternadas, exclamações pontuais, interjeições escritas ("Olha ela pedindo.").
- **Fala:** 3–6 s; energia se sustenta em fala curta.

### Consolador
- **Vozes sugeridas (ponto de partida):** voz feminina suave · voz masculina suave
- **Stability:** 0.45–0.55
- **Etiquetas:** abertura `[carinhosa]` (provado) · meio `[suave]` ○ · clímax íntimo `[sussurrando]` ○
- **Ritmo/pontuação:** vírgulas generosas, reticências de respiro, zero exclamação. Frase longa e respirável é permitida aqui — uma ideia por fôlego, sempre.
- **Fala:** 5–10 s.

### Narrador Documentário
- **Vozes sugeridas (ponto de partida):** voz neutra quente (provado como narrador solo) · voz masculina grave · voz masculina calma
- **Stability:** 0.45–0.55
- **Etiquetas:** `[sereno]` ○ · `[contemplativo]` ○ · `[firme, sereno]` ○ — **poucas**: 1 a cada 2–3 falas. Documentário vive de constância; etiqueta em toda fala vira propaganda.
- **Ritmo/pontuação:** frases de comprimento parecido (ritmo constante se ESCREVE), pontos regulares, sem exclamação.
- **Fala:** 6–12 s.

### Locutor Esportivo
- **Vozes sugeridas (ponto de partida):** voz animada · voz masculina média
- **Stability:** 0.30–0.40
- **Etiquetas:** abertura `[animado]` (provado) · crescendo `[empolgado]` · clímax `[gritando]` ○ (EN `[shouting]`)
- **Ritmo/pontuação:** o crescendo é uma ESCADA de frases — longa → média → curta → palavra sozinha. É a única receita em que exclamações em sequência são legítimas (no degrau final).
- **Fala:** 2–6 s.
- **Limite honesto:** energia crescente traduz; **narração lance a lance
  em tempo real, não** — o v4 gera falas gravadas, não tem controle fino
  de velocidade nem grito sustentado dirigido. Para vinheta e chamada
  esportiva, basta; para transmissão, não é a ferramenta.

### Voz de Trailer
- **Vozes sugeridas (ponto de partida):** voz masculina grave
- **Stability:** 0.45–0.55
- **Etiquetas:** abertura íntima `[sussurrando]` ○ · meio `[grave, solene]` ○ · clímax `[firme, proclamando]` ○
- **Ritmo/pontuação:** frases MUITO curtas, uma por respiro; o silêncio entre elas é montagem (pausa medida se corta na edição, não se pede ao motor).
- **Fala:** 2–5 s por linha.

### Âncora de Jornal
- **Vozes sugeridas (ponto de partida):** voz masculina firme · voz masculina calma
- **Stability:** 0.50–0.60
- **Etiquetas:** quase nenhuma — `[neutro, seguro]` ○ só na abertura. A âncora é autoridade pela ausência de emoção marcada; etiqueta em toda fala destrói o arquétipo.
- **Ritmo/pontuação:** frases médias, pontos regulares, zero exclamação, zero reticência decorativa.
- **Fala:** 5–10 s.

### Radialista
- **Vozes sugeridas (ponto de partida):** voz masculina média · voz animada
- **Stability:** 0.35–0.45
- **Etiquetas:** abertura `[animado]` · meio `[conversando]` ○ · alívio `[rindo]` (provado)
- **Ritmo/pontuação:** conversa de estúdio — interjeições escritas ("olha só,", "é isso aí,"), vírgulas de respiro, frases médias.
- **Fala:** 4–8 s.

### Vendedor Entusiasta
- **Vozes sugeridas (ponto de partida):** voz animada (biblioteca) · voz masculina projetada (no duo, como ele)
- **Stability:** 0.35–0.45 · 0.45 (provado)
- **Etiquetas:** abertura `[empolgado, convidativo]` (provado) · meio `[sorrindo, categórico]` (provado) · clímax `[firme, orgulhoso]` (provado) · fecho `[confiante]` (provado)
- **Ritmo/pontuação:** benefício em frase curta, prova em frase média, CTA em frase sozinha. Exclamação só no CTA.
- **Fala:** 3–7 s.

### Anfitriã Acolhedora (a persona cliente)
- **Vozes sugeridas (ponto de partida):** voz feminina natural — a receita em si vale para qualquer voz
- **Stability:** 0.40 (provado)
- **Arco provado (cliente):** `[fofocando]` (o mito) → `[empolgada]`
  (apresenta a prova) → `[animada]`/`[satisfeita]`/`[contente]`/
  `[carinhosa]` (o miolo) → `[rindo]` (o detalhe humano) →
  `[admirada]` (a virada) → `[orgulhosa]` (a confirmação) →
  `[provocando]` (o fecho-pergunta).
- **Arco provado (como cliente que pergunta):** `[curiosa]` →
  `[desconfiada, curiosa]` → `[preocupada com o bolso]` → `[ansiosa]`
  → `[aliviada, curiosa]` → `[esperançosa]`.
- **Ritmo/pontuação:** fala de quem conta pra uma amiga — frases curtas,
  dois-pontos antes do detalhe, pergunta final como assinatura.
- **Fala:** 3–6 s.

## 7. Arco de entrega por cena (peças com duas vozes)

Substitui, para peças ElevenLabs, a lógica antiga de "subir o
exaggeration por ato": no v4 o arco é uma **progressão de etiquetas**,
uma por beat de cena, escrita no arquivo de direção da peça.

> **REGRA PADRÃO (usuário, 2026-11-06): um vídeo = vários arquétipos,
> uma voz só.** "Deve mudar vários arquétipos no mesmo vídeo — não
> precisa ficar preso em um só." A postura muda conforme o momento da
> peça — abertura, demonstração, clímax, convite, assinatura — e quem
> muda é a direção (etiqueta, ritmo, pontuação), nunca a voz. Ao
> desenhar a peça, montar no arquivo de direção o **mapa
> cena → arquétipo** ANTES de gerar. Arquétipo único do início ao fim
> só quando a peça pedir explicitamente (ex.: personagem fixo de
> série). Os beats abaixo são a leitura desse mapa: cada beat carrega
> a postura do arquétipo daquele momento (gancho = tensão; miolo =
> conversa; virada = troca de família; clímax = a postura mais firme;
> fecho = calor e convite).

- **Gancho:** etiqueta de tensão ou segredo (`[fofocando]`,
  `[preocupada com o bolso]`) — nunca a mais alegre da peça.
- **Miolo:** etiquetas de conversa (§5), variando sem saltos: tons
  vizinhos, não opostos.
- **Virada:** a etiqueta muda de família (dúvida → admiração; ansiedade
  → alívio). A virada se OUVE porque a etiqueta muda, não porque a voz
  grita.
- **Clímax/prova:** a etiqueta mais firme da peça (`[orgulhosa]`,
  `[firme, orgulhoso]`) + a frase mais curta.
- **Fecho:** calor + convite (`[provocando]` na persona; `[confiante, caloroso]` na assinatura da peça).
- 2 tomadas nas cenas-chave (gancho, virada, oferta) — regra da casa que
  continua valendo; no v4 cada geração é um take novo, então "2 tomadas"
  = gerar 2× e escolher na escuta.

## 8. Riscos e antídotos

| Risco | Como acontece | Antídoto provado |
|---|---|---|
| **Etiqueta vira palavra falada** | etiqueta longa, abstrata ou em posição estranha; o modelo "lê" o colchete | etiqueta curta e descritiva (1–3 palavras), no **início** da linha; **conferência por transcrição de TODA fala** (faster-whisper, receita da casa) antes de montar — nas 27 falas provadas, vazamento = 0 |
| **Excesso de etiquetas** | 3+ por fala: a entrega vira caricatura e o risco de vazamento sobe | **teto prático: 1 por fala curta** (provado 27/27); em fala longa, no máximo 2 (início + 1 virada no meio) |
| **Etiquetas contraditórias** | `[triste, empolgada]`: o modelo escolhe uma — ou nenhuma | pares só de tons que se somam (`[firme, orgulhoso]`); dúvida de compatibilidade = usar uma só |
| **Etiqueta que a entrega não sustenta** | a postura sai forçada quando o texto não ajuda: frase longa demais para o grito, stability alto demais para a emoção | a receita é a mesma para qualquer voz (princípio do §6): ajustar a DIREÇÃO — etiqueta mais concreta, frase mais curta, stability menor — não trocar de voz por obrigação; vozes diferentes entregam a mesma postura, com timbres diferentes |
| **Stability alto abafa a etiqueta** | stability 0.6+ "segura" a voz e a emoção não entra | etiqueta forte pede stability ≤ 0.50; se a fala precisa de solenidade E emoção, baixar o stability e deixar a etiqueta trabalhar |
| **Etiqueta genérica demais** | `[preocupada]` rende menos que a preocupação concreta | descrever a emoção NA SITUAÇÃO: `[preocupada com o bolso]` funcionou melhor que o adjetivo seco — é o achado: a preocupação concreta pega melhor que o adjetivo seco |
| **Custo silencioso** | etiquetas e refações contam caracteres do plano | direção fechada no papel (arquivo de direção da peça) antes de gerar; 2 tomadas só nas cenas-chave |

## 9. O que NÃO tem tradução honesta para o v4

Registrar para ninguém prometer o que o motor não entrega:

- **"Quantidade de emoção" contínua** (o slider de exaggeration do
  Chatterbox): no v4 a emoção é discreta — escolhe-se a etiqueta, não a
  porcentagem. O ajuste grosso que resta é o `stability`.
- **Pausa cronometrada exata** (SSML `<break time="1.5s"/>`): não
  suportada. Pausa via pontuação é aproximada e varia entre gerações;
  silêncio com duração garantida se produz na **montagem**.
- **Velocidade numérica** (o `speed` do Kokoro): não existe no nosso
  fluxo v4. Ritmo se escreve no texto; acelerar/desacelerar fino é
  pós-produção (com os limites de qualidade de sempre).
- **Quebra de voz / respiro sob demanda fina** (o Chatterbox com
  temperature alta fazia a confissão "quebrar"): `[sussurrando]`,
  `[suspirando]` e reticências aproximam, sem garantir soluço/respiro
  idêntico a cada geração. A confissão também é v4:
  motores locais estão descontinuados (regra de 2026-11-07) e as
  vozes serão redefinidas em ElevenLabs v4 — o que a
  etiqueta não entregar se resolve na montagem (cortes, silêncios
  medidos, respiros de outras tomadas).
- **Grito sustentado e narração esportiva lance a lance**: ver o limite
  na receita do Locutor Esportivo (§6).

---
*Manutenção: etiqueta nova só entra no §5 depois de provada em produção
entregue (integridade conferida por transcrição). Candidatas (○) viram
provadas quando passam pela primeira peça real.*
