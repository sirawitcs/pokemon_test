import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pokemon_list/features/pokelist/domain/entites/pokemon_entity.dart';
import 'package:pokemon_list/features/pokelist/providers/pokelist_provider.dart';

class GetPokemonNotifier extends AsyncNotifier<List<PokemonEntity>> {
  @override
  Future<List<PokemonEntity>> build() async {
    final service = ref.read(getPokemonUseCaseProvider);
    return await service.execute(limit: '20', offset: '1');
  }
}

final pokemonListProvider =
    AsyncNotifierProvider.autoDispose<GetPokemonNotifier, List<PokemonEntity>>(
      () {
        return GetPokemonNotifier();
      },
    );
