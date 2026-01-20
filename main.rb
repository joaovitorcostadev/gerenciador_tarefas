require_relative 'tarefa'
require 'json'

class GerenciadorTarefas
  def initialize
    @tarefas = []
    @arquivo = 'tarefas.json'
    carregar_tarefas
  end

  def menu
    loop do
      puts "\n=== GERENCIADOR DE TAREFAS ==="
      puts "1. Adicionar tarefa"
      puts "2. Listar tarefas"
      puts "3. Marcar tarefa como concluída"
      puts "4. Remover tarefa"
      puts "5. Salvar e sair"
      puts "6. Sair sem salvar"
      print "\nEscolha uma opção: "

      opcao = gets.chomp.to_i

      case opcao
      when 1
        adicionar_tarefa
      when 2
        listar_tarefas
      when 3
        marcar_concluida
      when 4
        remover_tarefa
      when 5
        salvar_tarefas
        puts "Tarefas salvas. Até logo!"
        break
      when 6
        puts "Até logo!"
        break
      else
        puts "Opção inválida!"
      end
    end
  end

  def adicionar_tarefa
    print "Digite a descrição da tarefa: "
    descricao = gets.chomp

    if descricao.strip.empty?
      puts "Descrição não pode ser vazia!"
      return
    end

    tarefa = Tarefa.new(descricao)
    @tarefas << tarefa
    puts "Tarefa adicionada com sucesso! (ID: #{tarefa.id})"
  end

  def listar_tarefas
    if @tarefas.empty?
      puts "Nenhuma tarefa cadastrada."
      return
    end

    puts "\n=== LISTA DE TAREFAS ==="
    @tarefas.each do |tarefa|
      puts tarefa
    end
  end

  def marcar_concluida
    listar_tarefas
    return if @tarefas.empty?

    print "Digite o ID da tarefa para marcar como concluída: "
    id = gets.chomp.to_i

    tarefa = @tarefas.find { |t| t.id == id }
    if tarefa
      tarefa.concluir
      puts "Tarefa marcada como concluída!"
    else
      puts "Tarefa não encontrada!"
    end
  end

  def remover_tarefa
    listar_tarefas
    return if @tarefas.empty?

    print "Digite o ID da tarefa para remover: "
    id = gets.chomp.to_i

    if @tarefas.any? { |t| t.id == id }
      @tarefas.reject! { |t| t.id == id }
      puts "Tarefa removida!"
    else
      puts "Tarefa não encontrada!"
    end
  end

  def salvar_tarefas
    dados = @tarefas.map(&:to_hash)
    File.write(@arquivo, JSON.pretty_generate(dados))
  end

  def carregar_tarefas
    return unless File.exist?(@arquivo)

    dados = JSON.parse(File.read(@arquivo))
    dados.each do |tarefa_hash|
      tarefa = Tarefa.new(tarefa_hash['descricao'])
      tarefa.id = tarefa_hash['id']
      tarefa.concluida = tarefa_hash['concluida']
      tarefa.data_criacao = Time.parse(tarefa_hash['data_criacao'])
      @tarefas << tarefa
    end
  end
end

# Iniciar o programa
if __FILE__ == $0
  app = GerenciadorTarefas.new
  app.menu
end