---
name: personagem-3d-partes
description: Criar personagens animáveis em visual de render 3D (estilo Pixar) por partes separadas e animá-los no HyperFrames com GSAP — cabeça, torso, braços, pernas e acessórios como camadas com pivô nas juntas. Use quando o usuário pedir desenho animado bonito/reutilizável (ex.: personagens bíblicos), personagem que anda, acena, fala ou gesticula em vídeo, ou comparar técnicas de animação de desenho. Não usa geração de vídeo por IA (bloqueada nesta região) nem Animated Drawings (resultado torto, rejeitado pelo usuário em 2026-12-01).
---

# Personagem 3D por Partes (HyperFrames + GSAP)

Personagem com visual de render 3D, montado em partes separadas e animado por código. O personagem nasce uma vez e é reutilizável em qualquer história: anda, acena, gesticula, segura objetos.

## Fluxo

### 1. Personagem canônico (referência de estilo)
- Gere o personagem completo de corpo inteiro, vista frontal, fundo branco liso, em estilo render 3D (ex.: "personagem 3D estilo Pixar, render suave, cores vivas").
- Trave as âncoras de identidade (rosto, cabelo, roupa, cores, acessório) — seguir a skill `character_design_continuity`.
- Salve o `snapshot_id` da geração aprovada: ele é a base de estilo de todas as partes.

### 2. Partes separadas
- Gere cada parte separadamente, retomando do snapshot canônico (`resume_from_snapshot_id`) para manter o mesmo estilo, sempre em fundo branco liso e vista frontal:
  - cabeça (com cabelo, sem pescoço longo — um toquinho de pescoço ajuda na junta)
  - torso (roupa completa do tronco, sem braços ou com mangas curtas)
  - braço esquerdo e braço direito (com a manga correspondente)
  - perna esquerda e perna direita (com calçado)
  - acessório (cajado, espada, cesto etc.) como peça própria
- Peça cada parte isolada e centralizada. Se uma parte sair em estilo diferente, regere — consistência de estilo entre partes é o que faz o conjunto parecer um personagem só.

### 3. Recorte (fundo transparente)
- Converta cada parte para PNG com fundo transparente (rembg, ou floodfill branco→transparente com ImageMagick quando o fundo for branco limpo).
- Confira cada recorte visualmente: sem halo branco, sem pedaço cortado.

### 4. Rig no HyperFrames
- Monte as partes como camadas `<img>` posicionadas, cada uma com `transform-origin` no ponto da junta (ombro, quadril, pescoço).
- Ordem de camadas: perna de trás → braço de trás → torso → cabeça → perna da frente → braço da frente → acessório na mão.
- Anime com GSAP: ciclo de caminhada (pernas alternando ±20°, braços balançando em oposição, corpo sobe-desce 4–8 px), aceno (braço sobe e oscila), idle (respiração leve), cabeça virando. Pivôs certos = movimento limpo; pivô errado = junta quebrada visível.
- Cenário pode ser gerado em imagem 3D-style também (campo, céu) ou SVG simples atrás.

### 5. Render e QC
- Renderize com o HyperFrames CLI (conferir flags com `--help`; usar `TMPDIR` dentro do projeto — o `/tmp` desta VM é pequeno; renders longos em tmux, nunca em exec em background nem setsid/nohup).
- QC olhando frames do MP4 final: juntas sem buraco, partes sem deslizar, estilo uniforme, movimento legível. Mudança visual só se confirma olhando a tela renderizada.

## Limitações honestas
- É animação 2D com visual 3D (cutout), não 3D real: sem giro de câmera ao redor do personagem nem perspectiva nova sem gerar novas partes.
- Juntas são pivôs rígidos; tecido e cabelo não deformam sozinhos.
- Cada movimento novo (correr, sentar, abraçar) é uma nova coreografia GSAP — mas o personagem e as partes se reaproveitam.

## Ambiente (verificado 2026-12-01)
- `media.generate_video` (image-to-video) está bloqueado nesta região (403 duradouro) — não usar nem agendar retry.
- Animated Drawings (Meta) anima o desenho inteiro mas entorta acessórios e não dá controle — rejeitado pelo usuário para este uso.
