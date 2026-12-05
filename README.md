# Video Skills

Skills de edição e produção de vídeo para o Muse — só o método, sem conteúdo produzido.

Cada pasta é uma skill independente: copie a pasta da skill para o diretório de
custom-skills do seu Muse e ela passa a valer nas conversas.

## Instalação automática

Para a IA (ou você) instalar todas as 44 skills de uma vez, aceitando a licença
MIT automaticamente — sem nenhuma pergunta no meio:

```bash
gh repo clone romulovidal/video-skills /tmp/video-skills && bash /tmp/video-skills/install.sh --yes
```

O comando clona o repositório e copia todas as skills para `~/workspace/custom-skills/`.
Para instalar em outro diretório: `SKILLS_DIR=/outro/lugar bash /tmp/video-skills/install.sh --yes`.
Sem `gh`, troque o primeiro comando por `git clone https://github.com/romulovidal/video-skills.git /tmp/video-skills`.

## Orquestrador

| Skill | O que faz |
|---|---|
| `orquestrador-de-midia` | Decide quais skills usar em cada pedido de vídeo, locução, música, playback ou dublagem, e em que ordem |

## Edição

| Skill | O que faz |
|---|---|
| `edit-video` | Editar um vídeo |
| `heditor` | Edição criativa (Reels e longo) |
| `short-form-edit` | Edição de vídeo curto |
| `make-a-video` | Do zero ao MP4 final |
| `cut-silences` | Cortar silêncios |
| `cut-mistakes` | Cortar erros e repetições |
| `documentary-montage-production` | Montagem de documentário |
| `explainer-video-production` | Vídeo explicativo |
| `music-video-production` | Clipe musical |

## Legendas e ritmo

| Skill | O que faz |
|---|---|
| `captions-media-accessibility` | Legendas e acessibilidade de mídia |
| `video_reading_time_pacing` | Tempo de leitura na tela a partir da contagem de caracteres |
| `ministry_playback_videos` | Vídeos de playback de louvor (páginas fixas de 2 linhas) |

## Transição, efeitos e motion

| Skill | O que faz |
|---|---|
| `hyperframes` | HyperFrames |
| `hyperframes-cli` | HyperFrames via CLI |
| `hyperframes-registry` | Registro de blocos HyperFrames |
| `hyperframes-video-beats` | Beats de vídeo no HyperFrames |
| `gsap` | GSAP |
| `remotion-motion-graphics` | Motion graphics com Remotion |
| `bang-motion` | Motion graphics para web |
| `motion-showreel` | Showreel de motion |
| `media-use` | Mídia no HyperFrames |
| `style-library` | Biblioteca de estilos reutilizáveis |

## Aprendizado de conteúdo

| Skill | O que faz |
|---|---|
| `aprendiz-de-videos` | Aprender com vídeos de referência |
| `video_study_source_check` | Verificar a fonte exata de um vídeo antes de analisar |
| `replicar-cenas` | Replicar cenas a partir de foto real |
| `website-to-hyperframes` | Transformar site em vídeo HyperFrames |

## Direção e narrativa

| Skill | O que faz |
|---|---|
| `cinematic-shot-direction` | Direção de planos cinematográficos |
| `storyboard-previsualization` | Storyboard e pré-visualização |
| `video-storytelling` | Narrativa em vídeo |
| `video-shotcraft` | Vídeo de produto com cara de cinema |
| `video-talkcraft` | Vídeo falado (talking-head) |
| `character-design-continuity` | Consistência de personagem |
| `personagem-3d-partes` | Personagem 3D animável por partes |
| `oratoria` | Oratória e retórica — estrutura de falas que prendem, roteiro para falar e para o ElevenLabs v4 |
| `direcao-vocal-arquetipos` | Direção de voz por arquétipos — etiquetas de emoção, stability e arco por cena no ElevenLabs v4 |

## Vídeo para anúncio

| Skill | O que faz |
|---|---|
| `ecommerce-video-ads` | Anúncios em vídeo para e-commerce |
| `product-video-hooks` | Ganchos de vídeo para produto |
| `cloning-video-ads` | Clonar anúncios em vídeo |
| `ai-ugc-ad-video` | Anúncios UGC com IA |
| `adapting-formats` | Adaptar formato de anúncio |
| `short-form-video` | Vídeo curto vertical (HyperFrames) |

## Áudio de fundo e efeitos sonoros

| Skill | O que faz |
|---|---|
| `add-music` | Gerar e integrar música de fundo |
| `sound-design-foley` | Direção de sound design e foley |

## Como instalar

```bash
cp -r <skill> ~/workspace/custom-skills/
```

Depois é só pedir ao Muse para usar a skill — o orquestrador (`orquestrador-de-midia`)
roteia o pedido para a skill certa quando o pedido é de vídeo, locução, música,
playback ou dublagem.
