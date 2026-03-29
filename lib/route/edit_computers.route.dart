import 'package:flutter/material.dart';
import 'package:pcstreaming_client/widget/computer.widget.dart';

class EditComputersRouteWidget extends StatefulWidget {

  const EditComputersRouteWidget({super.key});

  @override
  State<EditComputersRouteWidget> createState() => EditComputersRouteState();
}

class EditComputersRouteState extends State<EditComputersRouteWidget> {
  @override
  Widget build(BuildContext context) {
    return ComputersWidget(editable: true);
  }
}
