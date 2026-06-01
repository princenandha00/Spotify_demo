import 'package:spotify_app/domain/entities/auth/user.dart';

import '../../../core/constants/app_urls.dart';

class UserModel {
  String ? imageUrl;
  String ? email;
  String ? name;

  UserModel({

    this.imageUrl,
    this.email,
    this.name
  });

  UserModel.fromJson(Map<String,dynamic>data){
    imageUrl = data['imageUrl'];
    email = data['email'];
    name = data['name'];
  }}
extension UserModelX on UserModel {

  UserEntity toEntity(){
    return UserEntity(
      imageUrl : imageUrl ?? AppUrls.defaultImage,
      email    : email    ?? '',
      name : name ?? '',
    );
  }
}