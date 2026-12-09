const formLogin = document.querySelector("#formLogin");
const email = document.querySelector("#email");
const senha = document.querySelector("#senha");
const lembrar = document.querySelector("#lembrar");
const btnLogin = document.querySelector(".btn-login");
const mensagemErro = document.querySelector("#mensagemErro");

// Enquanto não existe backend, deixe true: o login é só simulado.
// Quando a API estiver pronta, mude para false.
const MODO_DEMO = true;

// Troque pela rota real do seu backend quando ele existir
const API_LOGIN = "/api/auth/login";

function mostrarMensagem(texto, tipo) {
    mensagemErro.className = "";
    void mensagemErro.offsetWidth; // força o navegador a reiniciar a animação
    mensagemErro.textContent = texto;
    mensagemErro.className = tipo; // "erro" ou "sucesso" (veja o CSS)
}

function setCarregando(carregando) {
    btnLogin.disabled = carregando;
    btnLogin.textContent = carregando ? "Entrando..." : "Entrar";
}

formLogin.addEventListener("submit", async function (event) {
    event.preventDefault();

    // Só o e-mail recebe trim. Espaços na senha podem fazer parte dela.
    const emailValor = email.value.trim();
    const senhaValor = senha.value;

    if (emailValor === "" || senhaValor === "") {
        mostrarMensagem("Preencha todos os campos!", "erro");
        return;
    }

    if (!email.checkValidity()) {
        mostrarMensagem("Digite um e-mail válido!", "erro");
        return;
    }

    setCarregando(true);
    mostrarMensagem("", "");

    // MODO DEMONSTRAÇÃO: simula uma resposta e não chama servidor nenhum
    if (MODO_DEMO) {
        setTimeout(function () {
            mostrarMensagem("Formulário preenchido com sucesso! (modo demonstração)", "sucesso");
            setCarregando(false);
        }, 800);
        return;
    }

    try {
        const resposta = await fetch(API_LOGIN, {
            method: "POST",
            headers: { "Content-Type": "application/json" },
            credentials: "include", // necessário se o servidor usar cookie de sessão
            body: JSON.stringify({
                email: emailValor,
                senha: senhaValor,
                lembrar: lembrar.checked
            })
        });

        if (!resposta.ok) {
            // Mensagem genérica de propósito: não revela se o e-mail existe
            const mensagem = resposta.status === 429
                ? "Muitas tentativas. Aguarde alguns minutos."
                : "E-mail ou senha incorretos.";
            mostrarMensagem(mensagem, "erro");
            return;
        }

        mostrarMensagem("Login realizado! Redirecionando...", "sucesso");
        window.location.href = "../home/home.html"; // ajuste para sua rota

    } catch (erro) {
        mostrarMensagem("Não foi possível conectar ao servidor. Tente novamente.", "erro");
    } finally {
        setCarregando(false);
    }
});