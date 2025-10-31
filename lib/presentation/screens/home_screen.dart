
import 'package:flutter/material.dart';
import 'package:practica_simpsons_ruedaserranofranciscojavier/models/character_model.dart';
import 'package:practica_simpsons_ruedaserranofranciscojavier/presentation/widgets/character_widget.dart';
import 'package:practica_simpsons_ruedaserranofranciscojavier/presentation/widgets/no_data_widget.dart';
import 'package:practica_simpsons_ruedaserranofranciscojavier/services/character_service.dart';

class HomeScreen extends StatefulWidget{
  const HomeScreen({super.key});
  
  @override
  State<StatefulWidget> createState() => _HomeScreenState();
  
}

class _HomeScreenState extends State<HomeScreen> {
  Character? character;
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Los Simpsons'),
        elevation: 10,
        centerTitle: true,
      ),
      body: character == null
      ? NoDataWidget()
      : CharacterWidget(character: character!),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          CharacterService characterService = CharacterService();
          character = await characterService.getPersonaje(1);

          setState(() {});
        },
        child: Icon(Icons.refresh_outlined),
      ),
    );
  }

  
}