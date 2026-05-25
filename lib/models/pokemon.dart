class Pokemon {
  final int id;
  final String name;
  final String imageUrl;
  final int height;
  final int weight;
  final List<String> types;
  final int baseExperience;

  Pokemon({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.height,
    required this.weight,
    required this.types,
    required this.baseExperience,
  });

  String get translatedHeight {
    final heightInMeters = height / 10;
    return '$heightInMeters m';
  }

  String get translatedWeight {
    final weightInKg = weight / 10;
    return '$weightInKg kg';
  }

  String getTypeInPortuguese(String type) {
    final typesPt = {
      'normal': 'Normal',
      'fire': 'Fogo',
      'water': 'Água',
      'grass': 'Planta',
      'electric': 'Elétrico',
      'ice': 'Gelo',
      'fighting': 'Lutador',
      'poison': 'Venenoso',
      'ground': 'Terra',
      'flying': 'Voador',
      'psychic': 'Psíquico',
      'bug': 'Inseto',
      'rock': 'Pedra',
      'ghost': 'Fantasma',
      'dragon': 'Dragão',
      'dark': 'Sombrio',
      'steel': 'Aço',
      'fairy': 'Fada',
    };
    return typesPt[type] ?? type;
  }

  factory Pokemon.fromJson(Map<String, dynamic> json) {
    List<String> typesList = [];
    if (json['types'] != null) {
      for (var type in json['types']) {
        typesList.add(type['type']['name']);
      }
    }

    return Pokemon(
      id: json['id'],
      name: json['name'],
      imageUrl: json['sprites']['other']['official-artwork']['front_default'] ??
          json['sprites']['front_default'] ??
          '',
      height: json['height'] ?? 0,
      weight: json['weight'] ?? 0,
      types: typesList,
      baseExperience: json['base_experience'] ?? 0,
    );
  }
}

class PokemonListItem {
  final String name;
  final String url;
  final int id;

  PokemonListItem({
    required this.name,
    required this.url,
    required this.id,
  });

  factory PokemonListItem.fromJson(Map<String, dynamic> json) {
    String url = json['url'];
    List<String> parts = url.split('/');
    int id = int.parse(parts[parts.length - 2]);

    return PokemonListItem(
      name: json['name'],
      url: url,
      id: id,
    );
  }
}