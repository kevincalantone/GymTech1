<%@page import="model.DAO.UsuarioDAO" pageEncoding="UTF-8" contentType="text/html; charset=UTF-8"%>
<%@page import="modelJ.Usuarios"%>

<%
    // =======================================================
    // 1. LEITURA E VALIDA??O DO ID (Obrigat?rio)
    // =======================================================
    String id = request.getParameter("id-user");

    // Valida se o ID n?o veio vazio do formul?rio
    if (id == null || id.trim().isEmpty()) {
        out.println("<h1>ID de usu?rio inv?lido!</h1>");
        return;
    }

    Usuarios user = new Usuarios();
    
    // Tenta converter o ID para inteiro
    try {
        user.setId(Integer.parseInt(id));
    } catch (NumberFormatException e) {
        out.println("<h1>Erro: O ID deve ser um n?mero inteiro v?lido.</h1>");
        return;
    }

    // =======================================================
    // 2. LEITURA DOS OUTROS PAR?METROS
    // =======================================================
    user.setNome(request.getParameter("nome-user"));
    user.setEmail(request.getParameter("gmail-user"));
    user.setSenha(request.getParameter("senha-user"));
    
    // CORRE??O DO ERRO: Valida??o do plano_id
    String planoIdStr = request.getParameter("plano-user");

    if (planoIdStr != null && !planoIdStr.trim().isEmpty()) {
        // Se o valor existir, tenta converter para inteiro
        try {
            user.setPlano_id(Integer.parseInt(planoIdStr));
        } catch (NumberFormatException e) {
            out.println("<h1>Erro: O Plano ID deve ser um n?mero inteiro v?lido.</h1>");
            return;
        }
    } else {
        // Se for nulo ou vazio, define um valor padr?o (0), para n?o quebrar a aplica??o.
        user.setPlano_id(0); 
    }

    // =======================================================
    // 3. EXECU??O DA ALTERA??O
    // =======================================================
    UsuarioDAO dao = new UsuarioDAO(); 

    if (dao.alterar(user)) {
        out.println("<h1>Usu?rio alterado com sucesso!</h1>");
    } else {
        // Se falhar, o erro prov?vel ? no SQL (tabela/coluna errada ou ID inexistente).
        out.println("<h1>Erro ao alterar usu?rio!</h1>");
        out.println("<p>Verifique o log do Tomcat para detalhes do erro SQL.</p>");
    }
%>