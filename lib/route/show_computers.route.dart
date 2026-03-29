import 'package:flutter/material.dart';
import 'package:pcstreaming_client/app_ioc.dart';
import 'package:pcstreaming_client/repository/computers.repository.dart';
import 'package:pcstreaming_client/route/base.route.dart';
import 'package:pcstreaming_client/route/stream.route.dart';
import 'package:pcstreaming_client/webclient_bridge/messages/start_session.message.dart';
import 'package:pcstreaming_client/widget/computer.widget.dart';

class ShowComputersRouteWidget extends StatefulWidget {
  const ShowComputersRouteWidget({super.key});

  @override
  State<ShowComputersRouteWidget> createState() => ShowComputersRouteState();
}

class ShowComputersRouteState extends State<ShowComputersRouteWidget> {
  late ComputersRepository _computersRepository;
  late Future<List<ComputerModel>> _computers;

  ShowComputersRouteState() {
    _computersRepository = AppIoC.ComputersRepository;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        FutureBuilder<List<ComputerModel>>(
          future: _computersRepository.getAllComputers(),
          builder:
              (BuildContext context, AsyncSnapshot<List<ComputerModel>> snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Center(child: Text('Please wait its loading...'));
                } else {
                  if (snapshot.hasError) {
                    return Center(child: Text('Error: ${snapshot.error}'));
                  } else if (snapshot.hasData) {
                    return _computersWidget(snapshot.requireData);
                  } else {
                    return Center(child: Text('No data found'));
                  }
                }
              },
        ),

        Expanded(child: StreamRouteWidget())
      ],
    );
  }

  _computersWidget(List<ComputerModel> computers) {
    return Container(
      height: 300,
      child: Column(
        children: [
          for (var computer in computers)
            Expanded(
              child: GestureDetector(
                child: ComputersWidget(
                  editable: false,
                  name: computer.name,
                  path: computer.path,
                ),
                onTap: () => {
                  AppIoC.WebClientBridge.sendMessage(CBStartSessionMessage(computer.name, computer.path, computer.inviteCode))
                },
              ),
            ),
        ],
      ),
    );
  }
}
