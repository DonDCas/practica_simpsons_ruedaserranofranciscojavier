import 'package:practica_simpsons_ruedaserranofranciscojavier/Utils/Utils.dart';
import 'package:practica_simpsons_ruedaserranofranciscojavier/models/character_model.dart';
import 'package:practica_simpsons_ruedaserranofranciscojavier/services/character_service.dart';

class AppController {
  CharacterService characterService = CharacterService();

  Future<Character?> getNewCharacter (List<int> idsElegidas) async {
    Character? newCharacter;
    int idNueva = -1, count = 0; 
    do{
      count++;
      idNueva = Utils.traerNumeroRandom(1, 1000);
      if (count == 23 ) return null;
    }while(idsElegidas.contains(idNueva));
    idsElegidas.add(idNueva);
    if (idsElegidas.length == 23) return null;
    newCharacter = await characterService.getPersonaje(idNueva);
    return newCharacter!;
  }
}