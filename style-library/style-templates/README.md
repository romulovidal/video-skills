# Style Templates

Modelos de cena inteira (ponto de partida), um por pacote da biblioteca:

| Pacote | Template de cena | Fonte viva |
|---|---|---|
| `01-light` | Cena de prova com tela real (loja mobile 430×932 a 1:1 / painel desktop focado) + cartões do pacote | Projetos das peças do sistema |
| `02-studio-dark-premium` | Composição Remotion completa (fundo mesh 5 camadas, whip-brake, parallax, ScoreSlam, assinatura) | Projeto Remotion (`src/theme.ts`, `src/lib.tsx`, `src/scenes.tsx`) |

Ao iniciar um projeto novo: copie os cartões do pacote para o projeto, localize CSS/fontes/dependências, preencha os `data-slot` e faça o QA do GUIDE.md (render na resolução real, frame-herói, transição, slot no comprimento máximo). Copy específica de projeto NÃO volta para a biblioteca.
