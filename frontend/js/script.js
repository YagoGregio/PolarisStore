const contador = document.getElementById("contador");
const botoes = document.querySelectorAll(".btn-adicionar");
let quantidade = 0;

botoes.forEach(function (botao) {
  botao.addEventListener("click", function () {
    quantidade++;
    contador.textContent = quantidade;
  });
});