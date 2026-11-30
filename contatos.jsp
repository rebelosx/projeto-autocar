<%@ page language="java" contentType="text/html;charset=UTF-8" pageEncoding="UTF-8"%>
<%
if ("1".equals(request.getParameter("sucesso"))) {
%>
    <p> Mensagem enviada com sucesso! </p>
<%
}
%>
    <form action="salvar_contato.jsp" method="POST">
        <input type="email" name="email" required>
        <input type="text" name="telefone" required>
        <input type="text" name="assunto" required>
        <textarea name="mensagem" required></textarea>
        <button type="submit" >Enviar</button>
    </form>
