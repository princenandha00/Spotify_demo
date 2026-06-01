

import 'package:dartz/dartz.dart';
import 'package:spotify_app/data/models/auth/createUser_req.dart';
import 'package:spotify_app/data/models/auth/signInUser_req.dart';
import 'package:spotify_app/data/sources/auth_firebase.dart';
import 'package:spotify_app/domain/repository/auth/auth.dart';

import '../../../service_locator.dart';

class AuthRepositoryImp1 extends AuthRepository{

  @override
  Future<Either> signin(SigninUserReq signinUserReq) async{
    return await sl<AuthFirebaseServices>().signin(signinUserReq);
  }

  @override
  Future<Either> signup(CreateUserReq createUserReq) async{
   return await sl<AuthFirebaseServices>().signup(createUserReq);
  }

  @override
  Future<Either> getUser() async {
    return await sl<AuthFirebaseServices>().getUser();
  }

}