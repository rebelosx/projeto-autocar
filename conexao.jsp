<%@ page import="java.sql.*" %>
<%
    String url = "jdbc:mysql://localhost:3306/autocar?useTimezone=true&serverTimezone=UTC&useSSL=false"; // Definindo a URL de conexão com o banco de dados, tipo string //

    String usuario = "root"; // Definindo usuário, tipo string //
    String senha = ""; // Aqui a senha do banco de dados, tipo string //

    Connection conn = null; // Criando objeto de conexão, tipo Connection //

    try {
        Class.forName("com.mysql.cj.jdbc.Driver"); // Carregando o driver JDBC do MySQL //
        conn = DriverManager.getConnection(url, usuario, senha);// Estabelecendo a conexão com o banco de dados //

    } catch (Exception e) {
        out.println("Erro ao conectar: " + e.getMessage());// Exibindo mensagem de erro caso a conexão falhe //
    }
%>
