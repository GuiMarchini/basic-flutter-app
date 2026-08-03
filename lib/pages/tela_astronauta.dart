import 'package:flutter/material.dart';

class TelaAstronauta extends StatelessWidget {
  final String nome;
  final String planeta;
  final int energia;
  final String tipoMissao;

  const TelaAstronauta({
    super.key,
    required this.nome,
    required this.planeta,
    required this.energia,
    required this.tipoMissao,
  });

  String get situacao {
    if (energia >= 70) {
      return "Missão pronta para iniciar";
    } else if (energia >= 40) {
      return "Missão precisa de preparação";
    } else {
      return "Energia insuficiente para a missão";
    }
  }

  IconData get iconeMissao {
    switch (tipoMissao) {
      case "Resgate":
        return Icons.health_and_safety;
      case "Pesquisa Científica":
        return Icons.science;
      default:
        return Icons.public;
    }
  }

  Color get corMissao {
    switch (tipoMissao) {
      case "Resgate":
        return Colors.red;
      case "Pesquisa Científica":
        return Colors.green;
      default:
        return Colors.blue;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Astronauta"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: Column(
            children: [
              const CircleAvatar(
                radius: 60,
                child: Icon(Icons.person, size: 60),
              ),

              const SizedBox(height: 20),

              Text(
                nome,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 15),

              Text("Planeta: $planeta"),
              Text("Energia: $energia"),

              const SizedBox(height: 15),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    iconeMissao,
                    color: corMissao,
                  ),
                  const SizedBox(width: 10),
                  Text(tipoMissao),
                ],
              ),

              const SizedBox(height: 20),

              Text(
                situacao,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: corMissao,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),

              const SizedBox(height: 30),

              ElevatedButton.icon(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: const Icon(Icons.arrow_back),
                label: const Text("Voltar"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}