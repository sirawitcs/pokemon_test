import 'package:equatable/equatable.dart';
import 'package:pokemon_list/features/pokelist/domain/entites/pokemon_entity.dart';

class PokemonModel extends Equatable {
  final String id;
  final String name;
  const PokemonModel({required this.id, required this.name});

  factory PokemonModel.fromJson(Map<String, dynamic> json) {
    final url = json['url'] as String;
    final id = url.split('/').where((e) => e.isNotEmpty).last;

    return PokemonModel(id: id, name: json['name'] as String);
  }
  @override
  List<Object?> get props => [id, name];

  factory PokemonModel.fromEntity(PokemonEntity entity) {
    return PokemonModel(id: entity.id, name: entity.name);
  }

  PokemonEntity toEntity() {
    return PokemonEntity(id: id, name: name);
  }
}
