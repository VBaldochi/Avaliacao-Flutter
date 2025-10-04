import 'package:flutter/material.dart';

/// Widget reutilizável para exibir informações com ícone
/// Demonstra o uso de StatelessWidget para componentes específicos
class InfoWidget extends StatelessWidget {
  final IconData icone;
  final String texto;
  final Color? cor;
  final double? tamanhoFonte;

  const InfoWidget({
    super.key,
    required this.icone,
    required this.texto,
    this.cor,
    this.tamanhoFonte = 12,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icone,
          size: 16,
          color: cor ?? Theme.of(context).colorScheme.primary,
        ),
        const SizedBox(width: 4),
        Flexible(
          child: Text(
            texto,
            style: TextStyle(
              fontSize: tamanhoFonte,
              color: cor ?? Theme.of(context).colorScheme.primary,
            ),
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
          ),
        ),
      ],
    );
  }
}

/// Widget reutilizável para chips de prioridade
/// Demonstra encapsulamento de lógica visual
class PrioridadeChip extends StatelessWidget {
  final double prioridade;

  const PrioridadeChip({
    super.key,
    required this.prioridade,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 8,
        vertical: 2,
      ),
      decoration: BoxDecoration(
        color: _getCorPrioridade(prioridade),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        'Prioridade: ${prioridade.toInt()}',
        style: const TextStyle(
          fontSize: 10,
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
        overflow: TextOverflow.ellipsis,
        maxLines: 1,
      ),
    );
  }

  /// Lógica centralizada para cores de prioridade
  Color _getCorPrioridade(double prioridade) {
    if (prioridade <= 2) return Colors.green;
    if (prioridade <= 3) return Colors.orange;
    return Colors.red;
  }
}
