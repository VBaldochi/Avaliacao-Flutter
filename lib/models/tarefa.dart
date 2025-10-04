/// Classe modelo principal do aplicativo
/// Representa uma tarefa no gerenciador
///
/// Demonstra:
/// - Encapsulamento de dados
/// - Imutabilidade com final
/// - Construtor com parâmetros nomeados
/// - Método copyWith para atualizações
class Tarefa {
  /// Título da tarefa (obrigatório, mín. 3 caracteres)
  final String titulo;

  /// Descrição detalhada (obrigatório, mín. 10 caracteres)
  final String descricao;

  /// Data de vencimento (não pode ser no passado)
  final DateTime dataVencimento;

  /// Status de conclusão (padrão: false)
  final bool finalizada;

  /// Nível de prioridade de 1.0 a 5.0 (padrão: 1.0)
  final double prioridade;

  Tarefa({
    required this.titulo,
    required this.descricao,
    required this.dataVencimento,
    this.finalizada = false,
    this.prioridade = 1.0,
  });

  // Construtor para criar uma cópia da tarefa com alterações
  Tarefa copyWith({
    String? titulo,
    String? descricao,
    DateTime? dataVencimento,
    bool? finalizada,
    double? prioridade,
  }) {
    return Tarefa(
      titulo: titulo ?? this.titulo,
      descricao: descricao ?? this.descricao,
      dataVencimento: dataVencimento ?? this.dataVencimento,
      finalizada: finalizada ?? this.finalizada,
      prioridade: prioridade ?? this.prioridade,
    );
  }

  @override
  String toString() {
    return 'Tarefa{titulo: $titulo, descricao: $descricao, dataVencimento: $dataVencimento, finalizada: $finalizada, prioridade: $prioridade}';
  }
}
