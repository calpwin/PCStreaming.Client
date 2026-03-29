
import 'package:pcstreaming_client/repository/computers.repository.dart' as cr;
import 'package:pcstreaming_client/repository/person_post.repository.dart' as pr;
import 'package:pcstreaming_client/webclient_bridge/web_client_bridge.dart' as wcb;

class AppIoC {
  static final PersonRepository = pr.PersonRepository();
  static final WebClientBridge = wcb.WebClientBridge();
  static final ComputersRepository = cr.ComputersRepository();  
}