

import 'package:dartz/dartz.dart';
import 'package:spotify_app/data/models/auth/createUser_req.dart';
import 'package:spotify_app/data/models/auth/signInUser_req.dart';

abstract class AuthRepository {

  Future<Either> signup(CreateUserReq createUserReq);
  Future<Either> signin(SigninUserReq signinUserReq );
  Future<Either> getUser();
}