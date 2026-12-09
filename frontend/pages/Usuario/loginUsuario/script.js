const form = document.querySelector("#formLogin");
const msg = document.querySelector("#mensagemErro");

function mostrar(texto, tipo) {
    msg.className = "";
    void msg.offsetWidth; // reinicia a animação da mensagem
    msg.textContent = texto;
    msg.className = tipo; // "erro" ou "sucesso"
}

form.addEventListener("submit", function (event) {
    event.preventDefault();

    // Valida campos vazios e e-mail inválido (usa o required e o type="email" do HTML)
    if (!form.checkValidity()) {
        mostrar("Preencha um e-mail válido e a senha.", "erro");
        return;
    }

    const dados = {
        email: form.elements.email.value.trim(),
        senha: form.elements.senha.value,
        lembrar: form.elements.lembrar.checked
    };

    // TODO (backend): enviar "dados" para a API de login com fetch (POST)
    // e tratar a resposta (sucesso, erro e redirecionamento).

    mostrar("Formulário preenchido com sucesso!", "sucesso");
});