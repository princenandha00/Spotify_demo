import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:spotify_app/common/helpers/Is_dark_mode.dart';
import 'package:spotify_app/data/models/auth/createUser_req.dart';
import 'package:spotify_app/presentation/Auth/pages/signIn.dart';
import 'package:spotify_app/presentation/bottom_navigation_bar/pages/bottom_nav.dart';

import 'package:spotify_app/presentation/home/pages/homepage.dart';
import '../../../common/widgets/basic_appbar.dart';
import '../../../common/widgets/mainButton.dart';
import '../../../core/configs/assets/app_vectors.dart';
import '../../../core/configs/themes/app_colors.dart';
import '../../../domain/usecases/auth/signup.dart';
import '../../../service_locator.dart';

class SignUp extends StatelessWidget {
  TextEditingController fullNameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController paswordControler = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: BasicAppbar(title: SvgPicture.asset(AppVectors.logo, height: 36)),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30),
        child: Column(
          children: [
            SizedBox(height: 47),
            register_headingText(context),
            SizedBox(height: 15),
            supportText(context),
            SizedBox(height: 25),
            fullNameField(context),
            SizedBox(height: 16),
            userNameField(context),
            SizedBox(height: 16),
            passwordField(context),
            SizedBox(height: 31),
            MainButton(
              onPressed: () async {
                var result = await sl<SignupUseCase>().call(
                  params: CreateUserReq(
                    fullName: fullNameController.text.toString(),
                    email: emailController.text.toString(),
                    password: paswordControler.text.toString(),
                  ),
                );
                result.fold(
                  (l) {
                    var snackbar = SnackBar(content: Text(l));
                    ScaffoldMessenger.of(context).showSnackBar(snackbar);
                  },
                  (r) {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (context) => BottomNavBar()),
                      (route) => false,
                    );
                  },
                );
              },
              title: 'Creat Account',
            ),
            SizedBox(height: 15),
            dividerText(context),
            SizedBox(height: 30),
            logo(context),
            SizedBox(height: 25),
            signinText(context),
          ],
        ),
      ),
    );
  }

  Widget register_headingText(BuildContext context) {
    return Text(
      'Register',
      style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
    );
  }

  Widget fullNameField(BuildContext context) {
    return TextField(
      controller: fullNameController,
      decoration: const InputDecoration(hintText: 'Full Name').applyDefaults(
        // InputDecoration
        Theme.of(context).inputDecorationTheme,
      ),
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
      controller: paswordControler,
      decoration:
          const InputDecoration(
            hintText: 'Password',
            suffixIcon: Icon(
              CupertinoIcons.eye_slash,
              color: Color(0xff8D8D8D),
            ),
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

  Widget signinText(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'Do You Have An Account',
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w400),
        ),
        TextButton(
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => SignIn()),
            );
          },
          child: Text('Sign In', style: TextStyle(color: Colors.blue)),
        ),
      ],
    );
  }
}
