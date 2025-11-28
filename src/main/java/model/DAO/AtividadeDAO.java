package model.DAO;

import config.ConectaBanco;
import modelJ.Atividades;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class AtividadeDAO {
    
    // Variável estática para armazenar a última mensagem de erro SQL
    private static String lastSqlError = null;

    // Método para obter a última mensagem de erro SQL
    public static String getLastSqlError() {
        return lastSqlError;
    }
    
    // Método auxiliar para fechar recursos
    private void fecharRecursos(Connection conn, PreparedStatement pstm, ResultSet rs, String operacao) {
        try {
            if (rs != null) rs.close();
            if (pstm != null) pstm.close();
            if (conn != null) conn.close();
        } catch (SQLException e) {
             
        }
    }
    
    // ===================================
    // C - CREATE (CADASTRAR)
    // ===================================
    public boolean cadastrar(Atividades atividade) {
        Connection conn = null;
        PreparedStatement pstm = null;
        String sql = "INSERT INTO atividades (nome, instrutor, descricao) VALUES (?, ?, ?)";
        
        // Limpa o erro anterior
        lastSqlError = null;

        try {
            conn = ConectaBanco.conectar();
            pstm = conn.prepareStatement(sql);
            
            pstm.setString(1, atividade.getNome());
            pstm.setString(2, atividade.getInstrutor());
            pstm.setString(3, atividade.getDescricao());
            
            return pstm.executeUpdate() > 0;
            
        } catch (SQLException e) {
            // Armazena a mensagem de erro SQL
            lastSqlError = e.getMessage();
            
            
            return false;
        } finally {
            fecharRecursos(conn, pstm, null, "cadastro atividade");
        }
    }

    // ===================================
    // R - READ (CONSULTAR TODAS)
    // ===================================
    public List<Atividades> listarTodas() {
        Connection conn = null;
        PreparedStatement pstm = null;
        ResultSet rs = null;
        List<Atividades> lista = new ArrayList<>();
        String sql = "SELECT id, nome, instrutor, descricao FROM atividades ORDER BY nome";
        
        try {
            conn = ConectaBanco.conectar();
            pstm = conn.prepareStatement(sql);
            rs = pstm.executeQuery();
            
            while (rs.next()) {
                Atividades atividade = new Atividades();
                atividade.setId(rs.getInt("id"));
                atividade.setNome(rs.getString("nome"));
                atividade.setInstrutor(rs.getString("instrutor"));
                atividade.setDescricao(rs.getString("descricao"));
                lista.add(atividade);
            }
            return lista;
            
        } catch (SQLException e) {
            
            
            return new ArrayList<>();
        } finally {
            fecharRecursos(conn, pstm, rs, "listar atividades");
        }
    }
    
    // ... Outros métodos CRUD (consultar_id, alterar, excluir) podem ser implementados de forma similar ao PlanoDAO
}
