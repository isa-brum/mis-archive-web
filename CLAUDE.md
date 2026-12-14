# MIS Archive — versão web

Versão web do jogo MIS Archive, de Isabella Brum. O app (fonte de verdade da arte, dos textos e das posições)
fica em `../MIS Archive 1.3` (versão 1.3; antes era `../MIS Archive`) e tem seu próprio `CLAUDE.md`; as regras de lá valem aqui.
`copiar_assets.py` ainda procura `../MIS Archive`: passe o caminho (`python3 ferramentas/copiar_assets.py "../MIS Archive 1.3"`).

- Fale em português e explique de forma simples. Isabella é artista e designer.
- Nunca altere, comprima nem regenere imagens, fontes ou vídeo: `assets/` e `dados/` são gerados por
  `ferramentas/copiar_assets.py` (cópia byte a byte). Se precisar de variação, pergunte antes.
  Exceção autorizada pela Isabella (14/12/2026): `assets/video/VideoDigitalizacao.mp4` é 640×480, não o 192×144 do app
  (pixelava no computador). Montado do vídeo original do MIS (`../../13. Vídeo original cedido pelo MIS/`, 640×480) com
  AVFoundation (preset 640×480, H.264, sem som), com os cortes do app 1.3: abertura = original a partir do quadro 130 (4,34 s),
  180 quadros; depois 75 quadros (2,5 s) de cada trecho, subindo uma fração da altura com preto embaixo: 2:26,5 (20%),
  3:36,5 (12%), 7:49,3 (15%), 5:23,5 (0%), 7:07,5 (28%). Total 18,5 s. Rodar `copiar_assets.py` de novo volta o vídeo
  para 192×144: depois, recoloque o de 640×480.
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
  com a proporção da janela; no celular (`ehCelular`) valem as regras da versão de iPhone, com faixas pretas, e em pé o jogo é bloqueado; na Missão 1 a primeira gaveta não é
  clicável (no app ela chama imagens que não existem); na mesa, cada objeto só vale no seu lugar;
  "© 2026 Isabella Brum", discreto, no canto de cima, à direita, do menu (`avisoDeDireitos()` em `js/menu.js`).
- Missão 3 (como no app 1.3): arrastar a fita ou o conversor na sala antes de ler o quadro mostra "check your task board" por 2,5 s;
  depois de ler, o arraste abre a mesa. Um clique parado no inventário não conta como arraste (mais de 10 px).
- Versão para computador, sem internet, entregue ao MIS Campinas em 14/12/2026 (marca `entregue-mis-campinas-2026-12-14` no git):
  um .zip com `Jogar MIS Archive.html` (abre `jogo/index.html`), a pasta `jogo/` (sem `ferramentas`, `CNAME`, `.git` e sem os `?v=`),
  LEIA-ME, termos de uso (uso gratuito pelo museu; o jogo é sempre gratuito para quem joga) e a lista de impressões digitais SHA-256.
