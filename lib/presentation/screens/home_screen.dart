
import 'package:flutter/material.dart';
import 'package:practica_simpsons_ruedaserranofranciscojavier/AppController.dart';
import 'package:practica_simpsons_ruedaserranofranciscojavier/models/character_model.dart';
import 'package:practica_simpsons_ruedaserranofranciscojavier/presentation/widgets/character_widget.dart';
import 'package:practica_simpsons_ruedaserranofranciscojavier/presentation/widgets/no_data_widget.dart';
import 'package:practica_simpsons_ruedaserranofranciscojavier/presentation/widgets/no_more_character_widget.dart';

class HomeScreen extends StatefulWidget{
  const HomeScreen({super.key});
  
  @override
  State<StatefulWidget> createState() => _HomeScreenState();
  
}

class _HomeScreenState extends State<HomeScreen> {
  Character? character;
  AppController appController = AppController();
  List<int> idsElegidas = [];
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Los Simpsons'),
        elevation: 10,
        centerTitle: true,
      ),
      body: (character == null )
      ? ((idsElegidas.length <= 22) 
        ? const NoDataWidget()
        : NoMoreCharacterWidget(
          idsElegidas: idsElegidas, 
          character: character,
          resetLista:  _resetLista
        ))
      : CharacterWidget(character: character!),
        floatingActionButton: (idsElegidas.length <= 22 )
        ? FloatingActionButton(
          onPressed: () async {
            character = await appController.getNewCharacter(idsElegidas);
            print(idsElegidas.length);
            setState(() {});
          },
          child: const Icon(Icons.refresh_outlined),
        )
        : null,
    );
  }

  void _resetLista() async {
    setState(() {
      idsElegidas = [];
    });
    
    Character? newCharacter = await appController.getNewCharacter(idsElegidas);
    setState(() {
      character = newCharacter;
    });
  }

  
}

