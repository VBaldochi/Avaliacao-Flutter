import 'package:flutter/material.dart';

class Editor extends StatelessWidget {
  final TextEditingController? controller;
  final String rotulo;
  final String? dica;
  final IconData? icone;
  final TextInputType? tipoTeclado;
  final int? maxLinhas;
  final bool obrigatorio;

  const Editor({
    super.key,
    this.controller,
    required this.rotulo,
    this.dica,
    this.icone,
    this.tipoTeclado,
    this.maxLinhas = 1,
    this.obrigatorio = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: TextField(
        controller: controller,
        keyboardType: tipoTeclado,
        maxLines: maxLinhas,
        decoration: InputDecoration(
          labelText: obrigatorio ? '$rotulo *' : rotulo,
          hintText: dica,
          prefixIcon: icone != null ? Icon(icone) : null,
          border: const OutlineInputBorder(),
          filled: true,
          fillColor: Theme.of(context).colorScheme.surface,
          labelStyle: TextStyle(
            color: Theme.of(context).colorScheme.primary,
            fontWeight: FontWeight.w500,
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: Theme.of(context).colorScheme.primary,
              width: 2.0,
            ),
          ),
        ),
      ),
    );
  }
}