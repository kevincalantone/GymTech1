package model.DAO;

import config.ConectaBanco;
import modelJ.Agendamentos;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class AgendamentoDAO {
    
    // Método auxiliar para fechar recursos
    private void fecharRecursos(Connection conn, PreparedStatement pstm, ResultSet rs, String operacao) {
        try {
            if (rs != null) rs.close();
            if (pstm != null) pstm.close();
            if (conn != null) conn.close();
        } catch (SQLException e) {
             System.err.println("Erro ao fechar recursos (" + operacao + "): " + e.getMessage());
        }
    }
    
    // ===================================
    // C - CREATE (AGENDAR)
    // ===================================
    public boolean agendar(Agendamentos agendamento) {
        Connection conn = null;
        PreparedStatement pstm = null;
        String sql = "INSERT INTO agendamentos (id_usuario, id_atividade, data_hora, status) VALUES (?, ?, ?, ?)";
        
        try {
            conn = ConectaBanco.conectar();
            pstm = conn.prepareStatement(sql);
            
            pstm.setInt(1, agendamento.getId_usuario());
            pstm.setInt(2, agendamento.getId_atividade());
            pstm.setTimestamp(3, agendamento.getData_hora()); // Usando Timestamp
            pstm.setString(4, agendamento.getStatus());
            
            return pstm.executeUpdate() > 0;
            
        } catch (SQLException e) {
            System.err.println("Erro ao agendar (SQL): " + e.getMessage());
            e.printStackTrace();
            return false;
        } finally {
            fecharRecursos(conn, pstm, null, "agendar");
        }
    }

    // ===================================
    // R - READ (CONSULTAR AGENDAMENTOS FUTUROS POR USUÁRIO)
    // ===================================
    public List<Agendamentos> consultarPorUsuario(int idUsuario) {
        Connection conn = null;
        PreparedStatement pstm = null;
        ResultSet rs = null;
        List<Agendamentos> lista = new ArrayList<>();
        // Filtra por usuário e por data/hora futuras
        String sql = "SELECT id, id_usuario, id_atividade, data_hora, status FROM agendamentos WHERE id_usuario = ? AND data_hora >= NOW() ORDER BY data_hora";
        
        try {
            conn = ConectaBanco.conectar();
            pstm = conn.prepareStatement(sql);
            pstm.setInt(1, idUsuario);
            rs = pstm.executeQuery();
            
            while (rs.next()) {
                Agendamentos agendamento = new Agendamentos();
                agendamento.setId(rs.getInt("id"));
                agendamento.setId_usuario(rs.getInt("id_usuario"));
                agendamento.setId_atividade(rs.getInt("id_atividade"));
                agendamento.setData_hora(rs.getTimestamp("data_hora"));
                agendamento.setStatus(rs.getString("status"));
                lista.add(agendamento);
            }
            return lista;
            
        } catch (SQLException e) {
            System.err.println("Erro ao consultar agendamentos (SQL): " + e.getMessage());
            e.printStackTrace();
            return new ArrayList<>();
        } finally {
            fecharRecursos(conn, pstm, rs, "consultar agendamentos");
        }
    }
    
    // ... Outros métodos CRUD (alterar status, cancelar/excluir) podem ser adicionados
}