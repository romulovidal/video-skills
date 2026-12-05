---
name: replicar-cenas
description: Pegar fotos de referência reais (pessoas, produtos, pratos, lugares) e replicar em imagens novas consistentes ou animar para virar cenas de vídeo. Use quando o usuário mandar uma foto e pedir "faz uma cena com isso", "cria variações dessa foto", "anima essa imagem", manter o mesmo personagem/produto em várias cenas, ou transformar fotos reais (ex.: pratos e fachada de loja) em material de vídeo.
---

# Replicar Cenas — de foto real a cena nova

A referência manda. O trabalho é extrair dela o que deve permanecer (identidade, produto, composição, luz) e declarar o que muda (cenário, horário, ângulo, ação) — sem deixar o modelo "inventar" o que era para ficar igual.

## Os 3 modos

1. **Replicar (imagem nova)**: nova imagem a partir da referência — mesmo sujeito/produto, nova situação. Ferramenta: geração de imagem passando a foto como referência de identidade/estilo.
2. **Consistência (série de cenas)**: o mesmo personagem/produto em N cenas. Skill de apoio: `character-design-continuity`. Técnica: gerar a cena-âncora primeiro, aprovar, e encadear as seguintes a partir dela (snapshot encadeado + bloco de descrição travado, abaixo).
3. **Animar (foto → clipe)**: a foto vira clipe de ~10 s com movimento de câmera/ação sutil. Ferramenta: geração de vídeo passando a imagem como entrada. Clipe entra na montagem pelas rotas do `orquestrador-de-midia`.

## Fluxo

1. **Classificar a referência**: pessoa / produto-prato / lugar / composição-estilo. Guardar o arquivo no diretório do projeto (`referencias/`).
2. **Ficha da referência** (3 linhas, no roteiro do projeto): o que NÃO pode mudar · o que vai mudar · luz/paleta dominante.
3. **Bloco travado de descrição**: escrever uma descrição curta e reutilizável do sujeito (rosto, roupa, cores do produto, marca) — repetir idêntica em todos os prompts da série. É isso que segura a consistência entre gerações independentes.
4. **Gerar a âncora** e comparar lado a lado com a referência (identidade, proporções, cores). Se a âncora desvia, corrigir nela — nunca empilhar cena sobre âncora ruim.
5. **Derivar as cenas** (variações ou animação) uma a uma, conferindo cada saída contra a ficha.
6. **QC**: identidade preservada? produto íntegro (nada de ingrediente/embalagem deformados)? texto da referência não virou rabisco? Declarar desvios ao entregar.

## Regras que não quebram

- **Foto do usuário**: edição mantém o rosto dele inalterado — regra permanente. Nada de rejuvenescer, estilizar ou trocar feições sem pedido explícito.
- Só replicar material que é do usuário, de uso livre ou licenciado. Foto de cliente/terceiro entra com a mesma cautela de privacidade de qualquer arquivo do usuário.
- Referência com texto/logo: esperar degradação na geração; quando o texto importa (cardápio, embalagem), compor o texto depois, no editor — não confiar no gerador.

## Usos prontos

- **Prato real → cena de anúncio**: foto do prato vira clipe animado (vapor subindo, push-in lento) para Reels — modo 3 sobre a rota R3 do orquestrador.
- **Fachada/interior da loja → variações**: mesmo lugar em outro horário/luz para capas e stories — modo 1.
- **Dono/personagem recorrente**: série de cenas com a mesma pessoa — modo 2, com a regra do rosto acima.

## Skills de apoio

`character-design-continuity` (consistência), `storyboard-previsualization` (planejar as cenas antes de gerar), `cinematic-shot-direction` (linguagem de câmera das cenas), `ecommerce-product-imagery` (produto em contexto comercial), `style-library` (estilos reutilizáveis do kit de edição).
