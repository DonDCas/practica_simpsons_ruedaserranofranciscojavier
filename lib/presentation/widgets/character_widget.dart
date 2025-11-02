import 'package:flutter/material.dart';
import 'package:practica_simpsons_ruedaserranofranciscojavier/models/character_model.dart';

class CharacterWidget extends StatelessWidget {
  const CharacterWidget({super.key, required this.character});

  final Character character;

  @override 
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            height: 250,
            width: 250,
            child: Image(
              image: NetworkImage(character.getImage(),),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            character.name,
            style: const TextStyle(
              fontSize: 30, 
              fontWeight: FontWeight.bold
            ),
          ),
          const SizedBox(
            height: 10,
          ),
          Text(
            character.occupation, 
            style: const TextStyle(
              fontSize: 20
            )
          ),
          const SizedBox(
            height: 20
          ),
          Row( 
            mainAxisAlignment: MainAxisAlignment.center,
            children: [ (character.age != null) ?
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  //border: BoxBorder.all(),
                ),
                child:Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    (character.age!=null) ? 'Age: ${character.age}' : "Unkwnon",
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold
                    ),
                  ),
                ),
              )
              : SizedBox.shrink(),
              const SizedBox(width: 20),
              Container(
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30),
                    border: Border.all(),
                    color: Colors.green[50],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      character.status,
                      style: const TextStyle(
                        fontSize:20,
                        fontWeight: FontWeight.w900,
                        color: Colors.green,
                      ),
                    ),
                  )
              ),
            ],
          )
        ],
      )
    );
  }
}