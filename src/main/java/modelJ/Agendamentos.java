package modelJ;

import java.sql.Timestamp; // Para datas e horas

public class Agendamentos {
    
    private int id;
    private int id_usuario; // Chave estrangeira para a tabela Usuarios
    private int id_atividade; // Chave estrangeira para a tabela Atividades
    private Timestamp data_hora; // Data e hora do agendamento
    private String status; // Ex: "Confirmado", "Cancelado", "Realizado"

    public Agendamentos() {
    }

    // GETTERS
    public int getId() {
        return id;
    }

    public int getId_usuario() {
        return id_usuario;
    }

    public int getId_atividade() {
        return id_atividade;
    }

    public Timestamp getData_hora() {
        return data_hora;
    }

    public String getStatus() {
        return status;
    }

    // SETTERS
    public void setId(int id) {
        this.id = id;
    }

    public void setId_usuario(int id_usuario) {
        this.id_usuario = id_usuario;
    }

    public void setId_atividade(int id_atividade) {
        this.id_atividade = id_atividade;
    }

    public void setData_hora(Timestamp data_hora) {
        this.data_hora = data_hora;
    }

    public void setStatus(String status) {
        this.status = status;
    }
}