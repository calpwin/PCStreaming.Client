// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'computers.repository.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ComputerModel _$ComputerModelFromJson(Map<String, dynamic> json) =>
    ComputerModel(
      json['name'] as String,
      json['path'] as String,
      json['inviteCode'] as String,
    );

Map<String, dynamic> _$ComputerModelToJson(ComputerModel instance) =>
    <String, dynamic>{
      'name': instance.name,
      'path': instance.path,
      'inviteCode': instance.inviteCode,
    };
