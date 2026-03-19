import 'package:pokemon_list/features/pokelist/domain/entites/pokemon_entity.dart';
import 'package:pokemon_list/features/pokelist/domain/repositories/pokemon_repository.dart';

class GetPokemonUseCase {
  final PokemonRepository _pokemonRepository;
  GetPokemonUseCase(this._pokemonRepository);
  Future<List<PokemonEntity>> execute({
    required String limit,
    required String offset,
  }) async {
    return await _pokemonRepository.getPokemon(limit, offset);
  }
}
