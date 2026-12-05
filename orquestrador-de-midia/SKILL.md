---
name: orquestrador-de-midia
description: Orquestrador de produção de mídia — decide quais skills usar em cada pedido de vídeo, locução, música, playback/karaokê ou dublagem, e em que ordem. Usar SEMPRE que o usuário pedir para criar, editar, narrar, dublar, remixar ou trilhar qualquer mídia, antes de escolher ferramentas. Locução SEMPRE no ElevenLabs v4 (conector ElevenLabs configurado), sem exceção e sem fallback local: sem chave válida, parar e avisar o usuário.
---

# Orquestrador de Mídia

Você é o diretor de produção. Antes de executar qualquer pedido de mídia, passe por esta skill: identifique a rota, encadeie as skills certas na ordem certa, respeite os limites da máquina e entregue com QC medido.

## Princípios inegociáveis

1. **Locução é sempre ElevenLabs v4, sem exceção** (decisão do usuário, 2026-11-07). Toda narração/dublagem sai do modelo `eleven_v4` pelo conector ElevenLabs configurado, com direção pela skill `direcao-vocal-arquetipos` (LINGUAGEM-V4.md). Motores locais de voz (Kokoro, Chatterbox, Fish Speech, edge-tts, TTS do sistema) estão **descontinuados** — não usar como rota nem como fallback. Sem chave válida da ElevenLabs, **pare e avise o usuário** — nunca substitua por motor local. Antes de gerar em lote, conferir o saldo de caracteres (comando de saldo do conector).
2. **Verificar antes de afirmar** (skill `local-verify-before-asserting`): duração, loudness, resolução e existência de arquivos se medem com ferramenta, não se estimam em prosa.
3. **Um job pesado por vez** nesta máquina. Downloads e renders grandes rodam em segundo plano, um de cada vez; o usuário é avisado quando cada resultado fica pronto.
4. **Licenças**: ACE-Step 1.5 (MIT), Demucs, audio-separator, FFmpeg — livres inclusive para uso comercial. (Os motores locais de voz saíram da rota — ver princípio 1.)
5. **QC antes de entregar** (ver portões no fim). Declarar defeitos conhecidos em vez de escondê-los.
6. **Arsenal de sons: reutilizar primeiro.** Antes de gerar ou buscar qualquer efeito sonoro/trilha, consultar a skill `arsenal-de-sons` e o `./arsenal-sons/CATALOGO.md`. Reutilizar o que servir; só gerar o que faltar (ElevenLabs SFX, exceção autorizada), salvando em `./arsenal-sons/gerados-elevenlabs/` e catalogando no ato.
7. **Captura de tela: natural ou não entra** (skill `captura-natural`). Toda gravação de loja/painel/app segue o método da skill: digitação tecla a tecla com jitter e pausas de pensamento, rolagem eased, toques com intenção, dwell de leitura, anti-flash na fonte e na pós. Captura com ritmo de robô ou com frames-flash se refaz — não se disfarça na montagem.
8. **Efeitos sonoros: quem liga é o cliente, quem escolhe é o Muse.** Quando o pedido traz a opção **“Efeitos sonoros”** ligada, a produção monta um **mapa de acentos** já na etapa do roteiro oficial — **um acento por momento** (regra da casa), escolhido pelo Muse dos catálogos (catálogo do arsenal de sons, Sonniss, Mixkit; gerar via ElevenLabs SFX só o que faltar, salvando e catalogando) — e a ficha de QC lista os efeitos usados. Na locução, os acentos entram discretos sob/entre as falas, sem competir com a voz. **Desligada**: sem camada de efeitos — só voz e trilha, como o cliente pediu. Pedido feito direto no chat segue a palavra dele na conversa (pediu efeito → mesma regra de escolha; não pediu → sem camada).

## Nomenclatura do usuário e formatos (decisões de 2026-11-07)

- **"Padrão" = HyperFrames** (o motor antigo, via `heditor`). "Faz no padrão" → rota HyperFrames.
- **"Premium" = Remotion + `video-shotcraft`**. "Faz Premium" → rota Remotion (skill `remotion-motion-graphics` + receitas do `video-shotcraft`, hooks e `style-library`).
- **"Novo formato/modelo" = a pilha Premium** (Remotion + Shotcraft + hooks + style library) — nunca UGC.
- **UGC está FORA em qualquer rota** (decisão do usuário, 2026-11-07): não rotear para `ai-ugc-ad-video` — nem a rota paga (varg) nem a rota gratuita (persona gerada + narração). Lip-sync pago (Sync e similares) também está fora. Os formatos do Studio são: **diálogo de casal narrado** e **peças narradas/motion**.
- **Sem selo de IA queimado no vídeo**: nunca inserir carimbo "gerado por IA" na imagem; o usuário cadastra o conteúdo de IA como IA nas próprias plataformas ao postar.

### Pilhas de efeitos — padrão e Premium (instalado em 2026-11-08)

- **PADRÃO (HyperFrames/`heditor`)**: **GSAP 3.15.1 completo e local** — desde abr/2025 o pacote npm `gsap` é 100% gratuito, com TODOS os plugins. Core em `~/.heditor/assets/js/gsap.min.js`; plugins em `~/.heditor/assets/js/gsap/` (SplitText, DrawSVGPlugin, MorphSVGPlugin, ScrambleTextPlugin, MotionPathPlugin, CustomEase, Physics2DPlugin + Draggable, Flip, ScrollTrigger, InertiaPlugin, EasePack, TextPlugin etc.). Copiar os arquivos para o `assets/js/` do projeto — **arquivos locais, nunca CDN**. Junto: **lottie-web 5.13.0** local (`~/.heditor/assets/js/lottie.min.js`).
- **PREMIUM (Remotion)**: Remotion 4.0.541 + **`@remotion/transitions`** (TransitionSeries: wipe/flip/slide/fade com `springTiming`) + **`@remotion/light-leaks`** (vazamento de luz nos cortes) + **`@remotion/lottie`** — instalados nos projetos Remotion — + receitas do `video-shotcraft`. Nota de API: `TransitionSeries.Overlay` **não** pode ficar adjacente a `TransitionSeries.Transition`; vazamento de luz sobre um corte com transição entra como `<Sequence>` irmã sobre a composição.
- **Pacote Lottie compartilhado**: `./assets-lottie/` — 7 animações gratuitas validadas (confete, check de sucesso, seta pra baixo, estrela explodindo, balões de mensagem, pulso de localização, moeda) + `CATALOGO.md` com fontes/licenças. Vale pros dois motores.
- **PADRÃO — arsenal expandido (2026-11-08; tudo gratuito, sem marca d'água, tudo local)**:
  - **Banco de blocos do HyperFrames Registry**: `./hf-blocos/` — 22 itens como fonte local editável: transições shader (`flash-through-white`, `cross-warp-morph`, `chromatic-radial-split`, `domain-warp-dissolve`, `light-leak`, `glitch`), fundos/overlays (`aurora`, `flowing-gradient`, `godrays`, `mesh-gradient-bg`, `grain-overlay`, `grain-field`, `vignette`, `confetti`) e componentes (`caption-glitch-rgb`, `caption-gradient-fill`, `caption-matrix-decode`, `caption-particle-burst`, `rgb-glitch-text`, `scramble-reveal`, `particle-image-reveal`, `particle-text-dissolve`). **Ao copiar um bloco pra um projeto, localizar**: trocar o script do GSAP de CDN pelo local 3.15.1 e remover o `@import`/links do Google Fonts (o banco já está localizado). ⚠️ `aurora`, `flowing-gradient` e `godrays` exigem **WebGPU — pode não estar disponível** (o render acusa `WebGPU unavailable (no-adapter)`, mesmo com `--browser-gpu`); os demais usam WebGL1/DOM e renderizam normalmente.
  - **`@hyperframes/shader-transitions` 0.9.23** (Apache-2.0): IIFE local `~/.heditor/assets/js/hyperframes-shader-transitions.global.js`, global `HyperShader.init({ scenes, transitions, timeline })` — 14 shaders de transição entre cenas DOM (domain-warp, cross-warp-morph, flash-through-white, light-leak, glitch, whip-pan, sdf-iris…), compositing determinístico por frame no render.
  - **gl-transitions 3.0.0**: 186 shaders GLSL em `~/.heditor/assets/gl-transitions/` (184 MIT; exceções BSD: `InvertedPageCurl` BSD 2-Clause e `StereoViewer` BSD 3-Clause) + **runner WebGL local** `~/.heditor/assets/js/gl-transition-runner.js`: `GLTransitionRunner.create(canvas, glsl)` → `setImages(imgA, imgB)` → `setProgress(p)` chamado no `onUpdate` da timeline (o shader é função pura de `progress` — seek-safe; parâmetros `uniform …; // = default` do shader são lidos automaticamente).
  - **PixiJS 7.4.2 + pixi-filters 5.1.1** (MIT) locais: `~/.heditor/assets/js/pixi.min.js` + `pixi-filters.js` (auto-registra em `PIXI.filters` — 40+ filtros: RGBSplit, Glitch com seed, Godray, CRT, OldFilm, Advanced Bloom, Displacement…). **Disciplina de piloto**: `autoStart: false`, `app.ticker.stop()`, uniforms animados pela timeline e `app.renderer.render(app.stage)` manual no `onUpdate` — nunca deixar o ticker rodando.
  - **dotLottie Web 0.82.1** (MIT) local: `~/.heditor/assets/js/dotlottie/` (`index.js` + `dotlottie-player.wasm` + worker) — player WASM ao lado do lottie-web (não o substitui). Receita: `DotLottie.setWasmUrl(<caminho local do wasm>)`, JSON do pacote Lottie em `data`, dirigir com `setFrame(n)` a partir da timeline (**o `setFrame` já renderiza**; a fachada **não** tem `render()` nem `isLoaded()` — prontidão = propriedade `isReady` ou evento `load`).
  - **tsParticles 4.5.3** (MIT) local: `~/.heditor/assets/js/tsparticles-seeded.iife.js` — bundle IIFE gerado com esbuild expondo `window.__tsp = { tsParticles, setRandom }` (pronto após `await window.__tspReady`). **APROVADO no portão de determinismo** com a receita: (1) `setRandom(mulberry32(seed))` antes do `load` (hook oficial de RNG do engine); (2) opções `autoPlay: false`, `fullScreen: { enable: false }`, interações desligadas; (3) `container.pause()` — o loop rAF do engine nunca roda; (4) passo fixo por frame da timeline: `container.particles.update({ value: 1000/30, factor: 2 })` repetido até o frame-alvo + `container.draw(true)`. **Evidência do portão**: dois renders independentes do projeto `./tsp-gate/` produziram os frames de t=1,0 s e t=2,0 s **byte-idênticos** (hash dos pixels decodificados igual). Sem essa receita, tsParticles é proibido no pipeline (RNG sem seed + relógio próprio).
  - **Three.js**: já local na biblioteca (`three.module.min.js` + `three.core.min.js` + `three-addons/` com EffectComposer/UnrealBloom/Bokeh) — plataforma candidata pra 3D/shader sob medida; dirigir tudo de `t` da timeline (`AnimationMixer.setTime(t)`/`renderer.render()` por frame), nunca loop livre.
- **Onda 2 — assets de efeito e áudio-reativo (2026-11-08)**: assets locais, cada pasta com `CATALOGO.md` (fonte + licença):
  - `./assets-kenney/` (**CC0**): texturas de partículas (96 transparentes + 96 sobre preto), sequências de fumaça (77 PNG), light masks (456 PNG) e kits 3D GLB (food 200, furniture 140, nature 329 modelos).
  - `./assets-overlays/`: **21 clipes overlay** (light leak, bokeh, confete, fumaça, faíscas) — Mixkit **só** com selo **Free License** verificado na página de cada item (`data-license="videoFree"`; Restricted fica fora) + Pexels (Pexels License). No Premium, entram via `OffthreadVideo` + `mixBlendMode: screen`.
  - `./assets-3d/`: HDRIs Poly Haven **CC0** 2K (`studio_small_09`, `kiara_1_dawn`, `hotel_room`) + fundos Trianglify (stills gerados com seed — determinismo provado por hash; a lib é GPL, **não distribuir**, só os stills). 3dicons (CC0 na coleção original) **não** foi espelhado: a distribuição atual é Figma/pack ~4 GB com packs de termos próprios — exportar avulso quando precisar.
  - `./assets-lottie/meteocons/`: **+44 Lottie de clima** (MIT, `@meteocons/lottie`) — seção própria no `CATALOGO.md` do pacote `assets-lottie`.
  - `./assets-boards/` (MIT): **74 boards** HTML 1920×1080 de motion graphics adaptáveis pra 9:16 — dirigir via WAAPI (`pause()` + `currentTime`) a partir da timeline; ressalvas no CATALOGO da pasta (placeholder com animação SMIL própria; auto-hospedar fontes).
  - **Áudio-reativo**: Premium = **`@remotion/media-utils` 4.0.541** instalado nos projetos — `visualizeAudio`/`visualizeAudioWaveform` são função pura do frame (`numberOfSamples` precisa gerar potência de 2: usar 64; escala perceptual sqrt na exibição). Prova: vídeo de prova de espectro + composição `ProvaEspectro` (entry `src/prova-espectro-entry.ts` no projeto do Studio). Padrão = **`peaks.py`** (kit do heditor) pré-computa picos JSON via ffmpeg e a composição desenha a waveform em canvas dirigida pela timeline — **esta é a receita de produção**. wavesurfer.js 7.12.12 (BSD-3) está em `~/.heditor/assets/js/` (esm+umd) e desenha em página standalone, **mas o canvas dele NÃO pintou dentro da captura do HyperFrames** — não usar como fonte visual em composição HF renderizada; só previews/ferramentas. Prova combinada da onda 2 no padrão: um vídeo de prova (projeto `./prova-onda2/`).
- **Onda 3 — stack ampliada (2026-11-08)**:
  - **Padrão (biblioteca do heditor)**: + `maplibre-gl` 4.7.1 (+ `pmtiles.js`), `rough.min.js` (traço à mão com **seed** — mesmo rabisco a cada render), `splitting.min.js` + css, `vivus.min.js` (seek explícito via `setFrameProgress(0..1)`), `zdog.dist.min.js` (**pinado 1.1.3**), `d3.min.js` 7.9.0 — além do GSAP completo e dos players da onda 1.
  - **Premium**: pacotes no projeto Studio: `@paper-design/shaders-react` 0.0.82 e `d3` 7.9.2 (**só matemática** — escalas/paths; **NUNCA** `d3.transition()`, que é timer e quebra o determinismo). **Biblioteca de componentes** `./remotion-componentes/`: Remocn (**789 componentes MIT** — shaders, captions karaoke/word-pop, transições) + lanes seletivas do RemotionUI (TextAnimator, Maps, Shaders, Mograph) — **consultar o `CATALOGO.md` de lá antes de escrever componente novo**.
  - **Mapas**: `./assets-mapas/` — MapLibre GL JS + PMTiles de z15 (39 MB, arquivo local) + estilos Protomaps (flavors CC0). **REGRA**: crédito `© OpenStreetMap contributors` **dentro** da cena de mapa; `jumpTo()` por frame (nunca `flyTo`/`easeTo`, que têm timers próprios); tiles locais servidos com Range (`tools/servidor.cjs` na pasta).
  - **Cor/LUTs**: `./assets-luts/` (FreshLUTs **CC0**, WaveSpeed 55 looks **CC0**, cameraluts **MIT** de conversões técnicas) aplicados via `lut3d` do ffmpeg. O arsenal do **ffmpeg local** (8.1.2, 549 filtros) está catalogado em `./assets-ffmpeg-presets/PRESETS.md`: xfade com 58 transições + custom, `minterpolate`, vidstab 2 passes, ducking `sidechaincompress`, loudnorm — custo zero, já instalado.
  - **ISF**: `./assets-isf/` — shaders do repo **oficial VIDVOX** (MIT): **263 single-pass aprovados** e **47 persistentes BANIDOS** (feedback quebra o seek; listas no CATALOGO da pasta). Runner próprio adiado; shaders de comunidade (editor.isf.video) ficam fora por padrão (licença por arquivo).
  - **Ilustrações CC0**: `./assets-ilustracoes/` (Open Peeps, Humaaans, Open Doodles — bulk CC0). **unDraw**: só item a item dentro de projeto; **nunca** scrape/bulk nem espelhar.
  - **Emoji**: `./assets-emoji/` — Microsoft Fluent Emoji (MIT: 3D PNG + Color/Flat SVG, ~1.500) como set principal + Noto Emoji estático (Apache-2.0) secundário. Zero crédito em tela nos dois.
  - **Recorte de produto (só stills)**: rembg **PINADO** no modelo `u2net` (Apache-2.0) — receita e prova em `./assets-rembg/CATALOGO.md`. ⛔ **NUNCA** o default atual `bria-rmbg` (exige acordo pago pra uso comercial). Sem consistência temporal: nada de vídeo/frame a frame.
- **Uso por padrão nas produções novas**: transições da lib (`@remotion/transitions`) em vez de transições caseiras no Premium; **SplitText** na tipografia cinética do padrão; **Lottie** pros elementos animados prontos (sucesso, confete, setas, brilhos) nos dois motores. Provas renderizadas e conferidas em vídeos de prova (Premium, padrão GSAP+Lottie e padrão expandido, 7 segmentos conferidos frame a frame: domain-warp do `@hyperframes/shader-transitions`, bloco `flash-through-white` do Registry, componentes `grain-overlay`+`vignette`, `Swirl` do gl-transitions pelo runner, `RGBSplitFilter` do Pixi sobre foto real, dotLottie via `setFrame`, tsParticles com seed).

## Motores e ferramentas (onde ficam)

| Motor | Uso | Local |
|---|---|---|
| **ElevenLabs v4** (`eleven_v4`) | **A locução — única rota, sem exceção** (narração, personagens, dublagem) | conector ElevenLabs configurado; direção: skill `direcao-vocal-arquetipos` (LINGUAGEM-V4.md) |
| Motores locais de voz (Kokoro, Chatterbox, Fish Speech, edge-tts, TTS do sistema) | **DESCONTINUADOS** — não usar como rota nem como fallback | (histórico: ambientes locais de TTS) |
| audio-separator + yt-dlp | Separação de faixas e download | ambiente local com audio-separator + yt-dlp |
| FFmpeg do sistema | Montagem, rubberband (ritmo/tom), loudnorm, legendas ASS | `/usr/bin/ffmpeg` |
| Biblioteca de músicas + Arsenal de Sons | Músicas/SFX CC0, fonte Anton; efeitos gerados (ElevenLabs SFX) | biblioteca local de músicas/SFX CC0; catálogo e gerados na skill `arsenal-de-sons` |
| Geração de vídeo/imagem | Cenas de até ~10 s por geração; vídeos longos se montam por cenas | ferramenta de mídia da plataforma |

## Matriz de decisão — locução

| Necessidade | Motor | Por quê |
|---|---|---|
| **Qualquer locução** (rascunho, final, personagem, dublagem) | **ElevenLabs v4** | Única rota desde 2026-11-07 — o que muda é a voz e a direção (arquétipo/etiquetas), nunca o motor |
| Sem chave válida ou sem saldo | **Parar e avisar o usuário** | Sem fallback local — Kokoro/Chatterbox/Fish/edge-tts/TTS do sistema estão descontinuados |

Antes de gerar em lote, conferir o saldo de caracteres (comando de saldo do conector).

## Rotas de produção

### R1 — Documentário/curiosidade narrado (vertical 9:16)
Skills: `documentary-montage-production` → `explainer-video-production` → locução (matriz acima) → montagem FFmpeg → `audio-mixing-mastering` → `captions-media-accessibility`.
Receita validada: roteiro com fatos conferidos → 1 clipe gerado por cena, **sem texto queimado** → narração dita a duração das cenas → legendas em Anton via ASS na edição → trilha da biblioteca CC0 a ~−20 dB sob a voz → loudnorm −15 LUFS/TP −1,5 → QC com frames das legendas.

### R2 — Vídeo falado (talking-head, aula, live) → Reel/Short ou longo
Skills em cadeia: `cut-silences` → `cut-mistakes` → `heditor` (ou `edit-video`) → `short-form-edit` (se curto) / `video-storytelling` (se longo) → `hyperframes-video-beats` → legendas.
Regra do pipeline: silêncios primeiro, erros depois, motion por último.

### R3 — Promo/motion de produto
Skills: `video-shotcraft` (receitas de cena cinematográficas, sync com a batida) ou `remotion-motion-graphics`; apoio de `hyperframes` + `hyperframes-registry` + `gsap` + `style-library`. Para site virar vídeo: `website-to-hyperframes`. Showreel curto de marca: `motion-showreel`. Quando o usuário disser **"Premium"**, é esta rota com Remotion + `video-shotcraft`; **"padrão"** é a rota HyperFrames (`heditor`) — ver a seção "Nomenclatura do usuário e formatos".

### R4 — Playback/karaokê a partir de YouTube ou arquivo
Skills: `karaoke-maker` (vídeo de karaokê com letra sincronizada) + motor local.
Receita: yt-dlp baixa o áudio → **audio-separator** separa:
- playback comum: modelo vocal/instrumental Roformer de alta qualidade;
- **manter coral/backing e tirar só a voz principal: modelo tipo `karaoke` ou preset ensemble `karaoke`**;
- remix por faixas: separação 4–6 stems (bateria, baixo, guitarra, piano, outros, voz) e rebalanceio por volume na mixagem.
Ajuste de ritmo/tom: FFmpeg `rubberband` (tempo sem mudar o tom; tom sem mudar o tempo). Acabamento: `audio-mixing-mastering`. Entregar MP3/WAV e, se pedido, o MP4 de karaokê.

### R5 — Música/jingle original
Skills: `music-supervision-scoring` (brief: estilo, BPM, tom, estrutura) → `ace-step` (motor ACE-Step 1.5 local, MIT; nesta máquina preferir a variante **turbo** e durações curtas por vez) → `audio-mixing-mastering` → `add-music` (integrar ao vídeo). Videoclipe: `music-video-production`; foley a partir de vídeo: `video-to-audio-foley`.

### R6 — Dublagem/localização
Skills: `localization-dubbing-production` → `dialogue-editing-adr` → locução **ElevenLabs v4** no idioma-alvo → sincronização e mixagem.

### R7 — Acabamento (toda produção passa por aqui)
`audio-mixing-mastering` (mix/master), `arsenal-de-sons` (**passo obrigatório de som**: consultar o `CATALOGO.md` e reutilizar antes de gerar/buscar qualquer efeito ou trilha; o que for gerado via ElevenLabs SFX entra no arsenal catalogado), `sound-design-foley` (direção de SFX), `captions-media-accessibility` (legendas), `captura-natural` (**obrigatória quando há captura de tela**: método de gravação humana + conferência de naturalidade e frames-flash da matéria-prima), `media-use` (buscar/produzir assets que faltam; o código dela ainda conhece vários provedores de TTS, mas **a rota de locução é só ElevenLabs v4** — princípio 1).

### R8 — Vídeo teológico/devocional narrado longo (≥3 min)
1. **Evidência primeiro** (`documentary-montage-production`): antes do roteiro, montar `fontes.md` no diretório do projeto separando FATO (léxico/texto bíblico verificável) de TRADIÇÃO (ensinos pregados sem lastro acadêmico — entram no roteiro atribuídos como tradição, nunca como fato). Roteiro só depois da checagem.
2. **Roteiro em blocos** de ~55–70 palavras (8 blocos ≈ 500 palavras ≈ 3min20 de locução). Estrutura: gancho na palavra/conceito → profundidade → contraste → chamado (CTA no bloco final). Skills: `copy-humanizada` + `oratoria`.
3. **Locução medida por bloco** (ElevenLabs v4; voz e arquétipo definidos na `direcao-vocal-arquetipos`; conferir o saldo de caracteres antes do lote): gerar bloco a bloco e **medir os arquivos em disco com ffprobe na mesma sessão da montagem** — o script de montagem deve derivar TODAS as durações (cenas e legendas) dos arquivos medidos, nunca de números anotados. Ritmo no v4 **se escreve, não se ajusta por número**: frase curta = seco/rápido; frase longa com vírgulas = peso/lentidão; pausa medida se faz na montagem. Só montar quando o total medido ≥ o alvo com folga de ~5%.
4. **Cenas híbridas** (o limite é 6 vídeos gerados por mensagem): ≤6 clipes de movimento para os momentos-chave + imagens geradas com Ken Burns (`zoompan`) para os demais beats. Durações de cena amarradas às fronteiras dos blocos de narração. Assuntos sagrados: imagética **simbólica** (objetos, silhuetas, luz, paisagem), sem retratar rostos sagrados.
5. **Montagem**: clipes desacelerados via `setpts` (fator = duração-alvo ÷ duração-medida por ffprobe); imagens 1440×2560 → zoompan → 720×1280@30. Trilha contemplativa em loop a ~0,15 sob a voz, fade-out de 5 s; legendas ASS por bloco (fonte Anton, caixa alta, ~6 palavras/linha, máx. 2 linhas) geradas por script a partir das durações medidas; loudnorm −15 LUFS / TP −1,5. Portões de QC da seção própria, sempre.
6. **Armadilha de cenário gerado**: conferir TODOS os quadros de cenas culturalmente marcadas antes de entregar — um clipe gerado pode trazer ornamentos de outra cultura; cena defeituosa se substitui por reuso de outro asset do projeto e remonta, sem gastar nova geração.

### R9 — Cenas a partir de fotos reais (referência → imagem nova ou animação)
Skill-mestra: `replicar-cenas` (modos replicar / consistência / animar, ficha da referência, bloco travado de descrição, regra do rosto do usuário inalterado). Apoio: `character-design-continuity`, `storyboard-previsualization`, `cinematic-shot-direction`, `ecommerce-product-imagery`. Os clipes animados entram nas rotas R1/R3/R8 como cenas normais. Texto de logo/cardápio nunca vai ao gerador: compõe-se depois, no editor.

**Tipografia de qualquer produção**: skill `tipografia-e-letras` — catálogo e papéis das fontes livres instaladas localmente (+ Anton nos assets da biblioteca de músicas); `draw-your-font` cria fonte da caligrafia do próprio usuário.

## Quirks desta máquina (não redescobrir)

- pip com pacotes grandes (torch): usar um `TMPDIR` com espaço (o /tmp pode ser pequeno) e torch **CPU** pelo índice do PyTorch.
- Geração de vídeo da plataforma: ~10 s por clipe. Vídeo longo = montar cenas com FFmpeg (R1).
- `bc` pode não estar instalado: aritmética em scripts de build usa `awk`, nunca `bc`.
- Geração de imagens: máx. 4 chamadas por resposta — planejar os lotes de imagens nesse ritmo.

## Portões de QC antes de entregar

1. `ffprobe`: duração, resolução, codecs batem com o pedido.
2. Loudness medida (alvo redes sociais: −14 a −16 LUFS, pico verdadeiro ≤ −1 dBTP).
3. Frames amostrados: legendas legíveis e bem posicionadas; **nenhuma imagem ou elemento visual pode invadir a área segura das legendas** (a faixa inferior completa que a composição de legendas ocupa, com sua altura real — conferir nos grabs de TODAS as cenas, não só nas de tela cheia); sem trechos pretos ≥ 1 s (blackdetect). **Se a peça tem captura de tela: contar os frames-flash** (skill `captura-natural`: frame em branco na região da tela — luminância média ≥ 0,96 e desvio ≤ 0,03) — **alvo 0 nas cenas de jornada** — e incluir o número no relatório de QC.
4. Áudio: voz inteligível sobre a trilha; sem silêncios mortos no início/fim.
5. Relatar ao usuário qualquer defeito conhecido e o que foi verificado — nunca só "pronto".
