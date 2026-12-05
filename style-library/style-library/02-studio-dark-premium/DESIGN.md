# Studio Dark Premium — Design

O visual escuro premium do **Studio**, extraído de uma produção aprovada (Remotion; `src/theme.ts` é a fonte de verdade dos tokens).

## Tokens (fonte: `tokens.css`)
- Fundo `#0e0e11` (near-black) com mesh de glows: vermelho da marca + dourado
- Superfícies `#17171d` / `#1e1e26` · Borda `rgba(255,255,255,0.09)`
- Herói: vermelho `#ea1d2c` (glow `rgba(234,29,44,0.45)`)
- Dourado `#FFC53D` = legenda DELA + destaques de promoção · Verde `#1FA855` = WhatsApp
- Texto `#F5F5F7` · Dim `#A7A7B0` · Mudo `#6D6D76`
- Acabamento físico: grade sutil + grain + vinheta sobre o fundo (pilha de 5 camadas da produção)

## Movimento (receitas da produção — skill video-shotcraft)
- **Transições whip-pan "brake"** entre TODAS as cenas: saída ease-in acelerada com blur crescente → entrada com cauda longa `easeOutExpo`; o corte se esconde no blur.
- **Parallax em 3 camadas:** mesh de fundo derivando lento × conteúdo com deriva ±9 px × badges fixos (camada 0).
- **Entradas sempre em spring** com 2–3 propriedades + stagger. Nunca fade puro, nunca easing linear.
- **ScoreSlam (clímax de preço):** cartão paira ~9 frames a 2,6× com blur 10 px → queda de 6 frames em ease-in → pouso 0,965 com spring (damping 14); no impacto, na MESMA frame: anel de impacto (120→1500 px/16f, núcleo branco + glow dourado), 14 fragmentos (seed determinística), shake de tela 18 px com decaimento exponencial e FlashCut de 2 frames. Dígitos do preço pousam 3 frames depois do impacto.
- **Assinatura:** letterspacing animado 30→14 px no "STUDIO" + hold com respiro.

## Easings/springs canônicos
- out `bezier(0.16, 1, 0.3, 1)` · inOut `bezier(0.83, 0, 0.17, 1)` · in `bezier(0.7, 0, 0.84, 0)` · queda do slam `bezier(0.55, 0.09, 0.68, 0.22)`
- springs: snappy {14/160/0.6} · smooth {20/90/1} · bouncy {11/170/0.7} · slam {14/130/0.9}

## Uso típico
- Peças do Studio, vídeos de clientes no formato casal, showreel.
- Provas de clientes: rótulo SÓ pelo segmento + selo "VÍDEO REAL DE CLIENTE" — nunca nome do estabelecimento, inclusive dentro do trecho (varrer os frames).

## Slots e limites
Ver `manifest.json`. Legendas: máx. 42 caracteres/linha, área segura de 152 px, cor por voz (ELA `#FFC53D` / ELE branco).
