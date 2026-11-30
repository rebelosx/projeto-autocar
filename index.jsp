<%@ page language="java" contentType="text/html;charset=UTF-8" pageEncoding="UTF-8"%>
    <%@ include file="conexao.jsp" %> 
    <h1> AUTOCAR!</h1> 
    <%
        if (conn != null) {
            out.println("Conexão estabelecida com sucesso!"); // Exibindo mensagem de sucesso caso a conexão seja estabelecida //
        } else {
            out.println("Falha na conexão com o banco de dados."); // Exibindo mensagem de falha caso a conexão não seja estabelecida //
        }
    %>
    <%= new java.util.Date() %>