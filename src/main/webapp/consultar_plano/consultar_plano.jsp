<%@page import="model.DAO.PlanoDAO" pageEncoding="UTF-8" contentType="text/html; charset=UTF-8"%>
<%@page import="modelJ.Planos"%>
<%@page import="java.text.DecimalFormat"%>
<%@page import="java.util.Locale"%>

<%
    // 1. OBTM O ID
    String idStr = request.getParameter("id-plano");
    int id;

    try {
        id = Integer.parseInt(idStr);
    } catch (NumberFormatException e) {
        out.println("<h1 style='color: red;'>Erro: O ID deve ser um nmero inteiro.</h1>");
        return;
    }

    // 2. EXECUTA A CONSULTA
    PlanoDAO dao = new PlanoDAO();
    Planos plano = dao.consultar_id(id);
%>

<!DOCTYPE html>
<html>
    <head>
        <title>Resultado da Consulta</title>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <style>
             /* ... (Seu CSS completo de cadastro.html deve estar aqui) ... */
             * { margin: 0; padding: 0; box-sizing: border-box; font-family: "Segoe UI", Arial, sans-serif; }
             body { background: linear-gradient(135deg, #1f1f1f, #333333); color: #ffffff; min-height: 100vh; display: flex; flex-direction: column; align-items: center; justify-content: center; padding: 30px; }
             h2 { font-size: 2.0rem; margin-bottom: 30px; text-align: center; letter-spacing: 1px; text-transform: uppercase; color: #f4f4f4; border-bottom: 3px solid #ffcc00; padding-bottom: 10px; }
             .form-container { background-color: #333; padding: 40px; border-radius: 10px; box-shadow: 0 8px 15px rgba(0,0,0,0.5); width: 100%; max-width: 400px; }
             label { display: block; margin-top: 15px; margin-bottom: 5px; font-weight: bold; color: #ffcc00; }
             input[type="text"], input[type="number"], textarea { width: 100%; padding: 10px; margin-bottom: 10px; border: 1px solid #555; border-radius: 5px; background-color: #444; color: #fff; font-size: 1rem; }
             input:focus, textarea:focus { border-color: #ffcc00; outline: none; }
             .buttons { display: flex; justify-content: space-between; margin-top: 20px; }
             .submit-btn, .reset-btn { text-decoration: none; color: #111; background: #ffcc00; padding: 10px 20px; border: none; border-radius: 5px; font-weight: bold; font-size: 1rem; cursor: pointer; box-shadow: 0 3px 6px rgba(0,0,0,0.3); transition: 0.3s; width: 48%; }
             .submit-btn:hover, .reset-btn:hover { background: #ffdf4d; transform: translateY(-2px); box-shadow: 0 5px 10px rgba(0,0,0,0.4); }
             .delete-btn { background-color: #cc0000; width: 30%; }
             .delete-btn:hover { background-color: #ff3333; }
        </style>
    </head>
    <body>
        <div class="form-container">
            <% 
            if (plano != null) {
                // Formata o valor para exibio (R$ X.XX)
                DecimalFormat df = new DecimalFormat("#,##0.00");
                
            %>
                <h2>Plano Encontrado!</h2>
                
                <form method="post" action="alterar_plano.jsp">
                    
                    <label for="id">ID:</label>
                    <input type="text" id="id" name="id-plano" value="<%= plano.getId() %>" readonly style="background-color: #555;">
                    
                    <label for="nome">Nome do Plano:</label>
                    <input type="text" id="nome" name="nome-plano" value="<%= plano.getNome() %>" required>
                    
                    <label for="valor">Valor Mensal (R$):</label>
                    <input type="number" id="valor" name="valor-plano" step="0.01" value="<%= String.format(Locale.US, "%.2f", plano.getValor()) %>" required>

                    <label for="descricao">Descrio:</label>
                    <textarea id="descricao" name="descricao-plano" rows="4" required><%= plano.getDescricao() %></textarea>
                    
                    <div class="buttons">
                        <button type="submit" class="submit-btn" style="width: 65%;">Salvar Alteraes</button>
                        <a href="excluir_plano.jsp?id-plano=<%= plano.getId() %>" class="delete-btn" style="width: 30%; text-align: center; line-height: 1.05rem;">Excluir</a>
                    </div>
                </form>
            <%
            } else {
            %>
                <h2 style='color: red;'>? Plano no encontrado!</h2>
                <p style='color: white;'>O ID <%= id %> no corresponde a nenhum plano.</p>
            <%
            }
            %>
             <div class="buttons" style="margin-top: 30px; justify-content: center;">
                <a href="consultar_plano.html" class="reset-btn" style="width: 100%; text-align: center;">Fazer Nova Consulta</a>
            </div>
        </div>
    </body>
</html>