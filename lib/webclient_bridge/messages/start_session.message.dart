import 'package:json_annotation/json_annotation.dart';
import 'package:pcstreaming_client/webclient_bridge/messages/base.message.dart';

part 'start_session.message.g.dart';

@JsonSerializable()
class CBStartSessionMessage extends CBBaseMessage {
  @override
  CBMessageType messageType = CBMessageType.startSession;

  CBStartSessionMessage(this.computerName, this.computerPath, this.inviteCode);

  String computerName;
  String computerPath;
  String inviteCode;

  factory CBStartSessionMessage.fromJson(Map<String, dynamic> json) => _$CBStartSessionMessageFromJson(json);
  
  @override
  Map<String, dynamic> toJson() => _$CBStartSessionMessageToJson(this);  
}
