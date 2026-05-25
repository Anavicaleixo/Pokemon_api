import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'services/pokeapi_service.dart';
import 'models/pokemon.dart';
import 'widgets/pokemon_grid_card.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pokédex',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.amber,
        primaryColor: Colors.amber,
        scaffoldBackgroundColor: Colors.amber[100],
        visualDensity: VisualDensity.adaptivePlatformDensity,
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.amber[700],
          elevation: 0,
          centerTitle: true,
          titleTextStyle: const TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold,
            letterSpacing: 1,
          ),
        ),
      ),
      home: const PokedexHome(),
    );
  }
}

class PokedexHome extends StatefulWidget {
  const PokedexHome({super.key});

  @override
  State<PokedexHome> createState() => _PokedexHomeState();
}

class _PokedexHomeState extends State<PokedexHome> {
  final PokeApiService _apiService = PokeApiService();
  final TextEditingController _searchController = TextEditingController();
  
  List<Pokemon> _pokemons = [];
  bool _isLoading = true;
  String? _errorMessage;
  bool _isSearching = false;

  @override
  void initState() {
    super.initState();
    _loadInitialPokemons();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadInitialPokemons() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
      _isSearching = false;
    });

    try {
      final pokemons = await _apiService.fetchInitialPokemonWithDetails();
      setState(() {
        _pokemons = pokemons;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _errorMessage = 'Erro ao carregar Pokémon. Verifique sua conexão.';
        _isLoading = false;
      });
    }
  }

  Future<void> _searchPokemon() async {
    final query = _searchController.text.trim();
    
    if (query.isEmpty) {
      await _loadInitialPokemons();
      setState(() {
        _isSearching = false;
      });
      return;
    }

    setState(() {
      _isLoading = true;
      _errorMessage = null;
      _isSearching = true;
    });

    try {
      final pokemon = await _apiService.searchPokemon(query);
      setState(() {
        _pokemons = [pokemon];
        _isLoading = false;
      });
    } catch (e) {
      String errorMsg = e.toString().replaceAll('Exception: ', '');
      if (errorMsg.contains('não encontrado')) {
        errorMsg = 'Pokémon "${query.toUpperCase()}" não encontrado!';
      } else if (errorMsg.contains('conexão')) {
        errorMsg = 'Erro de conexão. Verifique sua internet.';
      }
      
      setState(() {
        _errorMessage = errorMsg;
        _isLoading = false;
        _pokemons = [];
      });
    }
  }

  void _clearSearch() {
    _searchController.clear();
    _loadInitialPokemons();
    setState(() {
      _isSearching = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.catching_pokemon, color: Colors.amber[300]),
            const SizedBox(width: 8),
            const Text('Pokédex'),
          ],
        ),
        elevation: 2,
      ),
      body: Column(
        children: [
        
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.amber[300],
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: TextField(
                      controller: _searchController,
                      decoration: InputDecoration(
                        hintText: 'Buscar Pokémon por nome ou ID...',
                        hintStyle: const TextStyle(color: Colors.grey),
                        prefixIcon: Icon(Icons.search, color: Colors.amber[700]),
                        suffixIcon: _searchController.text.isNotEmpty
                            ? IconButton(
                                icon: const Icon(Icons.clear, color: Colors.grey),
                                onPressed: _clearSearch,
                              )
                            : null,
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 10,
                        ),
                      ),
                      onSubmitted: (_) => _searchPokemon(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: _searchPokemon,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.amber[700],
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    elevation: 1,
                  ),
                  child: const Text(
                    'Buscar',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
          
          
          Expanded(
            child: _buildBody(),
          ),
        ],
      ),
    );
  }

  Widget _buildBody() {
    if (_isLoading) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Colors.amber[700]!),
            ),
            const SizedBox(height: 16),
            Text(
              'Carregando Pokémon...',
              style: TextStyle(fontSize: 14, color: Colors.amber[800]),
            ),
          ],
        ),
      );
    }

    if (_errorMessage != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              size: 48,
              color: Colors.amber[300],
            ),
            const SizedBox(height: 12),
            Text(
              _errorMessage!,
              style: const TextStyle(fontSize: 14, color: Colors.grey),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: _isSearching ? _searchPokemon : _loadInitialPokemons,
              icon: const Icon(Icons.refresh),
              label: const Text('Tentar Novamente'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.amber[700],
              ),
            ),
          ],
        ),
      );
    }

    if (_pokemons.isEmpty && !_isLoading && !_isSearching) {
      return Center(
        child: Text(
          'Nenhum Pokémon encontrado',
          style: TextStyle(fontSize: 14, color: Colors.amber[800]),
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: () async {
        if (!_isSearching) {
          await _loadInitialPokemons();
        } else {
          await _searchPokemon();
        }
      },
      color: Colors.amber[700],
      child: GridView.builder(
        padding: const EdgeInsets.all(8),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4,
          childAspectRatio: 0.85, 
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
        ),
        itemCount: _pokemons.length,
        itemBuilder: (context, index) {
          return PokemonGridCard(pokemon: _pokemons[index]);
        },
      ),
    );
  }
}