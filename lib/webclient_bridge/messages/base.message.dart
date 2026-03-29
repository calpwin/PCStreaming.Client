enum CBMessageType {
  startSession
}

abstract class CBBaseMessage {
  abstract CBMessageType messageType;

  Map<String, dynamic> toJson();
}
