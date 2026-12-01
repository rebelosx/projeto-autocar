<%@ page language="java" contentType="text/html;charset=UTF-8" pageEncoding="UTF-8"%>
    <%@ include file="conexao.jsp" %> 
    <% 
    String id = request.getParameter("id");
    PreparedStatement stmt = conn.prepareStatement("SELECT * FROM veiculos WHERE id_veiculo = ?");
    stmt.setInt(1, Integer.parseInt(id));
    ResultSet rs = stmt.executeQuery();
    String marca = "";
    String modelo = "";
    int ano = 0;
    String motor = "";
    int potencia = 0;
    String cor = "";
    double preco = 0.0;
    String descricao = "";
    String imagem = "";
    if (rs.next()) {
        marca = rs.getString("marca");
        modelo = rs.getString("modelo");
        ano = rs.getInt("ano");
        motor = rs.getString("motor"); 
        potencia = rs.getInt("potencia");
        cor = rs.getString("cor");
        preco = rs.getDouble("preco");
        descricao = rs.getString("descricao");
        imagem = rs.getString("imagem");
    } else {
        // Caso o veículo não seja encontrado, redirecionar para a página de carros
        rs.close(); stmt.close(); conn.close();
        response.sendRedirect("carros.jsp");
        return;

    }

%>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Detalhes do Veículo | AUTOCAR</title>
  <link rel="stylesheet" href="css/style.css">
  <style>
  .detalhes-veiculo {
    display: grid;
    grid-template-columns: 1.2fr 1fr;
    gap: 32px;
    align-items: center;
    background: #fff;
    padding: 28px;
    border-radius: 12px;
    box-shadow: 0 4px 16px rgba(0, 0, 0, 0.06);
  }
  .detalhes-veiculo .foto img {
    width: 100%;
    border-radius: 8px;
    object-fit: cover;
  }
  .detalhes-veiculo .info h2 {
    font-size: 1.8rem;
    margin-bottom: 12px;
  }
  .detalhes-veiculo .itens-info {
    display: flex;
    flex-wrap: wrap;
    gap: 8px;
    margin-bottom: 18px;
  }
  .detalhes-veiculo .preco {
    font-size: 1.7rem;
    margin: 14px 0;
  }
  .detalhes-veiculo .descricao {
    color: #555;
    line-height: 1.6;
    margin-bottom: 22px;
  }
  .detalhes-veiculo .acoes {
    display: flex;
    gap: 12px;
    flex-wrap: wrap;
  }
  @media (max-width: 768px) {
    .detalhes-veiculo { grid-template-columns: 1fr; }
  }
</style>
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
        <h1>DETALHES DO VEÍCULO</h1>
        <p>Informações detalhadas sobre o veículo selecionado</p>
      </div>
    </div>

    <section>
      <div class="container detalhes-veiculo">
        <div class="foto"><img src="<%= imagem %>" alt="<%= marca %> <%= modelo %>" data-fallback="img/suv-cupe.svg" onerror="this.onerror=null;this.src=this.dataset.fallback;this.classList.add('ilustracao')"></div>
        <div class="info">
          <h2><%= marca %> <%= modelo %></h2>
          <ul class="itens-info">
            <li>Ano: <%= ano %></li>
            <li>Motor: <%= motor %></li>
            <li>Potência: <%= potencia %> cv</li>
            <li>Cor: <%= cor %></li>
          </ul>
          <p class="preco">R$ <%= String.format(new java.util.Locale("pt", "BR"), "%,.2f", preco) %></p>
          <p class="descricao"><%= descricao %></p>
            <div class="acoes">
                <a href="contato.jsp" class="btn">Entrar em Contato</a>
                <a href="carros.jsp" class="btn btn-contorno">Voltar</a>
            </div>
        </div>
      </div>
    </section>
  </main>

  <footer>
    <div class="container">
      <p><strong>AUTOCAR</strong> · Qualidade e confiança na hora de comprar</p>
      <p>&copy; 2026 AUTOCAR. Todos os direitos reservados.</p>
    </div>
  </footer>
  <% rs.close(); stmt.close(); conn.close(); %>
  </body>
</html>
