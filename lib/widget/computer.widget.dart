import 'package:flutter/material.dart';
import 'package:pcstreaming_client/app_ioc.dart';
import 'package:pcstreaming_client/repository/computers.repository.dart';
import 'package:pcstreaming_client/route/base.route.dart';

class ComputersWidget extends StatefulWidget {
  final bool editable;
  final String? name;
  final String? path;

  const ComputersWidget({
    super.key,
    required this.editable,
    this.name,
    this.path,
  });

  @override
  State<ComputersWidget> createState() => ComputersState();
}

class ComputersState extends State<ComputersWidget> {
  late ComputersRepository _computersRepository;

  final TextEditingController _computerNameController = TextEditingController();
  String _computerNameText = '';

  final TextEditingController _computerPathController = TextEditingController();
  String _computerPathText = '';

  bool get _isComputerValid =>
      _computerNameText.isNotEmpty && _computerPathText.isNotEmpty;

  ComputersState() {
    _computersRepository = AppIoC.ComputersRepository;
  }

  @override
  void initState() {
    super.initState();

    _computerNameController.text = widget.name ?? '';
    _computerPathController.text = widget.path ?? '';
  }

  @override
  Widget build(BuildContext context) {
    return BaseRouteWidget(
      child: Container(
        padding: EdgeInsets.all(20),
        child: Column(children: _editComputerWidget()),
      ),
    );
  }

  _editComputerWidget() {
    return [
      // Computer name
      Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: TextField(
          enabled: widget.editable,
          controller: _computerNameController, // Assign the controller
          decoration: InputDecoration(
            border: OutlineInputBorder(), // Add a border for better visual
            hintText: 'Enter PC name',
            labelText: 'PC name', // Add a label
          ),
          onChanged: (text) {
            // _computerNameController.text = text;
            _computerNameText = text;
          },
          onEditingComplete: () => {
            if (_isComputerValid)
              //TODO: add invite code
              _computersRepository.addComputer(
                ComputerModel(
                  _computerNameText,
                  _computerPathText,
                  "fill invite code in db manually",
                ),
              ),
          },
        ),
      ),

      // Computer path
      TextField(
        enabled: widget.editable,
        controller: _computerPathController, // Assign the controller
        decoration: InputDecoration(
          border: OutlineInputBorder(), // Add a border for better visual
          hintText: 'Enter PC path',
          labelText: 'PC path', // Add a label
        ),
        onChanged: (text) {
          // _computerPathController.text = text;
          _computerPathText = text;
        },
        onEditingComplete: () => {
          if (_isComputerValid)
            _computersRepository.addComputer(
              //TODO: add invite code
              ComputerModel(
                _computerNameText,
                _computerPathText,
                "fill invite code in db manually",
              ),
            ),
        },
      ),
    ];
  }
}
