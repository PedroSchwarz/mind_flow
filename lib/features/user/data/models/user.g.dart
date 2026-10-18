// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_User _$UserFromJson(Map<String, dynamic> json) => _User(
  id: json['id'] as String,
  username: json['username'] as String,
  interests: (json['interests'] as List<dynamic>)
      .map((e) => $enumDecode(_$UserInterestEnumMap, e))
      .toSet(),
);

Map<String, dynamic> _$UserToJson(_User instance) => <String, dynamic>{
  'id': instance.id,
  'username': instance.username,
  'interests': instance.interests
      .map((e) => _$UserInterestEnumMap[e]!)
      .toList(),
};

const _$UserInterestEnumMap = {
  UserInterest.technology: 'technology',
  UserInterest.health: 'health',
  UserInterest.fitness: 'fitness',
  UserInterest.movies: 'movies',
  UserInterest.music: 'music',
  UserInterest.gaming: 'gaming',
  UserInterest.food: 'food',
};
