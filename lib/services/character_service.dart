import 'dart:convert';

import 'package:practica_simpsons_ruedaserranofranciscojavier/Utils/UtilsError.dart';
import 'package:practica_simpsons_ruedaserranofranciscojavier/models/character_model.dart';
import 'package:http/http.dart' as http;


class CharacterService{
  final _url = 'https://thesimpsonsapi.com/api/';

  Future<Character?> getPersonaje(int id) async {
    Uri uri = Uri.parse('${_url}characters/$id');

    http.Response res = await http.get(
      uri,
    );

    if (res.statusCode != 200) return null;

    Character character = characterFromJson(res.body);
    print(character.name);
    return character;
  }
}