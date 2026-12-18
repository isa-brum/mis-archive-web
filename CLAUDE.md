# MIS Archive — versão web

Versão web do jogo MIS Archive, de Isabella Brum. O app (fonte de verdade da arte, dos textos e das posições)
fica em `../MIS Archive 1.3 - iOS` e tem seu próprio `CLAUDE.md`; as regras de lá valem aqui.
`copiar_assets.py` acha sozinho a pasta `MIS Archive…` de versão mais alta ao lado da web.

- Fale em português e explique de forma simples. Isabella é artista e designer.
- Nunca altere, comprima nem regenere imagens, fontes ou vídeo: imagens, fontes e `dados/` são gerados por
  `ferramentas/copiar_assets.py` (cópia byte a byte). Se precisar de variação, pergunte antes.
- Vídeo final (exceção autorizada pela Isabella, 14/12/2026): a web usa um de 640×480 (o de 192×144 pixelava no
  computador); desde 18/12/2026 o app usa o mesmo arquivo. Ele é feito por `swift ferramentas/montar_video.swift`, a partir do vídeo original do MIS
  (`../../13. Vídeo original cedido pelo MIS/`), com os cortes e o enquadramento do app 1.3 (os tempos estão no script).
  `copiar_assets.py` não toca no vídeo.
- A forma de jogar não muda. Nunca criar alternativa ao arraste da fita.
- Todo texto novo entra em inglês e pt-BR (`TEXTOS_WEB`, em `js/idioma.js`).
- Sem frameworks nem build: HTML, CSS e JS puros.
- Corte máximo = o do iPhone (`js/config.js`); conferir com `node ferramentas/conferir_palco.js`
  e olhar `ferramentas/telas.html`.
- Altura de linha 0,77: o SwiftUI ignora o lineGap da fonte, o navegador não. Não trocar por `normal`.
- Diferenças de propósito em relação ao app: sem pedido de avaliação; botão "pt en" no canto de cima, à esquerda, do menu;
  "sobre", "menu" e "jogar" a 85%; sem faixas pretas no tablet nem no computador em janelas de proporção comum (continuação do cenário, `fundo()` em `js/pecas.js`);
  no computador (mouse), janela mais alta que 1,27 ou mais larga que 2 (largura ÷ altura) ganha faixas pretas, como no app de Mac,
  em vez de esticar o cenário (`ajustarMoldura()` em `js/inicio.js`, valores em `js/config.js`); o corte muda aos poucos
  com a proporção da janela; no celular (`ehCelular`) valem as regras da versão de iPhone, com faixas pretas; em pé o jogo é bloqueado no celular e no tablet (`telaDeToque`, "vire o tablet"); na Missão 1 a primeira gaveta não é
  clicável (no app ela chama imagens que não existem); na mesa, cada objeto só vale no seu lugar;
  bilhete com "ok" à vista: tocar em qualquer lugar da tela dá o ok (`botaoDePagina` em `js/papeis.js`; nas páginas com seta, não);
  no Safari do iPhone/iPad, a faixa da Apple oferece o app da App Store (`apple-itunes-app` em `index.html`);
  "© 2026 Isabella Brum", discreto e na letra do sistema, no canto de cima, à direita, do menu (`avisoDeDireitos()` em `js/menu.js`).
- Missão 3 (como no app 1.3): arrastar a fita ou o conversor na sala antes de ler o quadro mostra "check your task board" por 2,5 s;
  depois de ler, o arraste abre a mesa. Um clique parado no inventário não conta como arraste (mais de 10 px).
- Versão para computador, sem internet, entregue ao MIS Campinas em 14/12/2026 (marca `entregue-mis-campinas-2026-12-14` no git):
  um .zip com `Jogar MIS Archive.html` (abre `jogo/index.html`), a pasta `jogo/` (sem `ferramentas`, `CNAME`, `.git` e sem os `?v=`),
  LEIA-ME, termos de uso (uso gratuito pelo museu; o jogo é sempre gratuito para quem joga) e a lista de impressões digitais SHA-256.
