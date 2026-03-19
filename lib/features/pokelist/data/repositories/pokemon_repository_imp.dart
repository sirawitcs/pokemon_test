import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pokemon_list/features/pokelist/data/datasources/pokemon_data_sources.dart';
import 'package:pokemon_list/features/pokelist/domain/entites/pokemon_entity.dart';
import 'package:pokemon_list/features/pokelist/domain/repositories/pokemon_repository.dart';

class PokemonRepositoryImp implements PokemonRepository {
  final PokemonDataSoures _dataSource;

  PokemonRepositoryImp(this._dataSource);

  @override
  Future<List<PokemonEntity>> getPokemon(String limit, String offset) async {
    try {
      final result = await _dataSource.getPokemon(limit: limit, offset: offset);

      return result.map((e) => e.toEntity()).toList();
    } catch (e) {
      rethrow;
    }
  }
}

final pokemonDataSourceProvider = Provider<PokemonDataSoures>((ref) {
  return PokemonDataSourcesImp();
});

final pokemonRepositoryProvider = Provider<PokemonRepository>((ref) {
  final dataSource = ref.watch(pokemonDataSourceProvider);
  return PokemonRepositoryImp(dataSource);
});
