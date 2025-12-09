import '../models/game_state.dart';
import '../models/player.dart';
import '../models/card_model.dart';

class GameEngine {
  final GameState state;

  GameEngine(this.state);

  void startGame() {
    state.player.health = 50;
    state.opponent.health = 50;

    // Pour tester on ajoute 3 cartes en main du joueur
    state.player.hand = [
      CardModel(
        id: "fireball",
        name: "Boule de feu",
        type: "attack",
        manaCost: 2,
        value: 5,
        description: "Inflige 5 degats",
      ),
    ];
  }

  void playCard(CardModel card, {bool enemyTarget = true}) {
    if (state.player.mana < card.manaCost) return;

    state.player.mana -= card.manaCost;

    if (card.type == "attack") {
      state.opponent.health -= card.value;
    }
  }

  void endTurn() {
    state.turn++;

    // On ajoute 1 mana au joueur a chaque tour et le clamp permet de ne pas depasser 10 mana
    state.player.mana = (state.player.mana + 1).clamp(0, 10);
  }
}