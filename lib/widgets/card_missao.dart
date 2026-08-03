import 'package:flutter/material.dart';

class CardMissao extends StatelessWidget {
  final IconData icone;
  final String titulo;
  final String descricao;

  const CardMissao({
    super.key,
    required this.icone,
    required this.titulo,
    required this.descricao,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Icon(
              icone,
              size: 45,
              color: Colors.indigo,
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    titulo,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18),
                  ),
                  const SizedBox(height: 5),
                  Text(descricao),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}