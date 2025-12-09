import 'card_model.dart';

class Player {
  int health = 50;
  int mana = 0;
  int maxMana = 10;

  List<CardModel> hand = [];

  Player();
}