import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/pokemon.dart';

class PokemonGridCard extends StatelessWidget {
  final Pokemon pokemon;
  
  const PokemonGridCard({Key? key, required this.pokemon}) : super(key: key);
  
  Color _getTypeColor(String type) {
    switch (type) {
      case 'normal': return Color(0xFFA8A878);
      case 'fire': return Color(0xFFF08030);
      case 'water': return Color(0xFF6890F0);
      case 'grass': return Color(0xFF78C850);
      case 'electric': return Color(0xFFF8D030);
      case 'ice': return Color(0xFF98D8D8);
      case 'fighting': return Color(0xFFC03028);
      case 'poison': return Color(0xFFA040A0);
      case 'ground': return Color(0xFFE0C068);
      case 'flying': return Color(0xFFA890F0);
      case 'psychic': return Color(0xFFF85888);
      case 'bug': return Color(0xFFA8B820);
      case 'rock': return Color(0xFFB8A038);
      case 'ghost': return Color(0xFF705898);
      case 'dragon': return Color(0xFF7038F8);
      case 'dark': return Color(0xFF705848);
      case 'steel': return Color(0xFFB8B8D0);
      case 'fairy': return Color(0xFFEE99AC);
      default: return Colors.grey;
    }
  }
  
  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(0),
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      color: Colors.amber[50],
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: Colors.amber[50],
        ),
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [

              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.amber[200],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '#${pokemon.id.toString().padLeft(3, '0')}',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    color: Colors.amber[800],
                  ),
                ),
              ),
              const SizedBox(height: 8),
              
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.amber[100],
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: CachedNetworkImage(
                      imageUrl: pokemon.imageUrl,
                      placeholder: (context, url) => const Center(
                        child: CircularProgressIndicator(),
                      ),
                      errorWidget: (context, url, error) => Icon(
                        Icons.catching_pokemon,
                        size: 50,
                        color: Colors.amber[300],
                      ),
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              
              Text(
                pokemon.name.toUpperCase(),
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: Colors.amber[900],
                ),
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 6),
              
              Wrap(
                spacing: 4,
                runSpacing: 4,
                alignment: WrapAlignment.center,
                children: pokemon.types.map((type) {
                  return Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: _getTypeColor(type),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      pokemon.getTypeInPortuguese(type),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  );
                }).toList(),
              ),
              
              const SizedBox(height: 6),
              
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.height, size: 11, color: Colors.amber[700]),
                  const SizedBox(width: 2),
                  Text(
                    pokemon.translatedHeight,
                    style: TextStyle(fontSize: 9, color: Colors.amber[700]),
                  ),
                  const SizedBox(width: 8),
                  Icon(Icons.fitness_center, size: 11, color: Colors.amber[700]),
                  const SizedBox(width: 2),
                  Text(
                    pokemon.translatedWeight,
                    style: TextStyle(fontSize: 9, color: Colors.amber[700]),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}