import 'package:daily_tarot_app/controller/app_controller.dart';
import 'package:daily_tarot_app/modal/tarot_card.dart';
import 'package:daily_tarot_app/screen/tarot_result_screen.dart';
import 'package:flutter/material.dart';

class FruitScreen extends StatefulWidget {
  const FruitScreen({super.key});

  @override
  State<FruitScreen> createState() => _FruitScreenState();
}

class _FruitScreenState extends State<FruitScreen> with TickerProviderStateMixin{
  List<TarotCard> cards = AppController.fruitCards;
  List<TarotCard> shuffledCards = [];
  
  late final AnimationController _gatherController;
  late final AnimationController _dealController;
  
  bool _isShuffling = false;
  bool _gatherd = false;
  
  final int crossAxisCount = 3;
  final int totalCards = 9;
  final double cardWidth = 80;
  final double cardHeight = 123;
  final double spacing = 15;
  
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _gatherController = AnimationController(vsync: this, duration: Duration(seconds: 1));
    _dealController = AnimationController(vsync: this, duration: Duration(milliseconds: 2500));
    cards.shuffle();
    shuffledCards = cards.take(totalCards).toList();
  }
  
  @override
  void dispose() {
    // TODO: implement dispose
    _gatherController.dispose();
    _dealController.dispose();
    super.dispose();
  }
  
  void selectedCard(TarotCard card) {
    if(_isShuffling) return;
    Navigator.push(context, PageRouteBuilder(pageBuilder: (context, animation, secondaryAnimation) {
      return TarotResultScreen(card: card);
    }, transitionsBuilder: (context, animation, secondaryAnimation, child) {
      return FadeTransition(opacity: animation, child: child,);
    },));
  }

  Future<void> shuffleCard() async {
    if(_isShuffling) return;
    setState(() {
      _isShuffling = true;
      _gatherd = false;
    });
    _gatherController.reset();
    await _gatherController.forward();
    cards.shuffle();
    shuffledCards = cards.take(totalCards).toList();
    setState(() {
      _gatherController
    });
  }
  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}
