<%@page import="model.DAO.UsuarioDAO" pageEncoding="UTF-8" contentType="text/html; charset=UTF-8"%>
<%@page import="modelJ.Usuarios"%>

<%
    request.setCharacterEncoding("UTF-8");
    
    // =======================================================
    // 1. LEITURA E VALIDAÇÃO DOS PARÂMETROS
    // =======================================================
    String idStr = request.getParameter("id-user");
    String nome = request.getParameter("nome");
    String email = request.getParameter("email");
    String planoIdStr = request.getParameter("plano_id");
    
    if (idStr == null || idStr.trim().isEmpty()) { 
        out.println("<h1>ID inválido!</h1>"); 
        return;
    }
    
    // =======================================================
    // 2. PREPARAÇÃO DO OBJETO USUÁRIO
    // =======================================================
    Usuarios user = new Usuarios();
    
    try {
        user.setId(Integer.parseInt(idStr));
    } catch (NumberFormatException e) {
        out.println("<h1>Erro: O ID deve ser um número inteiro válido.</h1>");
        return;
    }
    
    user.setNome(nome);
    user.setEmail(email);
    
    // O DAO de alteração (UsuarioDAO.alterar) espera a senha. 
    // Como o formulário de alteração não a envia, precisamos consultar o usuário
    // para pegar a senha atual e evitar que ela seja sobrescrita com null/vazio.
    UsuarioDAO consultaDAO = new UsuarioDAO();
    Usuarios usuarioAtual = consultaDAO.consultar_id(user);
    
    if (usuarioAtual == null) {
        out.println("<h1>Erro: Usuário não encontrado para alteração!</h1>");
        return;
    }
    
    // Usa a senha atual
    user.setSenha(usuarioAtual.getSenha()); 
    
    // Trata o plano_id
    if (planoIdStr != null && !planoIdStr.trim().isEmpty()) {
        try {
            user.setPlano_id(Integer.parseInt(planoIdStr));
        } catch (NumberFormatException e) {
            out.println("<h1>Erro: O Plano ID deve ser um número inteiro válido.</h1>");
            return;
        }
    } else {
        user.setPlano_id(0); // 0 será tratado como NULL no DAO
    }
    
    // =======================================================
    // 3. EXECUÇÃO DA ALTERAÇÃO USANDO DAO
    // =======================================================
    UsuarioDAO alteracaoDAO = new UsuarioDAO();
    
    if (alteracaoDAO.alterar(user)) {
%>
<html>
<head>
    <meta charset="UTF-8">
    <title>Alteração Salva</title>
    <link rel="stylesheet" href="../style.css">
</head>
<body>
    <div class="container">
        <h2 class="message-success">Alterações salvas com sucesso!</h2>
        <a href="consultar.jsp" class="btn-voltar">Voltar para Consulta</a>
    </div>
</body>
</html>
<%
    } else {
%>
<html>
<head>
    <meta charset="UTF-8">
    <title>Erro na Alteração</title>
    <link rel="stylesheet" href="../style.css">
</head>
<body>
    <div class="container">
        <h2 class="message-error">Erro ao salvar alterações!</h2>
        <p>Verifique os logs do servidor para mais detalhes.</p>
        <a href="consultar.jsp" class="btn-voltar">Voltar para Consulta</a>
    </div>
</body>
</html>
<%
    }
%>
