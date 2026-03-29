import 'dart:convert';
import 'dart:js_interop';

import 'package:pcstreaming_client/webclient_bridge/messages/base.message.dart';
import 'package:web/web.dart' as web;

class WebClientBridge {
  late web.HTMLIFrameElement _iframeEl;

  initialize() {
    web.window.addEventListener(
      'message',
      (web.MessageEvent event) {
        print('Get message from JS:' + event.data.toString());

        _iframeEl =
            (web.document.querySelector("iframe") as web.HTMLIFrameElement);

        // Future.delayed(const Duration(seconds: 1)).then((_) {
        //   _iframeEl =
        //       (web.document.querySelector("iframe") as web.HTMLIFrameElement);

        //   // print(
        //   //   "App rendered" +
        //   //       (iframeEl.contentWindow?.document.body?.innerHTML as JSString)
        //   //           .toDart,
        //   // );

        //   // var aa = iframeEl.contentWindow?.postMessage(
        //   //   "Hello from Flutter".toJS,
        //   // );
        // });
      }.toJS,
      false.toJS,
    );
  }

  void sendMessage(CBBaseMessage message) {
    var messageJson = jsonEncode(message);
    _iframeEl.contentWindow?.postMessage(messageJson.toJS);
  }

  _receiveMessage() {}
}
