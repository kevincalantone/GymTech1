<%@page import="model.DAO.UsuarioDAO" pageEncoding="UTF-8" contentType="text/html; charset=UTF-8"%>
<%@page import="modelJ.Usuarios"%>

<%
    // =======================================================
    // 1. CRIA??O DO OBJETO USU?RIO E LEITURA DE PAR?METROS
    // =======================================================
    Usuarios user = new Usuarios();
    
    // Leitura dos campos obrigat?rios
    user.setId(Integer.parseInt(request.getParameter("id-user")));
    user.setNome(request.getParameter("nome-user"));
    user.setEmail(request.getParameter("gmail-user"));
    user.setSenha(request.getParameter("senha-user"));

    // =======================================================
    // 2. CORRE??O DO ERRO: Valida??o do plano_id (Linha cr?tica)
    // =======================================================
    String planoIdStr = request.getParameter("plano-user");

    if (planoIdStr != null && !planoIdStr.trim().isEmpty()) {
        // Se o valor existir, tenta converter para inteiro
        try {
            user.setPlano_id(Integer.parseInt(planoIdStr));
        } catch (NumberFormatException e) {
            out.println("<h1>Erro de Cadastro: O Plano ID deve ser um n?mero inteiro v?lido.</h1>");
            return;
        }
    } else {
    // Se for nulo ou vazio, define um valor padr?o (0), que ser? tratado como NULL no DAO.
    user.setPlano_id(0); 
    }

    // =======================================================
    // 3. EXECU??O DO CADASTRO
    // =======================================================
    UsuarioDAO dao = new UsuarioDAO(); 

    if (dao.cadastrar(user)) {
        out.println("<h1>Usu?rio cadastrado com sucesso!</h1>");
    } else {
        out.println("<h1>Erro ao cadastrar usu?rio!</h1>");
        out.println("<p>Verifique o log do Tomcat para detalhes do erro SQL.</p>");
    }
%>