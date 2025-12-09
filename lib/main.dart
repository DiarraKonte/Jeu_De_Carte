import 'package:flutter/material.dart';
import 'core/models/game_state.dart';
import 'core/services/game_engine.dart';
import 'core/models/card_model.dart'; // Optional if used directly, but good to have if needed by engine


void main() {
  runApp(const Mygame());
}

class Mygame extends StatefulWidget {
  const Mygame({super.key});

  @override
  State<Mygame> createState() => _MygameState();
}

class _MygameState extends State<Mygame> {
  final gameState = GameState();
  late final GameEngine engine;


    
  @override
  void initState() {
    super.initState();
    engine = GameEngine(gameState);
    engine.startGame();
  }

  @override
  Widget build(BuildContext context) {
    final player = gameState.player;
    final opponent = gameState.opponent;

    
    return MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.black,
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              Text("PV Ennemi : ${opponent.health}", style: const TextStyle(color: Colors.white)),
              const SizedBox(height: 20),

              Text("PV Joueur : ${player.health}", style: const TextStyle(color: Colors.white)),
              Text("Mana : ${player.mana}", style: const TextStyle(color: Colors.blueAccent)),
              const SizedBox(height: 20),

              // ---- LISTE DES CARTES EN MAIN ----
              Text("Main du joueur :", style: const TextStyle(color: Colors.white)),
              const SizedBox(height: 10),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: player.hand.map((card) {
                  return ElevatedButton(
                    onPressed: () {
                      setState(() {
                        engine.playCard(card);
                      });
                    },
                    child: Text("${card.name} (${card.manaCost})"),
                  );
                }).toList(),
              ),

              const SizedBox(height: 30),

              ElevatedButton(
                onPressed: () {
                  setState(() {
                    engine.endTurn();
                  });
                },
                child: const Text("Fin de tour"),
              )
            ],
          ),
        ),
      ),
    );
  }
}