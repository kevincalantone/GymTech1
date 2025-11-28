<%@page pageEncoding="UTF-8"  contentType="text/html; charset=UTF-8"%>\n<%@page import="model.DAO.AtividadeDAO" contentType="text/html; charset=UTF-8"%>
<%@page import="modelJ.Atividades"%>

<%
    request.setCharacterEncoding("UTF-8");
    
    // 1. Obter os parâmetros do formulário
    String nome = request.getParameter("nome");
    String instrutor = request.getParameter("instrutor");
    String descricao = request.getParameter("descricao");
    
    // 2. Validação básica
    if (nome == null || nome.trim().isEmpty() || instrutor == null || instrutor.trim().isEmpty() || descricao == null || descricao.trim().isEmpty()) {
%>
<html>
<head>
    <meta charset="UTF-8">
    <title>Erro de Cadastro</title>
    <link rel="stylesheet" href="../style.css">
</head>
<body>
    <div class="container">
        <h2 class="message-error">Erro: Todos os campos são obrigatórios!</h2>
        <a href="cadastro.html" class="btn-voltar">Voltar ao Formulário</a>
    </div>
</body>
</html>
<%
        return;
    }
    
    // 3. Criar o objeto Atividades
    Atividades novaAtividade = new Atividades();
    novaAtividade.setNome(nome);
    novaAtividade.setInstrutor(instrutor);
    novaAtividade.setDescricao(descricao);
    
    // 4. Salvar no banco de dados usando o DAO
    AtividadeDAO dao = new AtividadeDAO();
    boolean sucesso = dao.cadastrar(novaAtividade);
    
    // 5. Exibir o resultado
%>
<html>
<head>
    <meta charset="UTF-8">
    <title>Resultado do Cadastro</title>
    <link rel="stylesheet" href="../style.css">
</head>
<body>
    <div class="container">
        <% if (sucesso) { %>
            <h2 class="message-success">Atividade "<%= nome %>" cadastrada com sucesso!</h2>
        <% } else { 
            String erroSql = AtividadeDAO.getLastSqlError();
        %>
            <h2 class="message-error">Erro ao cadastrar a atividade!</h2>
            <p>Verifique o erro de banco de dados abaixo para depuração:</p>
            <pre style="color: #dc3545; background-color: #f8d7da; border: 1px solid #f5c6cb; padding: 15px; border-radius: 5px; overflow-x: auto; text-align: left; font-size: 0.9rem;"><%= erroSql != null ? erroSql : "Erro desconhecido. Verifique o log do servidor." %></pre>
        <% } %>
        <a href="cadastro.html" class="menu-link-button">Cadastrar Outra Atividade</a>
        <a href="../index.html" class="menu-link-button">Voltar ao Menu Principal</a>
    </div>
</body>
</html>
