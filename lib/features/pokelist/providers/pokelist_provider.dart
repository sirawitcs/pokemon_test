import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pokemon_list/features/pokelist/data/repositories/pokemon_repository_imp.dart';
import 'package:pokemon_list/features/pokelist/domain/usecases/get_pokemon_use_case.dart';

final getPokemonUseCaseProvider = Provider<GetPokemonUseCase>((ref) {
  return GetPokemonUseCase(ref.read(pokemonRepositoryProvider));
});
