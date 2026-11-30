<% page language="java" contentType="text/html;charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="conexao.jsp" %>
<%
    preparedStatement stmt = null;
    ResultSet rs = null;
    try {
        String sql = "SELECT * FROM veiculos";
        rs = stmt.executeQuery();
<% while (rs.next()) { %>