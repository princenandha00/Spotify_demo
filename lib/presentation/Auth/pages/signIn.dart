import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:spotify_app/common/helpers/Is_dark_mode.dart';
import 'package:spotify_app/common/widgets/basic_appbar.dart';
import 'package:spotify_app/common/widgets/mainButton.dart';
import 'package:spotify_app/core/configs/assets/app_images.dart';
import 'package:spotify_app/core/configs/assets/app_vectors.dart';
import 'package:spotify_app/core/configs/themes/app_colors.dart';
import 'package:spotify_app/data/models/auth/signInUser_req.dart';
import 'package:spotify_app/presentation/Auth/pages/signUp.dart';
import 'package:spotify_app/presentation/bottom_navigation_bar/pages/bottom_nav.dart';
import 'package:spotify_app/presentation/home/pages/homepage.dart';

import '../../../domain/usecases/auth/signin.dart';
import '../../../service_locator.dart';



class SignIn extends StatelessWidget {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: BasicAppbar(title: SvgPicture.asset(AppVectors.logo, height: 36)),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30),
        child: Column(
          children: [
            SizedBox(height: 80),
            signIn_headingText(context),
            SizedBox(height: 22),
            supportText(context),
            SizedBox(height: 32),
            userNameField(context),
            SizedBox(height: 16),
            passwordField(context),
            SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.only(right: 190),
              child: Text(
                'Recovery password',
                style: TextStyle(fontWeight: FontWeight.w500, fontSize: 14),
              ),
            ),
            SizedBox(height: 22),
            MainButton(onPressed: () async {
              var result = await sl<SigninUseCase>().call(
              params: SigninUserReq(
                email: emailController.text.toString(),
                password: passwordController.text.toString(),
              ),
            );
            result.fold(
                  (l) {
                var snackbar = SnackBar(content: Text(l),behavior: SnackBarBehavior.floating,);
                ScaffoldMessenger.of(context).showSnackBar(snackbar);
              },
                  (r) {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => BottomNavBar()),
                      (route) => false,
                );
              },
            );}, title: 'Sign In'),
            SizedBox(height: 10),
            dividerText(context),
            SizedBox(height: 30),
            logo(context),
            SizedBox(height: 45),
            registerText(context),
          ],
        ),
      ),
    );
  }


  Widget signIn_headingText(BuildContext context) {
    return Text(
      'Sign In',
      style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
    );
  }

  Widget userNameField(BuildContext context) {
    return TextField(
      controller: emailController,
      decoration: const InputDecoration(hintText: 'Enter Username Or Email')
          .applyDefaults(
        // InputDecoration
        Theme.of(context).inputDecorationTheme,
      ),
    );
  }

  Widget passwordField(BuildContext context) {
    return TextField(
      controller: passwordController,
      decoration:
      const InputDecoration(
        hintText: 'Password',
        suffixIcon: Icon(CupertinoIcons.eye_slash, color: Color(0xff8D8D8D)),
      ).applyDefaults(
        // InputDecoration
        Theme.of(context).inputDecorationTheme,
      ),
    );
  }

  Widget supportText(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'If you need any support',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w300),
        ),
        TextButton(
          onPressed: () {},
          child: Text(
            'click here',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w300,
              color: AppColors.primary,
            ),
          ),
        ),
      ],
    );
  }

  Widget dividerText(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 22),
      child: Row(
        children: [
          Expanded(
            child: Divider(
              color: context.isDarkMode
                  ? Colors.white.withOpacity(0.2)
                  : Colors.black.withOpacity(0.3),
              thickness: 1,
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 12),
            child: Text(
              'OR',
              style: TextStyle(
                color: context.isDarkMode
                    ? Colors.white.withOpacity(0.6)
                    : Colors.black.withOpacity(0.6),
                fontWeight: FontWeight.w500,
                fontSize: 14,
              ),
            ),
          ),
          Expanded(
            child: Divider(
              color: context.isDarkMode
                  ? Colors.white.withOpacity(0.2)
                  : Colors.black.withOpacity(0.3),
              thickness: 1,
            ),
          ),
        ],
      ),
    );
  }

  Widget logo(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,

      children: [
        GestureDetector(
          onTap: () {},
          child: SizedBox(
            child: SvgPicture.asset(AppVectors.google1Logo),
            height: 29,
            width: 29,
          ),
        ),
        GestureDetector(
          onTap: () {},
          child: SizedBox(
            child: SvgPicture.asset(AppVectors.appleLogo),
            height: 34,
            width: 29,
          ),
        ),
      ],
    );
  }

  Widget registerText(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text( 'Not A Member ?', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w400)),
        TextButton(
          onPressed: () { Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => SignUp()),
          );},
          child: Text('Register Now', style: TextStyle(color: Colors.blue)),
        ),
      ],
    );
  }
}