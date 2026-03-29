import 'dart:convert';

import 'package:pcstreaming_client/webclient_bridge/messages/base.message.dart';
import 'package:pcstreaming_client/webclient_bridge/messages/start_session.message.dart';

class CBMessageHelpers {
  static fromJson(String json) {
    var msgMap = jsonDecode(json);
    var msgType = msgMap['messageType'] as CBMessageType;

    switch (msgType) {
      case CBMessageType.startSession:
        return CBStartSessionMessage.fromJson(msgMap);

      default:
        throw Exception("Message type $msgType not supported");
    }
  }
}
