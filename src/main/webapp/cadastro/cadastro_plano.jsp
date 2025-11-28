<%@page import="model.DAO.PlanoDAO" pageEncoding="UTF-8" contentType="text/html; charset=UTF-8"%>
<%@page import="modelJ.Planos"%>
<%@page import="java.util.Locale"%>

<%
    // Definir locale para garantir que Double.parseDouble use ponto (.) como separador.
    Locale.setDefault(Locale.US);

    // 1. CRIAO DO OBJETO PLANOS E LEITURA DE PARMETROS
    Planos plano = new Planos();
    plano.setNome(request.getParameter("nome-plano"));
    plano.setDescricao(request.getParameter("descricao-plano"));

    String valorStr = request.getParameter("valor-plano");
    
    if (valorStr != null && !valorStr.trim().isEmpty()) {
        try {
            plano.setValor(Double.parseDouble(valorStr));
        } catch (NumberFormatException e) {
            out.println("<h1 style='color: red;'>Erro: O Valor deve ser um nmero vlido.</h1>");
            return;
        }
    } else {
        out.println("<h1 style='color: red;'>Erro: O Valor do plano  obrigatrio.</h1>");
        return;
    }

    // 2. EXECUO DO CADASTRO
    PlanoDAO dao = new PlanoDAO(); 

    if (dao.cadastrar(plano)) {
        out.println("<h1 style='color: #ffcc00;'>? Plano cadastrado com sucesso!</h1>");
        out.println("<p style='color: white;'>Nome: " + plano.getNome() + "</p>");
        out.println("<p style='color: white;'><a href='../menu.html' style='color: #ffcc00;'>Voltar ao Menu</a></p>");
    } else {
        out.println("<h1 style='color: red;'>? Erro ao cadastrar plano!</h1>");
        out.println("<p style='color: white;'>Verifique o log do servidor para mais detalhes.</p>");
        out.println("<p style='color: white;'><a href='cadastro_plano.html' style='color: #ffcc00;'>Tentar novamente</a></p>");
    }
%>