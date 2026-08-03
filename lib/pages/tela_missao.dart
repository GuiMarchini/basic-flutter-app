import 'package:flutter/material.dart';
import '../widgets/card_missao.dart';
import 'tela_astronauta.dart';

class TelaMissao extends StatefulWidget {
  const TelaMissao({super.key});

  @override
  State<TelaMissao> createState() => _TelaMissaoState();
}

class _TelaMissaoState extends State<TelaMissao> {
  final nomeController = TextEditingController();
  final planetaController = TextEditingController();

  int energia = 50;

  String tipoMissao = "Exploração";

  @override
  void dispose() {
    nomeController.dispose();
    planetaController.dispose();
    super.dispose();
  }

  void aumentarEnergia() {
    setState(() {
      if (energia < 100) {
        energia += 10;
      }
    });
  }

  void diminuirEnergia() {
    setState(() {
      if (energia > 0) {
        energia -= 10;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Central de Missões"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Icon(
              Icons.rocket_launch,
              size: 100,
            ),

            const SizedBox(height: 20),

            TextField(
              controller: nomeController,
              decoration: const InputDecoration(
                labelText: "Nome do Astronauta",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: planetaController,
              decoration: const InputDecoration(
                labelText: "Planeta de Destino",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            DropdownButtonFormField<String>(
              value: tipoMissao,
              decoration: const InputDecoration(
                labelText: "Tipo de Missão",
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(
                    value: "Exploração",
                    child: Text("Exploração")),
                DropdownMenuItem(
                    value: "Resgate",
                    child: Text("Resgate")),
                DropdownMenuItem(
                    value: "Pesquisa Científica",
                    child: Text("Pesquisa Científica")),
              ],
              onChanged: (valor) {
                setState(() {
                  tipoMissao = valor!;
                });
              },
            ),

            const SizedBox(height: 20),

            Text(
              "Energia: $energia",
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: aumentarEnergia,
                  child: const Text("+10"),
                ),
                const SizedBox(width: 20),
                ElevatedButton(
                  onPressed: diminuirEnergia,
                  child: const Text("-10"),
                ),
              ],
            ),

            const SizedBox(height: 30),

            const CardMissao(
              icone: Icons.build,
              titulo: "Preparação da nave",
              descricao: "Verifique todos os equipamentos.",
            ),

            const SizedBox(height: 12),

            const CardMissao(
              icone: Icons.rocket_launch,
              titulo: "Viagem espacial",
              descricao: "Inicie a jornada até o planeta.",
            ),

            const SizedBox(height: 12),

            const CardMissao(
              icone: Icons.public,
              titulo: "Exploração",
              descricao: "Realize pesquisas no planeta.",
            ),

            const SizedBox(height: 25),

            ElevatedButton(
              onPressed: () {
                if (nomeController.text.isEmpty ||
                    planetaController.text.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                          "Preencha todos os campos."),
                    ),
                  );
                  return;
                }

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => TelaAstronauta(
                      nome: nomeController.text,
                      planeta: planetaController.text,
                      energia: energia,
                      tipoMissao: tipoMissao,
                    ),
                  ),
                );
              },
              child: const Text("Visualizar Missão"),
            ),
          ],
        ),
      ),
    );
  }
}