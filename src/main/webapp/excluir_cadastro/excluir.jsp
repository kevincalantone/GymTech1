<%@page import="model.DAO.UsuarioDAO" pageEncoding="UTF-8" contentType="text/html; charset=UTF-8"%> 
<%@page import="modelJ.Usuarios"%>
<%@page import="model.DAO.PlanoDAO"%>
<%@page import="modelJ.Planos"%>


<!DOCTYPE html>
<html>
<head>

    <title>Resultado da Exclusão</title>
</head>
<body>
<%
    // 1. LEITURA E VALIDAÇÃO DO ID
    String id = request.getParameter("id-user");

    if (id == null || id.trim().isEmpty()) {
        out.println("<h1>ID de usuário inválido para exclusão!</h1>");
        return;
    }

    Usuarios user = new Usuarios();
    int userId = 0;
    
    // Tenta converter o ID para inteiro (Evita Erro 500)
    try {
        userId = Integer.parseInt(id);
        user.setId(userId);
    } catch (NumberFormatException e) {
        out.println("<h1>Erro: O ID deve ser um número inteiro válido.</h1>");
        return;
    }

    // 2. CONSULTA DO USUÁRIO ANTES DA EXCLUSÃO
    UsuarioDAO dao = new UsuarioDAO(); 
    Usuarios userParaExcluir = dao.consultar_id(user);
    
    String nomePlano = "Nenhum";
    if (userParaExcluir != null && userParaExcluir.getPlano_id() != 0) {
        PlanoDAO planoDAO = new PlanoDAO();
        Planos plano = planoDAO.consultar_id(userParaExcluir.getPlano_id());
        if (plano != null) {
            nomePlano = plano.getNome();
        }
    }
    
    if (userParaExcluir == null) {
        out.println("<h1>Usuário ID " + userId + " não encontrado!</h1>");
        return;
    }
    
    // 3. EXECUÇÃO DA EXCLUSÃO
    if (dao.excluir(user)) {
        out.println("<h1>Usuário " + userParaExcluir.getNome() + " (Plano: " + nomePlano + ") excluído com sucesso!</h1>");

    } else {
        out.println("<h1>Erro ao excluir usuário!</h1>");
        out.println("<p>O ID " + userId + " pode não existir, ou houve um erro de conexão/SQL.</p>");
    }
%>
    <br>
    <a href="excluir.html">Excluir Outro Usuário</a> | <a href="../index.html">Voltar ao Menu Principal</a>
</body>
</html>