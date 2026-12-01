# AUTOCAR — Plataforma Web de Concessionária de Veículos

Aplicação web desenvolvida como projeto acadêmico (Sprints 2 e 3) para gerenciamento e exibição de estoque de veículos de alto padrão e captação de leads de clientes interessados.

---

## Funcionalidades

* **Página Inicial (`index.jsp`):** Exibe o banner principal e uma vitrine dinâmica com até 4 veículos marcados como destaque no banco de dados.
* **Catálogo Completo (`carros.jsp`):** Lista todos os veículos disponíveis no estoque com especificações técnicas (ano, motorização, potência), preço formatado no padrão brasileiro e acesso direto aos detalhes.
* **Detalhes do Veículo (`detalhes.jsp`):** Apresenta a ficha técnica completa, descrição comercial, imagem em alta resolução e redirecionamento para contato.
* **Institucional (`sobre.jsp`):** Apresenta a história, missão e os diferenciais da concessionária.
* **Fale Conosco (`contato.jsp` e `salvar_contato.jsp`):** Formulário funcional com persistência em banco de dados via `PreparedStatement`, proteção contra SQL Injection e feedback visual de envio.

---

## Tecnologias Utilizadas

* **Backend:** Java Web (JSP — JavaServer Pages) e JDBC
* **Frontend:** HTML5 e CSS3 puro (layout responsivo)
* **Banco de Dados:** MySQL (`utf8mb4`)
* **Servidor e Ambiente:** Apache Tomcat 10+ / XAMPP (phpMyAdmin) e MySQL Connector/J

---

## Estrutura do Projeto

```text
projeto-autocar/
├── css/
│   └── style.css                          # Estilização global da aplicação
├── docs/                                  # Documentação e artefatos das Sprints
├── img/                                   # Imagens dos veículos e ilustrações de fallback (SVG)
├── sql/
│   └── autocar_db.sql                     # Script de criação do banco, tabelas e carga inicial
├── WEB-INF/
│   └── lib/
│       └── mysql-connector-j-26.10.0.jar  # Driver JDBC para conexão com o MySQL
├── conexao.jsp                            # Configuração centralizada de conexão com o banco
├── index.jsp                              # Página inicial (Destaques)
├── carros.jsp                             # Catálogo completo de veículos
├── detalhes.jsp                           # Ficha técnica individual do veículo
├── sobre.jsp                              # Página institucional
├── contato.jsp                            # Formulário de atendimento
└── salvar_contato.jsp                     # Processamento e gravação de mensagens no MySQL
```

---

## Como Executar o Projeto Localmente

1. **Clonar o repositório:**

```bash
git clone [https://github.com/rebelosx/projeto-autocar.git](https://github.com/rebelosx/projeto-autocar.git)
```

2. **Configurar o Banco de Dados:**
   * Inicie os serviços **Apache** e **MySQL** no painel do XAMPP.
   * Acesse o **phpMyAdmin** (`http://localhost/phpmyadmin`).
   * Importe ou execute o script localizado em `sql/autocar_db.sql` para criar o banco `autocar`, as tabelas (`veiculos` e `contatos`) e popular os veículos iniciais.

3. **Configurar a Conexão (se necessário):**
   * Verifique o arquivo `conexao.jsp` e ajuste usuário e senha do MySQL caso seu ambiente utilize credenciais diferentes do padrão (`root` sem senha).

4. **Executar no Servidor:**
   * Copie a pasta do projeto para o diretório `webapps` do Apache Tomcat (ou execute diretamente via VS Code / IDE integrada ao Tomcat).
   * Acesse no navegador: `http://localhost:8080/projeto-autocar/index.jsp`

---

## Equipe de Desenvolvimento

* **Arthur Augusto Rebelo Machado** — Desenvolvimento Backend (JSP, integração JDBC e regras de negócio)
* **Diogo** — Design de Interface (Wireframes, HTML5 e CSS3)
* **Ruan** — Modelagem de Dados (DER, estruturação SQL e carga inicial)