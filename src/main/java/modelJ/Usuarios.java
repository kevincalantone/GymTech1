package modelJ;

public class Usuarios {
    
    private int id;
    private String nome;
    private String email;
    private String senha;
    private int plano_id; 


    public Usuarios() {
    }

    // GETTERS
    public int getId() {
        return id;
    }

    public String getNome() {
        return nome;
    }

    public String getEmail() {
        return email;
    }

    public String getSenha() {
        return senha;
    }

    public int getPlano_id() {
        return plano_id;
    }

    // SETTERS
    public void setId(int id) {
        this.id = id;
    }

    public void setNome(String nome) {
        this.nome = nome;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public void setSenha(String senha) {
        this.senha = senha;
    }

    public void setPlano_id(int plano_id) { 
        this.plano_id = plano_id;
    }
}