// INÍCIO
"use strict";

Idioma.iniciar();
let emPe = null;

// Redimensiona todas as cenas vivas quando a janela muda
new ResizeObserver(ajustarTudo).observe(document.getElementById("tela"));
window.addEventListener("resize", ajustarTudo);
window.addEventListener("orientationchange", () => setTimeout(ajustarTudo, 300));
document.addEventListener("visibilitychange", ajustarTudo);
window.addEventListener("pageshow", ajustarTudo);
window.visualViewport?.addEventListener("resize", ajustarTudo);

// O Safari do iPhone às vezes muda o tamanho da página (barras, notch) sem avisar: confere sempre
let tamanhoAnterior = "";
setInterval(() => {
  const t = document.getElementById("tela"), s = areaSegura();
  const agora = [t.clientWidth, t.clientHeight, s.esq, s.dir, s.topo, s.base].join();
  if (agora !== tamanhoAnterior) ajustarTudo();
  tamanhoAnterior = agora;
}, 400);

function ajustarTudo() {
  ajustarMoldura();
  for (const cena of Cena.vivas) cena.medir();
  atualizarBloqueio();
}

// COMPUTADOR: janela muito alta ou muito larga ganha faixas pretas, como no app de Mac,
// em vez de esticar a continuação do cenário (proporções em js/config.js)
function ajustarMoldura() {
  const tela = document.getElementById("tela");
  if (telaDeToque || ehCelular) return;
  const L = innerWidth, A = innerHeight;
  const largura = Math.min(L, A * CONFIG.proporcaoMaximaNoComputador);
  const altura = Math.min(A, L / CONFIG.proporcaoMinimaNoComputador);
  Object.assign(tela.style, {
    left: (L - largura) / 2 + "px", right: "auto", width: largura + "px",
    top: (A - altura) / 2 + "px", bottom: "auto", height: altura + "px",
  });
}
ajustarMoldura();

// CELULAR OU TABLET EM PÉ: o jogo fica bloqueado, com o aviso para virar o celular
function atualizarBloqueio() {
  const aviso = document.getElementById("vire");
  aviso.querySelector("strong").textContent = texto(ehCelular ? "girar" : "girarTablet");
  aviso.querySelector("span").textContent = texto("trava");
  const agora = (ehCelular || telaDeToque) && innerHeight > innerWidth; // celular e tablet (iPad) só deitados
  if (agora === emPe) return;
  emPe = agora;
  aviso.hidden = !agora;
  document.getElementById("tela").toggleAttribute("inert", agora);
  for (const v of document.querySelectorAll("video")) { // o vídeo final espera o celular deitar
    if (agora && !v.paused) { v.pause(); v.dataset.esperando = ""; }
    if (!agora && "esperando" in v.dataset) { v.play(); delete v.dataset.esperando; }
  }
}
atualizarBloqueio();

// Nada de menu de contexto ao segurar o dedo sobre a arte
document.addEventListener("contextmenu", (e) => e.preventDefault());

Promise.all([
  document.fonts.load('40px "Gibi"'), document.fonts.load('700 40px "Gibi"'), document.fonts.load('40px "Manuscrita"'),
]).catch(() => {}).then(() => {
  // Para testar uma tela direto: index.html?cena=missao2
  const telas = {
    about: abrirAbout, missao1: abrirMissao1, ar: abrirAr, missao2: abrirMissao2, missao3: abrirMissao3,
    mesa: (anterior) => abrirMesa(anterior, new Set(["Fita", "Conversor"])),
  };
  const pedida = new URLSearchParams(location.search).get("cena");
  (telas[pedida] || abrirMenu)(null);
});
