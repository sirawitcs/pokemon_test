import 'package:pokemon_list/features/pokelist/domain/entites/pokemon_entity.dart';

abstract class PokemonRepository {
  Future<List<PokemonEntity>> getPokemon(String limit, String offset);
}
