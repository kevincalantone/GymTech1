<%@page import="model.DAO.PlanoDAO" pageEncoding="UTF-8" contentType="text/html; charset=UTF-8"%>
<%@page import="modelJ.Planos"%>
<%@page import="java.util.List"%>


<%
    // 1. Obter a lista de planos
    PlanoDAO planoDAO = new PlanoDAO();
    List<Planos> planos = planoDAO.listarTodos();
%>

<!DOCTYPE html>
<html>
    <head>
        <title>Tela de Cadastro</title>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        
        <style>
            /* Reset básico */
            * {
                margin: 0;
                padding: 0;
                box-sizing: border-box;
                font-family: "Segoe UI", Arial, sans-serif;
            }

            body {
                background: linear-gradient(135deg, #1f1f1f, #333333);
                color: #ffffff;
                min-height: 100vh;
                display: flex;
                flex-direction: column;
                align-items: center;
                justify-content: center;
                padding: 30px;
            }

            h2 { /* Alterado para h2 */
                font-size: 2.0rem;
                margin-bottom: 30px;
                text-align: center;
                letter-spacing: 1px;
                text-transform: uppercase;
                color: #f4f4f4;
                border-bottom: 3px solid #ffcc00; /* Linha de destaque amarela */
                padding-bottom: 10px;
            }
            
            /* Estilo para o Contêiner do Formulário */
            .form-container {
                background-color: #333; /* Fundo mais claro para contraste */
                padding: 40px;
                border-radius: 10px;
                box-shadow: 0 8px 15px rgba(0,0,0,0.5);
                width: 100%;
                max-width: 400px;
            }

            label {
                display: block;
                margin-top: 15px;
                margin-bottom: 5px;
                font-weight: bold;
                color: #ffcc00; /* Labels em amarelo */
            }

            input[type="text"], input[type="email"], input[type="password"], select {
                width: 100%;
                padding: 10px;
                margin-bottom: 10px;
                border: 1px solid #555;
                border-radius: 5px;
                background-color: #444;
                color: #fff;
                font-size: 1rem;
            }
            
            input:focus, select:focus {
                border-color: #ffcc00; /* Foco amarelo */
                outline: none;
            }

            .buttons {
                display: flex;
                justify-content: space-between;
                margin-top: 20px;
            }
            
            .submit-btn, .reset-btn {
                text-decoration: none;
                color: #111;
                background: #ffcc00;
                padding: 10px 20px;
                border: none;
                border-radius: 5px;
                font-weight: bold;
                font-size: 1rem;
                cursor: pointer;
                box-shadow: 0 3px 6px rgba(0,0,0,0.3);
                transition: 0.3s;
                width: 48%;
            }

            .submit-btn:hover, .reset-btn:hover {
                background: #ffdf4d;
                transform: translateY(-2px);
                box-shadow: 0 5px 10px rgba(0,0,0,0.4);
            }

        </style>
    </head>
    <body>
        <div class="form-container">
            <h2>Cadastrar Novo Usuário</h2>
            <form method="post" action="cadastro.jsp">
                
	                <label for="id">Id:</label>
	                <input type="text" id="id" name="id-user" required >
	                
	                <label for="nome">Nome:</label>
                <input type="text" id="nome" name="nome-user" required>
                
                <label for="gmail">Email:</label>
                <input type="email" id="gmail" name="gmail-user" required>
        
                <label for="senha">Digite sua senha:</label>
                <input type="password" id="senha" name="senha-user" required >
                
                <label for="plano">Selecione o Plano:</label>
                <select id="plano" name="plano-user">
                    <option value="0">-- Nenhum Plano --</option>
                    <% for (Planos plano : planos) { %>
                        <option value="<%= plano.getId() %>"><%= plano.getNome() %> (R$ <%= plano.getValor() %>)</option>
                    <% } %>
                </select>
                
                <div class="buttons">
                    <button type="submit" class="submit-btn">Salvar</button>
                    <button type="reset" class="reset-btn">Limpar</button>
                </div>
            </form>
        </div>
    </body>
</html>
