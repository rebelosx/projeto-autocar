<%@ page language="java" contentType="text/html;charset=UTF-8" pageEncoding="UTF-8"%>
    <%@ include file="conexao.jsp" %> 
    <% PreparedStatement stmt = conn.prepareStatement("SELECT * FROM veiculos WHERE destaque = 1 LIMIT 4"); ResultSet rs = stmt.executeQuery(); %>

<!DOCTYPE html>
<html lang="pt-BR">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>AUTOCAR | Encontre seu carro ideal</title>
  <link rel="stylesheet" href="css/style.css">
</head>
<body>

  <header>
    <div class="container topo">
      <a href="index.jsp" class="logo">AUTO<span>CAR</span></a>
      <nav>
        <ul>
          <li><a href="index.jsp" class="ativo">Início</a></li>
          <li><a href="carros.jsp">Carros</a></li>
          <li><a href="sobre.jsp">Sobre</a></li>
          <li><a href="contato.jsp">Contatos</a></li>
        </ul>
      </nav>
    </div>
  </header>

  <main>
    <div class="hero">
      <div class="container">
        <h1>ENCONTRE SEU CARRO IDEAL</h1>
        <p>Qualidade e confiança na hora de comprar</p>
        <a href="carros.jsp" class="btn">VER VEÍCULOS</a>
      </div>
    </div>

    <section>
      <div class="container">
        <h2 class="titulo-secao">DESTAQUES</h2>
        <div class="grade">
            <% while (rs.next()) { %>
          <article class="card cor-<%= rs.getString("cor") %>">
            <div class="foto"><img src="<%= rs.getString("imagem") %>" alt="<%= rs.getString("marca") %> <%= rs.getString("modelo") %>" data-fallback="img/suv-cupe.svg" onerror="this.onerror=null;this.src=this.dataset.fallback;this.classList.add('ilustracao')"></div>
            <div class="card-corpo">
              <h3><%= rs.getString("marca") %> <%= rs.getString("modelo") %></h3>
              <p class="detalhes"><%= rs.getInt("ano") %> · <%= rs.getString("descricao") %></p>
              <p class="preco">R$ <%= String.format(new java.util.Locale("pt", "BR"), "%,.2f", rs.getDouble("preco")) %></p>
            </div>
          </article>
          <% } %>

        </div>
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

<% rs.close();
stmt.close();
conn.close(); %>