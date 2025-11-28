package model.DAO;

import config.ConectaBanco;
import modelJ.Planos;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class PlanoDAO { 
    
    // ===================================
    // C - CREATE (CADASTRAR)
    // ===================================
    public boolean cadastrar(Planos plano) {
        Connection conn = null;
        PreparedStatement pstm = null;
        String sql = "INSERT INTO planos (nome, valor, descricao) VALUES (?, ?, ?)";
        
        try {
            conn = ConectaBanco.conectar();
            pstm = conn.prepareStatement(sql);
            
            pstm.setString(1, plano.getNome());
            pstm.setDouble(2, plano.getValor());
            pstm.setString(3, plano.getDescricao());
            
            return pstm.executeUpdate() > 0;
            
        } catch (SQLException e) {
            System.err.println("Erro ao cadastrar plano (SQL): " + e.getMessage());
            e.printStackTrace();
            return false;
        } finally {
            fecharRecursos(conn, pstm, null, "cadastro plano");
        }
    }

    // ===================================
    // R - READ (CONSULTAR POR ID)
    // ===================================
    public Planos consultar_id(int id) {
        Connection conn = null;
        PreparedStatement pstm = null;
        ResultSet rs = null;
        String sql = "SELECT id, nome, valor, descricao FROM planos WHERE id = ?";
        
        try {
            conn = ConectaBanco.conectar();
            pstm = conn.prepareStatement(sql);
            pstm.setInt(1, id);
            
            rs = pstm.executeQuery();
            
            if (rs.next()) {
                Planos resultado = new Planos();
                resultado.setId(rs.getInt("id"));
                resultado.setNome(rs.getString("nome"));
                resultado.setValor(rs.getDouble("valor"));
                resultado.setDescricao(rs.getString("descricao"));
                return resultado;
            }
            return null; // Não encontrou o plano
            
        } catch (SQLException e) {
            System.err.println("Erro ao consultar plano (SQL): " + e.getMessage());
            e.printStackTrace();
            return null;
        } finally {
            fecharRecursos(conn, pstm, rs, "consulta plano");
        }
    }
    
    // ===================================
    // U - UPDATE (ALTERAR)
    // ===================================
    public boolean alterar(Planos plano) {
        Connection conn = null;
        PreparedStatement pstm = null;
        String sql = "UPDATE planos SET nome = ?, valor = ?, descricao = ? WHERE id = ?";
        
        try {
            conn = ConectaBanco.conectar();
            pstm = conn.prepareStatement(sql);
            
            pstm.setString(1, plano.getNome());
            pstm.setDouble(2, plano.getValor());
            pstm.setString(3, plano.getDescricao());
            pstm.setInt(4, plano.getId()); 
            
            return pstm.executeUpdate() > 0;
            
        } catch (SQLException e) {
            System.err.println("Erro ao alterar plano (SQL): " + e.getMessage());
            e.printStackTrace();
            return false;
        } finally {
            fecharRecursos(conn, pstm, null, "alterar plano");
        }
    }

	    // ===================================
	    // R - READ (LISTAR TODOS)
	    // ===================================
	    public List<Planos> listarTodos() {
	        Connection conn = null;
	        PreparedStatement pstm = null;
	        ResultSet rs = null;
	        List<Planos> lista = new ArrayList<>();
	        String sql = "SELECT id, nome, valor, descricao FROM planos ORDER BY nome";
	        
	        try {
	            conn = ConectaBanco.conectar();
	            pstm = conn.prepareStatement(sql);
	            rs = pstm.executeQuery();
	            
	            while (rs.next()) {
	                Planos plano = new Planos();
	                plano.setId(rs.getInt("id"));
	                plano.setNome(rs.getString("nome"));
	                plano.setValor(rs.getDouble("valor"));
	                plano.setDescricao(rs.getString("descricao"));
	                lista.add(plano);
	            }
	            return lista;
	            
	        } catch (SQLException e) {
	            System.err.println("Erro ao listar planos (SQL): " + e.getMessage());
	            e.printStackTrace();
	            return new ArrayList<>();
	        } finally {
	            fecharRecursos(conn, pstm, rs, "listar planos");
	        }
	    }
	
	    // ===================================
	    // D - DELETE (EXCLUIR)
	    // ===================================
    public boolean excluir(int id) {
        Connection conn = null;
        PreparedStatement pstm = null;
        String sql = "DELETE FROM planos WHERE id = ?";
        
        try {
            conn = ConectaBanco.conectar();
            pstm = conn.prepareStatement(sql);
            pstm.setInt(1, id);
            
            return pstm.executeUpdate() > 0;
            
        } catch (SQLException e) {
            System.err.println("Erro ao excluir plano (SQL): " + e.getMessage());
            e.printStackTrace();
            return false;
        } finally {
            fecharRecursos(conn, pstm, null, "excluir plano");
        }
    }
    
    // Método auxiliar para fechar recursos (para evitar repetição de código)
    private void fecharRecursos(Connection conn, PreparedStatement pstm, ResultSet rs, String operacao) {
        try {
            if (rs != null) rs.close();
            if (pstm != null) pstm.close();
            if (conn != null) conn.close();
        } catch (SQLException e) {
             System.err.println("Erro ao fechar recursos (" + operacao + "): " + e.getMessage());
        }
    }
}