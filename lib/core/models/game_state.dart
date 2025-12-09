import 'card_model.dart';
import 'player.dart';

class GameState {
  Player player = Player();
  Player opponent = Player();

  List<CardModel> deck = [];

  int turn = 1;

  GameState();
}
