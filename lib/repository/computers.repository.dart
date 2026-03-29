import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:json_annotation/json_annotation.dart';

part 'computers.repository.g.dart';

@JsonSerializable()
class ComputerModel {
  ComputerModel(this.name, this.path, this.inviteCode);

  String name;
  String path;
  String inviteCode;

  factory ComputerModel.fromJson(Map<String, dynamic> json) =>
      _$ComputerModelFromJson(json);

  Map<String, dynamic> toJson() => _$ComputerModelToJson(this);
}

class ComputersRepository {
  final _dbRepositoryName = 'computers';
  final _db = FirebaseFirestore.instance;

  void addComputer(ComputerModel computer) async {
    final json = computer.toJson();
    await _db.collection(_dbRepositoryName).doc(computer.name).set(json);
  }

  Future<List<ComputerModel>> getAllComputers() async {
    var query = await _db.collection(_dbRepositoryName).get();
    var docs = query.docs.map((doc) => doc.data()).toList();
    var computers = docs.map((doc) => ComputerModel.fromJson(doc)).toList();

    return computers;
  }
}
