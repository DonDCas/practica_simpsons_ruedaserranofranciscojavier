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
          SizedBox(height: 20),
          Text(
            character.name,
            style: TextStyle(
              fontSize: 30, 
              fontWeight: FontWeight.bold
            ),
          ),
          SizedBox(
            height: 10,
          ),
          Text(
            character.occupation, 
            style: TextStyle(
              fontSize: 20
            )
          ),
          SizedBox(
            height: 20
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  //border: BoxBorder.all(),
                ),
                child:Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    'Age: ${character.age}',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold
                    ),
                  ),
                ),
              ),
              SizedBox(width: 20),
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
                      style: TextStyle(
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