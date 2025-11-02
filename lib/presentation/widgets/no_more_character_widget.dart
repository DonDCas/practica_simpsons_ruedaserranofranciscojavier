import 'package:flutter/material.dart';
import 'package:practica_simpsons_ruedaserranofranciscojavier/AppController.dart';
import 'package:practica_simpsons_ruedaserranofranciscojavier/models/character_model.dart';

class NoMoreCharacterWidget extends StatelessWidget { 
  
  final List<int> idsElegidas; 
  final Character? character;
  final VoidCallback resetLista; 
  const NoMoreCharacterWidget({
    required this.idsElegidas,
    required this.character,
    required this.resetLista, 
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Center( 
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text( 
            'No te voy a buscar más personajes. Pulsa el botón para empezar de nuevo',
            style: TextStyle(
              fontSize: 25
            )
          ),
          FloatingActionButton.extended(
            onPressed: resetLista,
            icon: Icon(Icons.refresh),
            label: Text('Reiniciar la app', style: TextStyle(fontWeight: FontWeight.bold)),
          ) 
        ],
      ),
    );
  }
}