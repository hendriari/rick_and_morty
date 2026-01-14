// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'info_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_InfoModel _$InfoModelFromJson(Map<String, dynamic> json) => _InfoModel(
  pages: (json['pages'] as num?)?.toInt(),
  next: (json['next'] as num?)?.toInt(),
  prev: (json['prev'] as num?)?.toInt(),
);

Map<String, dynamic> _$InfoModelToJson(_InfoModel instance) =>
    <String, dynamic>{
      'pages': instance.pages,
      'next': instance.next,
      'prev': instance.prev,
    };
