<%@page import="model.DAO.PlanoDAO" pageEncoding="UTF-8" contentType="text/html; charset=UTF-8"%>
<%@page import="modelJ.Planos"%>

<%
    // 1. OBTM O ID
    String idStr = request.getParameter("id-plano");
    int id;
    
    try {
        id = Integer.parseInt(idStr);
    } catch (NumberFormatException e) {
        out.println("<h1 style='color: red;'>Erro: ID de plano invlido para excluso.</h1>");
        return;
    }

    // 2. EXECUO DA EXCLUSO
    PlanoDAO dao = new PlanoDAO(); 

    // O mtodo excluir() recebe apenas o ID.
    if (dao.excluir(id)) {
        out.println("<h1 style='color: #ffcc00;'>?? Plano ID " + id + " excludo com sucesso!</h1>");
        out.println("<p style='color: white;'><a href='consultar_plano.html' style='color: #ffcc00;'>Gerenciar outro Plano</a></p>");
        out.println("<p style='color: white;'><a href='../menu.html' style='color: #ffcc00;'>Voltar ao Menu</a></p>");
    } else {
        out.println("<h1 style='color: red;'>? Erro ao excluir o plano!</h1>");
        out.println("<p style='color: white;'>Pode ser que o plano no exista mais, ou que haja usurios vinculados a ele (Foreign Key Constraint).</p>");
        out.println("<p style='color: white;'><a href='consultar_plano.html' style='color: #ffcc00;'>Voltar</a></p>");
    }
%>