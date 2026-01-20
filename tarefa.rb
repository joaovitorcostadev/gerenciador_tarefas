class Tarefa
  attr_accessor :id, :descricao, :concluida, :data_criacao

  def initialize(descricao)
    @id = Time.now.to_i + rand(1000)
    @descricao = descricao
    @concluida = false
    @data_criacao = Time.now
  end

  def concluir
    @concluida = true
  end

  def to_s
    status = @concluida ? "✓" : "✗"
    "#{@id} - #{@descricao} [#{status}] (Criada em: #{@data_criacao.strftime('%d/%m/%Y %H:%M')})"
  end

  def to_hash
    {
      id: @id,
      descricao: @descricao,
      concluida: @concluida,
      data_criacao: @data_criacao
    }
  end
end