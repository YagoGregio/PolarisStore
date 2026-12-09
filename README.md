# Polaris Store

Projeto full stack de uma loja virtual de roupas. O site exibe a vitrine de produtos, tem carrinho com contador e telas de usuário (login, cadastro e recuperação de senha). O banco de dados MySQL já está modelado; o back-end (Node.js) ainda está em construção.

## Status do projeto

| Parte | Situação |
| --- | --- |
| Banco de dados (MySQL) | Modelado (MER/DER e script SQL) |
| Front-end: vitrine | Pronta, com contador do carrinho |
| Front-end: login | Tela e validação prontas; integração com a API pendente |
| Front-end: cadastro | Tela com máscaras e validação de CPF; integração com a API pendente |
| Front-end: esqueceu a senha | Tela criada; script ainda vazio |
| Back-end (Node.js) | Estrutura criada; `server.js` ainda vazio |

## Tecnologias

- HTML, CSS e JavaScript puro (arquivos separados)
- Node.js (back-end)
- MySQL (banco de dados)

## Estrutura de pastas

```
polarisstore/
├── backend/
│   └── src/
│       └── server.js
├── database/
│   └── polarisStore.sql
├── frontend/
│   ├── index.html
│   ├── css/style.css
│   ├── js/script.js
│   └── pages/
│       └── Usuario/
│           ├── loginUsuario/
│           ├── cadastroUsuario/
│           └── esqueceuSenha/
├── img/
└── README.md
```

## Banco de dados

O script `database/polarisStore.sql` cria o banco `polarisStore` com as tabelas abaixo.

| Tabela | Descrição |
| --- | --- |
| `clientes` | Dados de acesso e contato do cliente (e-mail único) |
| `enderecos` | Endereços de entrega ligados ao cliente |
| `categorias` | Categorias dos produtos |
| `produtos` | Produtos à venda, com preço, imagem e flag `ativo` |
| `variacoes` | Tamanho, cor e estoque de cada produto |
| `formas_pagamentos` | Formas de pagamento aceitas |
| `pedidos` | Pedidos com status, frete e total |
| `itens_pedido` | Itens de cada pedido, com quantidade e preço unitário |

Status possíveis de um pedido: `Pendente`, `Processando`, `Enviado`, `Entregue` e `Cancelado`.

Os diagramas ficam na pasta `img/`: `polarisStore-MER.drawio.png` (modelo conceitual) e `polarisStore-DER.drawio.png` (modelo lógico).

### Como criar o banco

1. Instale e inicie o MySQL.
2. Execute o script:

```bash
mysql -u seu_usuario -p < database/polarisStore.sql
```

## Como rodar o front-end

Como o front-end é HTML, CSS e JS puro, não precisa instalar nada:

1. Abra a pasta `frontend/`.
2. Abra o arquivo `index.html` no navegador (ou use a extensão Live Server do VS Code).

Telas disponíveis:

- `frontend/index.html`: vitrine de produtos
- `frontend/pages/Usuario/loginUsuario/index.html`: login
- `frontend/pages/Usuario/cadastroUsuario/index.html`: cadastro
- `frontend/pages/Usuario/esqueceuSenha/index.html`: recuperação de senha

## Back-end

A pasta `backend/src/` é onde ficará a API em Node.js. O arquivo `.env` (variáveis de ambiente, como as credenciais do banco) e a pasta `node_modules` são ignorados pelo Git.

## Próximos passos

- Implementar o servidor e as rotas da API (login, cadastro, produtos, pedidos)
- Integrar as telas de login e cadastro com a API
- Implementar a tela de recuperação de senha
- Carregar os produtos da vitrine a partir do banco de dados
- Evoluir o carrinho e o fluxo de pedidos

## Autor

Yago Gregio
