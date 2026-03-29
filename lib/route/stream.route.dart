import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:pcstreaming_client/app_ioc.dart';

class StreamRouteWidget extends StatefulWidget {
  const StreamRouteWidget({super.key});

  @override
  State<StatefulWidget> createState() => StreamRouteState();
}

class StreamRouteState extends State<StreamRouteWidget> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: InAppWebView(
        initialSettings: InAppWebViewSettings(javaScriptEnabled: true),
        initialFile: "assets/webview/index.html",
        onWebViewCreated: (controller) async {
          // webViewController = controller;

          // controller.addJavaScriptHandler(
          //   handlerName: 'myHandlerName',
          //   callback: (args) {
          //     // This callback is executed when window.flutter_inappwebview.callHandler is called from JS
          //     print("Message from JS: $args");
          //     // You can return a result back to JavaScript (it will be a Promise result)
          //     return {
          //       'status': 'success',
          //       'data': 'Message received in Flutter',
          //     };
          //   },
          // );
        },
        onLoadStop: (controller, url) async {
          var iframeId = await controller.getIFrameId();
          // var iframeEl =
          //     (web.document.getElementById(iframeId!) as web.HTMLIFrameElement);

          // var el = web.document.querySelector("body");
          //
          AppIoC.WebClientBridge.initialize();          

          // var webMessageChannel = await controller.createWebMessageChannel();
          // var port1 = webMessageChannel!.port1;
          // port1.postMessage(WebMessage(data: "Hello wrold!"));

          // await controller.postWebMessage(
          //   message: WebMessage(data: "Hello wrold!"), // Initial message can be empty
          //   // targetOrigin: WebUri('/'), // Security measure
          //   // po: [port1], // Transfer the port
          // );
        },
      ),
    );
  }

}