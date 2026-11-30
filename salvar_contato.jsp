<%@ page language="java" contentType="text/html;charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="conexao.jsp" %>
<%
    request.setCharacterEncoding("UTF-8"); // Definindo a codificação de caracteres para UTF-8 para cedilha e acentos quebrados //
    String email = request.getParameter("email");
    String telefone = request.getParameter("telefone");
    String assunto = request.getParameter("assunto");
    String mensagem = request.getParameter("mensagem");

    try {
        String sql = "INSERT INTO contatos (email, telefone, assunto, mensagem) VALUES (?, ?, ?, ?)";
        PreparedStatement stmt = conn.prepareStatement(sql);
        stmt.setString(1, email);
        stmt.setString(2, telefone);
        stmt.setString(3, assunto);
        stmt.setString(4, mensagem);
        stmt.executeUpdate();
        stmt.close();
        conn.close();
        response.sendRedirect("contatos.jsp?sucesso=1");
        }
        catch (Exception e) {
            out.println("Erro ao salvar contato: " + e.getMessage());
        }
%>