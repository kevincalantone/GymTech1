package model.DAO;

import config.ConectaBanco;
import modelJ.Usuarios;
import java.sql.*;

public class UsuarioDAO { // Padronizado para singular: UsuarioDAO
    
    // METODO PARA CADASTRAR
    public boolean cadastrar(Usuarios user) {
        Connection conn = null;
        PreparedStatement pstm = null;
        // CORREÇÃO 1: Remove o ID da instrução SQL (Ele é AUTO_INCREMENT).
        // Adiciona a coluna plano_id que faltava.
        String sql = "INSERT INTO usuarios (nome, email, senha, plano_id) VALUES (?, ?, ?, ?)";
        
        try {
            conn = ConectaBanco.conectar();
            pstm = conn.prepareStatement(sql);
            
            // pstm.setInt(1, user.getId()); // ID removido
            pstm.setString(1, user.getNome());
            pstm.setString(2, user.getEmail());
            pstm.setString(3, user.getSenha());
            
            // CORREÇÃO 2: Trata o plano_id. Se for 0 (valor padrão do JSP), define como NULL.
            if (user.getPlano_id() == 0) {
                pstm.setNull(4, java.sql.Types.INTEGER);
            } else {
                pstm.setInt(4, user.getPlano_id());
            }
            
            return pstm.executeUpdate() > 0;
            
        } catch (SQLException e) {
            System.err.println("Erro ao cadastrar usuário (SQL): " + e.getMessage());
            e.printStackTrace();
            return false;
        } finally {
            try {
                if (pstm != null) pstm.close();
                if (conn != null) conn.close();
            } catch (SQLException e) {
                 System.err.println("Erro ao fechar recursos (cadastro): " + e.getMessage());
            }
        }
    }

    // METODO PARA ALTERAR
    public boolean alterar(Usuarios u) {
	        Connection conn = null;
	        PreparedStatement pstm = null;
	        String sql = "UPDATE usuarios SET nome = ?, email = ?, senha = ?, plano_id = ? WHERE id = ?";
	
	        try {
	            conn = ConectaBanco.conectar();
	            pstm = conn.prepareStatement(sql);
	
	            pstm.setString(1, u.getNome());
	            pstm.setString(2, u.getEmail());
	            pstm.setString(3, u.getSenha());
		            if (u.getPlano_id() == 0) {
		                pstm.setNull(4, java.sql.Types.INTEGER);
		            } else {
		                pstm.setInt(4, u.getPlano_id());
		            }
	            pstm.setInt(5, u.getId());
	
	            return pstm.executeUpdate() > 0;
	
	        } catch (SQLException e) {
	            System.err.println("Erro ao alterar usuário (SQL): " + e.getMessage());
	            e.printStackTrace();
	            return false;
	        } finally {
	            try {
	                if (pstm != null) pstm.close();
	                if (conn != null) conn.close();
	            } catch (SQLException e) {
	                 System.err.println("Erro ao fechar recursos (alterar): " + e.getMessage());
	            }
	        }
	    }

    // METODO PARA CONSULTAR POR ID
    public Usuarios consultar_id(Usuarios user) {
        Connection conn = null;
        PreparedStatement pstm = null;
        ResultSet rs = null;
        // Confirma que a tabela é 'usuarios' e as colunas são as esperadas
        String sql = "SELECT id, nome, email, senha, plano_id FROM usuarios WHERE id = ?";
        
        try {
            conn = ConectaBanco.conectar();
            pstm = conn.prepareStatement(sql);
            pstm.setInt(1, user.getId());
            
            rs = pstm.executeQuery();
            
            if (rs.next()) {
                Usuarios resultado = new Usuarios();
                resultado.setId(rs.getInt("id"));
                resultado.setNome(rs.getString("nome"));
                resultado.setEmail(rs.getString("email"));
                resultado.setSenha(rs.getString("senha"));
                resultado.setPlano_id(rs.getInt("plano_id")); 
                return resultado;
            }
            return null; 
            
        } catch (SQLException e) {
            System.err.println("Erro ao consultar usuário (SQL): " + e.getMessage());
            e.printStackTrace();
            return null;
        } finally {
            try {
                if (rs != null) rs.close();
                if (pstm != null) pstm.close();
                if (conn != null) conn.close();
            } catch (SQLException e) {
                 System.err.println("Erro ao fechar recursos (consulta): " + e.getMessage());
            }
        }
    }

    // METODO PARA EXCLUIR
    public boolean excluir(Usuarios user) {
        Connection conn = null;
        PreparedStatement pstm = null;
        String sql = "DELETE FROM usuarios WHERE id = ?";
        
        try {
            conn = ConectaBanco.conectar();
            pstm = conn.prepareStatement(sql);
            pstm.setInt(1, user.getId());
            
            return pstm.executeUpdate() > 0;
            
        } catch (SQLException e) {
            System.err.println("Erro ao excluir usuário (SQL): " + e.getMessage());
            e.printStackTrace();
            return false;
        } finally {
            try {
                if (pstm != null) pstm.close();
                if (conn != null) conn.close();
            } catch (SQLException e) {
                 System.err.println("Erro ao fechar recursos (excluir): " + e.getMessage());
            }
        }
    }
}