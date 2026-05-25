import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/pokemon.dart';

class PokeApiService {
  static const String baseUrl = 'https://pokeapi.co/api/v2';
  
  Future<List<PokemonListItem>> fetchPokemonList({int limit = 20}) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/pokemon?limit=$limit'),
      );
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        List<dynamic> results = data['results'];
        
        return results.map((json) => PokemonListItem.fromJson(json)).toList();
      } else {
        throw Exception('Falha ao carregar lista de Pokémon');
      }
    } catch (e) {
      throw Exception('Erro de conexão: $e');
    }
  }
  
  Future<Pokemon> fetchPokemonDetails(String url) async {
    try {
      final response = await http.get(Uri.parse(url));
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return Pokemon.fromJson(data);
      } else {
        throw Exception('Falha ao carregar detalhes do Pokémon');
      }
    } catch (e) {
      throw Exception('Erro ao carregar detalhes: $e');
    }
  }
  
  Future<Pokemon> searchPokemon(String query) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/pokemon/${query.toLowerCase()}'),
      );
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return Pokemon.fromJson(data);
      } else if (response.statusCode == 404) {
        throw Exception('Pokémon não encontrado');
      } else {
        throw Exception('Erro ao buscar Pokémon');
      }
    } catch (e) {
      throw Exception('Erro de conexão: $e');
    }
  }
  
  Future<List<Pokemon>> fetchInitialPokemonWithDetails() async {
    final List<PokemonListItem> list = await fetchPokemonList();
    List<Pokemon> pokemons = [];
    
    for (var item in list) {
      try {
        final pokemon = await fetchPokemonDetails(item.url);
        pokemons.add(pokemon);
      } catch (e) {
        print('Erro ao carregar ${item.name}: $e');
      }
    }
    
    return pokemons;
  }
}