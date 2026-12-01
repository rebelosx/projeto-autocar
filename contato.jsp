<%@ page language="java" contentType="text/html;charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="pt-BR">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Contatos | AUTOCAR</title>
  <link rel="stylesheet" href="css/style.css">
</head>
<body>

  <header>
    <div class="container topo">
      <a href="index.jsp" class="logo">AUTO<span>CAR</span></a>
      <nav>
        <ul>
          <li><a href="index.jsp">Início</a></li>
          <li><a href="carros.jsp">Carros</a></li>
          <li><a href="sobre.jsp">Sobre</a></li>
          <li><a href="contato.jsp" class="ativo">Contatos</a></li>
        </ul>
      </nav>
    </div>
  </header>

  <main>
    <div class="cabecalho-pagina">
      <div class="container">
        <h1>FALE COM A AUTOCAR</h1>
        <p>Envie sua mensagem e retornamos o mais rápido possível</p>
      </div>
    </div>

    <section>
      <div class="container contato-grade">

        <!-- Troque o e-mail abaixo pelo e-mail real da loja.
             Para envio de verdade, o ideal é usar um serviço de formulário (ex.: Formspree). -->

        
<%
if ("1".equals(request.getParameter("sucesso"))) {
%>
    <p style="color: green; font-weight: bold;"> Mensagem enviada com sucesso! </p>
<%
}
%>

        <form action="salvar_contato.jsp" method="post">
          <div class="campo">
            <label for="email">E-mail</label>
            <input type="email" id="email" name="email" placeholder="seuemail@exemplo.com" required>
          </div>

          <div class="campo">
            <label for="telefone">Telefone</label>
            <input type="tel" id="telefone" name="telefone" placeholder="(11) 90000-0000">
          </div>

          <div class="campo">
            <label for="assunto">Assunto</label>
            <input type="text" id="assunto" name="assunto" placeholder="Ex.: Quero saber mais sobre um carro" required>
          </div>

          <div class="campo">
            <label for="mensagem">Mensagem</label>
            <textarea id="mensagem" name="mensagem" placeholder="Escreva sua mensagem aqui..." required></textarea>
          </div>

          <button type="submit" class="btn">Enviar mensagem</button>
        </form>

        <aside class="info-contato">
          <h3>Informações</h3>
          <p><strong>Endereço:</strong><br>Rua Exemplo, 123 – Cidade/UF</p>
          <p><strong>Telefone:</strong><br>(11) 0000-0000</p>
          <p><strong>E-mail:</strong><br>contato@autocar.com.br</p>
          <p><strong>Horário:</strong><br>Seg a Sex, 9h às 18h<br>Sáb, 9h às 13h</p>
        </aside>

      </div>
    </section>
  </main>

  <footer>
    <div class="container">
      <p><strong>AUTOCAR</strong> · Qualidade e confiança na hora de comprar</p>
      <p>&copy; 2026 AUTOCAR. Todos os direitos reservados.</p>
    </div>
  </footer>

</body>
</html>