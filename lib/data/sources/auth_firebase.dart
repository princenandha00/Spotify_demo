import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:spotify_app/core/configs/assets/app_images.dart';
import 'package:spotify_app/core/constants/app_urls.dart';
import 'package:spotify_app/data/models/auth/createUser_req.dart';
import 'package:spotify_app/data/models/auth/signInUser_req.dart';
import 'package:spotify_app/data/models/auth/user.dart';
import 'package:spotify_app/domain/entities/auth/user.dart';

abstract class AuthFirebaseServices {
  Future<Either> signup(CreateUserReq createUserReq);

  Future<Either> signin(SigninUserReq signinUserReq);
  Future<Either> getUser();
}

class AuthFirebaseServiceImp1 extends AuthFirebaseServices {
  @override
  Future<Either> signin(SigninUserReq signinUserReq) async {
    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: signinUserReq.email,
        password: signinUserReq.password,
      );
      return Right('signin was succesful');
    } on FirebaseAuthException catch (e) {
      String message = '';

      if (e.code == 'invalid-email') {
        message = 'Not user found for that email';
      } else if (e.code == 'invalid-credential') {
        message = 'Wrong password provided for that user';
      }
      return Left(message);
    }
    ();
  }

  @override
  Future<Either> signup(CreateUserReq createUserReq) async {
    try {
      var data = await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: createUserReq.email,
        password: createUserReq.password,
      );
      print("AUTH SUCCESS");

      await FirebaseFirestore.instance
          .collection('users')
          .doc(data.user?.uid)
          .set({

        'name': createUserReq.fullName,
        'email': createUserReq.email,

      });

      print("FIRESTORE SUCCESS");


      return Right('signup was succesful');
    } on FirebaseAuthException catch (e) {
      String message = '';

      if (e.code == 'weak-password') {
        message = 'password is weak';
      } else if (e.code == ' email-already-in-use') {
        message = 'An account allready exist';
      }
      else {

        message = e.message ??
            'Something went wrong';
      }
      return Left(message);
    }
  }

  @override
  Future<Either> getUser() async {
    try {
    FirebaseAuth firebaseAuth = FirebaseAuth.instance;
    FirebaseFirestore firebaseFirestore = FirebaseFirestore.instance;
    var user = await firebaseFirestore.collection('users').doc(
        firebaseAuth.currentUser?.uid).get();
    UserModel userModel = UserModel.fromJson(user.data()!);
    if (userModel.imageUrl == null || userModel.imageUrl!.isEmpty) {
      userModel.imageUrl = firebaseAuth.currentUser?.photoURL ?? AppUrls.defaultImage;
    }
    UserEntity userEntity = userModel.toEntity();
    return Right(userEntity);
  }catch(e){
      print('DEBUG error: $e');
      return left('An error occurred');
    }
   
  }
}
