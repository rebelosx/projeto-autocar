<%@ page language="java" contentType="text/html;charset=UTF-8" pageEncoding="UTF-8"%>
    <%@ include file="conexao.jsp" %> 
    <% PreparedStatement stmt = conn.prepareStatement("SELECT * FROM veiculos"); ResultSet rs = stmt.executeQuery(); %>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Carros | AUTOCAR</title>
  <link rel="stylesheet" href="css/style.css">
</head>
<body>

  <header>
    <div class="container topo">
      <a href="index.jsp" class="logo">AUTO<span>CAR</span></a>
      <nav>
        <ul>
          <li><a href="index.jsp">Início</a></li>
          <li><a href="carros.jsp" class="ativo">Carros</a></li>
          <li><a href="sobre.jsp">Sobre</a></li>
          <li><a href="contato.jsp">Contatos</a></li>
        </ul>
      </nav>
    </div>
  </header>

  <main>
    <div class="cabecalho-pagina">
      <div class="container">
        <h1>NOSSOS CARROS</h1>
        <p>Veículos selecionados, revisados e prontos para você</p>
      </div>
    </div>

    <section>
      <div class="container lista-carros">
        <% while (rs.next()) { %>
        <article class="item-carro cor-<%= rs.getString("cor") %>">
          <div class="foto"><img src="<%= rs.getString("imagem") %>" alt="<%= rs.getString("marca") %> <%= rs.getString("modelo") %>" data-fallback="img/suv-cupe.svg" onerror="this.onerror=null;this.src=this.dataset.fallback;this.classList.add('ilustracao')"></div>
          <div class="info">
            <h3><%= rs.getString("marca") %> <%= rs.getString("modelo") %></h3>
            <ul class="itens-info">
              <li>Ano: <%= rs.getInt("ano") %></li><li><%= rs.getString("motor") %></li><li><%= rs.getInt("potencia") %> cv</li><li>Automático</li>
            </ul>
            <p class="preco">R$ <%= String.format(new java.util.Locale("pt", "BR"), "%,.2f", rs.getDouble("preco")) %></p>
          </div>
          <div class="acao"><a href="detalhes.jsp?id=<%= rs.getInt("id_veiculo") %>" class="btn btn-contorno">Ver detalhes</a></div>
        </article>

        <% } %>
        <p class="aviso">Valores de referência, sujeitos a alteração. Imagens meramente ilustrativas.</p>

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
<% rs.close(); stmt.close(); conn.close(); %>