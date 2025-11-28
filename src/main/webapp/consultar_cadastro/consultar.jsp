<%@page import="model.DAO.UsuarioDAO" pageEncoding="UTF-8" contentType="text/html; charset=UTF-8"%>
<%@page import="model.DAO.PlanoDAO"%>
<%@page import="modelJ.Usuarios"%>
<%@page import="modelJ.Planos"%>
<%@page import="java.util.List"%>

<%
    request.setCharacterEncoding("UTF-8");
    
    String idUser = request.getParameter("id-user");
    
    if (idUser == null || idUser.trim().isEmpty()) {
%>
<html>
<head>
    <meta charset="UTF-8">
    <title>Consultar Usuário</title>
    <link rel="stylesheet" href="../style.css">
</head>
<body>
    <div class="container">
        <h2>Consultar Usuário</h2>
        <form method="get" action="consultar.jsp">
            <label>ID do Usuário:</label>
            <input type="number" name="id-user" required>
            <button type="submit">Consultar</button>
        </form>
    </div>
</body>
</html>
<%
        return;
    }
    
    Usuarios user = new Usuarios();
    
    try {
        user.setId(Integer.parseInt(idUser));
    } catch (NumberFormatException e) {
%>
<html>
<head>
    <meta charset="UTF-8">
    <title>Erro</title>
    <link rel="stylesheet" href="../style.css">
</head>
<body>
    <div class="container">
        <h2 class="message-error">Erro: O ID deve ser um número inteiro válido.</h2>
        <a href="consultar.jsp" class="btn-voltar">Voltar</a>
    </div>
</body>
</html>
<%
        return;
    }
    
    UsuarioDAO usuarioDAO = new UsuarioDAO();
    Usuarios usuarioEncontrado = usuarioDAO.consultar_id(user);
    
    if (usuarioEncontrado == null) {
%>
<html>
<head>
    <meta charset="UTF-8">
    <title>Usuário não encontrado</title>
    <link rel="stylesheet" href="../style.css">
</head>
<body>
    <div class="container">
        <h2 class="message-error">Usuário não encontrado!</h2>
        <p>Não existe usuário com o ID informado.</p>
        <a href="consultar.jsp" class="btn-voltar">Voltar</a>
    </div>
</body>
</html>
<%
        return;
    }
    
    PlanoDAO planoDAO = new PlanoDAO();
    List<Planos> listaPlanos = planoDAO.listarTodos();
%>

<html>
<head>
    <meta charset="UTF-8">
    <title>Alterar Usuário</title>
    <link rel="stylesheet" href="../style.css">
</head>
<body>
    <div class="container">
        <h2>Alterar Usuário</h2>
        <form action="alterar_salvar.jsp" method="post">
            <input type="hidden" name="id-user" value="<%= usuarioEncontrado.getId() %>">
            
            <label>Nome:</label>
            <input type="text" name="nome" value="<%= usuarioEncontrado.getNome() %>" required>
            
            <label>Email:</label>
            <input type="email" name="email" value="<%= usuarioEncontrado.getEmail() %>" required>
            
            <label>Senha:</label>
            <input type="password" name="senha" value="<%= usuarioEncontrado.getSenha() %>" required>
            
            <label>Plano:</label>
            <select name="plano_id">
                <option value="">-- Nenhum --</option>
                <%
                    int planoAtual = usuarioEncontrado.getPlano_id();
                    for (Planos plano : listaPlanos) {
                        int planoId = plano.getId();
                        boolean selecionado = (planoId == planoAtual);
                %>
                <option value="<%= planoId %>" <%= (selecionado ? "selected" : "") %>>
                    <%= plano.getNome() %> - R$ <%= String.format("%.2f", plano.getValor()) %>
                </option>
                <%
                    }
                %>
            </select>
            
            <button type="submit">Salvar Alterações</button>
        </form>
        
        <a href="consultar.jsp" class="btn-voltar">Nova Consulta</a>
    </div>
</body>
</html>
