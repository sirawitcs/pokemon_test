import 'package:dio/dio.dart';
import 'package:pokemon_list/core/services/api_service.dart';
import 'package:pokemon_list/features/pokelist/data/models/pokemon_model.dart';

abstract class PokemonDataSoures {
  Future<List<PokemonModel>> getPokemon({
    required String limit,
    required String offset,
  });
}

class PokemonDataSourcesImp implements PokemonDataSoures {
  @override
  Future<List<PokemonModel>> getPokemon({
    required String limit,
    required String offset,
  }) async {
    try {
      final response = await ApiService.dio.get(
        'pokemon?limit=$limit&offset=$offset',
      );

      print('status: ${response.statusCode}');
      print('data: ${response.data}');

      final List results = response.data['results'];
      return results.map((e) => PokemonModel.fromJson(e)).toList();
    } on DioException catch (e) {
      print('dio error: ${e.type}');
      print('dio message: ${e.message}');
      print('response: ${e.response}');
      // ✅ แก้ตรงนี้ อย่า throw null
      throw Exception(
        e.response?.data?['message'] ?? e.message ?? 'Unknown error',
      );
    } catch (e) {
      print('other error: $e');
      rethrow;
    }
  }
}
