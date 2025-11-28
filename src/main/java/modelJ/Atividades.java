package modelJ;

public class Atividades {
    
    private int id;
    private String nome;
    private String instrutor;
    private String descricao;

    public Atividades() {
    }

    // GETTERS
    public int getId() {
        return id;
    }

    public String getNome() {
        return nome;
    }

    public String getInstrutor() {
        return instrutor;
    }

    public String getDescricao() {
        return descricao;
    }

    // SETTERS
    public void setId(int id) {
        this.id = id;
    }

    public void setNome(String nome) {
        this.nome = nome;
    }

    public void setInstrutor(String instrutor) {
        this.instrutor = instrutor;
    }

    public void setDescricao(String descricao) {
        this.descricao = descricao;
    }
}