import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:json_annotation/json_annotation.dart';

part 'person_post.repository.g.dart';

@JsonSerializable()
class PersonPost {
  PersonPost(this.personEmail);

  String personEmail;

  factory PersonPost.fromJson(Map<String, dynamic> json) =>
      _$PersonPostFromJson(json);

  Map<String, dynamic> toJson() => _$PersonPostToJson(this);
}

class PersonRepository {
  final _dbCollectionName = 'person_posts';
  final _db = FirebaseFirestore.instance;

  addOrUpdate(PersonPost post) async {
    final json = post.toJson();
    await _db.collection('users').doc(post.personEmail).set(json);
  }

  Future<void> generateTestData() async {
    var testEmail = 'test@gmail.com';

    // final response = await http.get(
    //   Uri.parse(
    //     'https://i.pinimg.com/736x/d9/e6/db/d9e6db5baa5fb8952e1b7ab312bb9b21.jpg',
    //   ),
    // );
    // await AppIoc.StorageProvider.uploadPhoto(userEmail, response.bodyBytes);

    // for (var i = 0; i < 5; i++) {
    //   var user = User(
    //     Email: i == 0 ? userEmail : userEmail + i.toString(),
    //     Name: i == 0 ? 'Andrei' : 'Andrei$i',
    //     Age: 34 + i,
    //     Height: 180 + i,
    //     Weight: 70 + i,
    //     Photos: [response.bodyBytes],

    //     likedByEmails: i == 1 ? [userEmail] : [],
    //     likedEmails: i == 1 ? [userEmail] : [],

    //     ServerAuthCode:
    //         '',
    //     AccessToken:
    //         '',
    //     RefreshToken:
    //         '',
    //   );

    //   final json = PersonPost('test@email.ru').toJson();
    //   await db.collection('users').doc(user.Email).set(json);
    // }

    final json = PersonPost(testEmail).toJson();
    await _db.collection(_dbCollectionName).doc(testEmail).set(json);
  }
}
