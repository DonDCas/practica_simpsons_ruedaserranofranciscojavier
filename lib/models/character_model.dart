// To parse this JSON data, do
//
//     final character = characterFromJson(jsonString);

import 'dart:convert';

Character characterFromJson(String str) => Character.fromJson(json.decode(str));

String characterToJson(Character data) => json.encode(data.toJson());

class Character {
    int id;
    int? age;
    String? birthdate;
    String description;
    String gender;
    String name;
    String occupation;
    List<String> phrases;
    String portraitPath;
    String status;

    Character({
        required this.id,
        this.age,
        this.birthdate,
        required this.description,
        required this.gender,
        required this.name,
        required this.occupation,
        required this.phrases,
        required this.portraitPath,
        required this.status,
    });

    String getImage() {
      return 'https://cdn.thesimpsonsapi.com/500$portraitPath';
    }

    factory Character.fromJson(Map<String, dynamic> json) => Character(
        id: json["id"],
        age: json["age"],
        description: json["description"],
        gender: json["gender"],
        name: json["name"],
        occupation: json["occupation"],
        phrases: List<String>.from(json["phrases"].map((x) => x)),
        portraitPath: json["portrait_path"],
        status: json["status"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "age": age,
        "birthdate": birthdate,
        "description": description,
        "gender": gender,
        "name": name,
        "occupation": occupation,
        "phrases": List<dynamic>.from(phrases.map((x) => x)),
        "portrait_path": portraitPath,
        "status": status,
    };
}

class FirstAppearance {
    int id;
    String description;
    int episodeNumber;
    String imagePath;
    String name;
    int season;
    String synopsis;

    FirstAppearance({
        required this.id,
        required this.description,
        required this.episodeNumber,
        required this.imagePath,
        required this.name,
        required this.season,
        required this.synopsis,
    });

    factory FirstAppearance.fromJson(Map<String, dynamic> json) => FirstAppearance(
        id: json["id"],
        description: json["description"],
        episodeNumber: json["episode_number"],
        imagePath: json["image_path"],
        name: json["name"],
        season: json["season"],
        synopsis: json["synopsis"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "description": description,
        "episode_number": episodeNumber,
        "image_path": imagePath,
        "name": name,
        "season": season,
        "synopsis": synopsis,
    };
}
