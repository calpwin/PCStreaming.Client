// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'start_session.message.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CBStartSessionMessage _$CBStartSessionMessageFromJson(
  Map<String, dynamic> json,
) => CBStartSessionMessage(
  json['computerName'] as String,
  json['computerPath'] as String,
  json['inviteCode'] as String,
)..messageType = $enumDecode(_$CBMessageTypeEnumMap, json['messageType']);

Map<String, dynamic> _$CBStartSessionMessageToJson(
  CBStartSessionMessage instance,
) => <String, dynamic>{
  'messageType': _$CBMessageTypeEnumMap[instance.messageType]!,
  'computerName': instance.computerName,
  'computerPath': instance.computerPath,
  'inviteCode': instance.inviteCode,
};

const _$CBMessageTypeEnumMap = {CBMessageType.startSession: 'startSession'};
