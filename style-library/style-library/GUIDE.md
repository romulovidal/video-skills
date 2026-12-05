# Style Library — Guia

Biblioteca de estilos reutilizáveis para produções de vídeo. Criada a partir de produções reais aprovadas — nada aqui é rascunho inventado: cada pacote nasce de um vídeo entregue.

## Como usar

1. Leia este guia e o `registry.json`.
2. Filtre por estilo/uso antes de abrir cartões individuais.
3. Leia o `DESIGN.md` e o `tokens.css` do estilo escolhido e respeite os limites de slots do `manifest.json` de cada cartão.
4. Copie o cartão para o `compositions/` do projeto, localize CSS/fontes/GSAP, preencha os `data-slot`, e ligue o timing pela skill de HyperFrames (ou adapte para Remotion mantendo tokens e movimento).
5. **QA obrigatório:** lint + render na resolução real do projeto, conferir o frame-herói e a transição, e testar o texto do slot no comprimento MÁXIMO.

## Pacotes

| ID | Estilo | Origem (produção real) | Quando usar |
|---|---|---|---|
| `01-light` | Light | Propaganda oficial + peças de sistema | Peças do sistema, telas reais de loja/painel, FAQ de lojista |
| `02-studio-dark-premium` | Studio Dark Premium | Vídeo de lançamento (Remotion) | Peças do Studio e vídeos de clientes no formato casal |

## Regras da casa que valem para todos os pacotes

- Legendas palavra por palavra do roteiro aprovado; cor por voz quando houver casal (ELA dourado `#FFC53D` / ELE branco).
- Área segura das legendas: 152 px na base do quadro 720×1280 — nenhum elemento visual invade.
- Textos de destaque no centro EXATO do quadro (medido nos grabs).
- Fotos de produto sempre COMPLETAS, nunca cortadas no meio.
- QC antes de entregar: −14 LUFS / TP ≤ −1, blackdetect 0, frames-flash 0, grabs de todas as cenas.
- Peça pública do Studio: NUNCA nome de cliente — só segmento (CONFEITARIA, MARMITAS…).

## Adicionar um estilo

Criar a pasta `NN-nome-do-estilo/` com `DESIGN.md`, `tokens.css`, `manifest.json` na raiz do pacote e `cards/*.html`; atualizar este guia e o `registry.json` no mesmo ato. Manter o copy específico de projeto FORA da biblioteca — cartões da biblioteca são genéricos, com `data-slot` nomeados.
