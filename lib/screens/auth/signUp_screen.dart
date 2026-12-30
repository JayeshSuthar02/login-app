import 'package:flutter/cupertino.dart';
import 'package:login_app/home_page.dart';
import 'package:material_ui/material_ui.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final GlobalKey<FormState> formkey = GlobalKey<FormState>();
  bool isChanged = false;
  bool isShow = false;
  bool isShowConfirm = false;
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  void moveToHome() async {
    if (formkey.currentState!.validate()) {
      setState(() {
        isChanged = true;
      });
      await Future.delayed(Duration(seconds: 1));
      await Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => HomePage()),
      );
      setState(() {
        isChanged = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 10),
            child: Column(
              children: [
                Image.asset('assets/images/login_image.png'),
                SizedBox(height: 20),
                Text(
                  'Welcome ',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                Form(
                  key: formkey,
                  child: Column(
                    children: [
                      TextFormField(
                        decoration: InputDecoration(
                          hintText: 'Enter UserName',
                          labelText: 'UserName',
                        ),
                        validator: (value) {
                          if (value!.isEmpty) {
                            return 'PLease Enter username';
                          }
                          return null;
                        },
                      ),
                      TextFormField(
                        controller: passwordController,
                        obscureText: isShow,
                        decoration: InputDecoration(
                          hintText: 'Enter Password',
                          labelText: 'Password',
                          suffixIcon: IconButton(
                            onPressed: () {
                              setState(() {
                                isShow = !isShow;
                              });
                            },
                            icon: isShow
                                ? Icon(CupertinoIcons.eye)
                                : Icon(CupertinoIcons.eye_slash),
                          ),
                        ),
                        validator: (value) {
                          if (value!.isEmpty) {
                            return 'PLease Enter Password';
                          }
                          if (value.length < 6) {
                            return 'PLease Enter 6 Character';
                          }
                          return null;
                        },
                      ),
                      TextFormField(
                        controller: confirmPasswordController,
                        obscureText: isShowConfirm,
                        decoration: InputDecoration(
                          hintText: 'ReEnter Password',
                          labelText: 'Confirm Password',
                          suffixIcon: IconButton(
                            onPressed: () {
                              setState(() {
                                isShowConfirm = !isShowConfirm;
                              });
                            },
                            icon: isShowConfirm
                                ? Icon(CupertinoIcons.eye)
                                : Icon(CupertinoIcons.eye_slash),
                          ),
                        ),
                        validator: (value) {
                          if (value!.isEmpty) {
                            return 'PLease Enter Password';
                          }
                          if (passwordController.text.trim() !=
                              confirmPasswordController.text.trim()) {
                            return 'Password Don\' Match';
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 20),
                      Material(
                        borderRadius: BorderRadius.circular(isChanged ? 50 : 8),
                        color: Colors.deepPurple,
                        child: InkWell(
                          onTap: () {
                            moveToHome();
                          },
                          child: AnimatedContainer(
                            duration: Duration(seconds: 1),
                            height: 50,
                            width: isChanged ? 50 : 150,
                            alignment: Alignment.center,
                            child: isChanged
                                ? Icon(
                                    Icons.check,
                                    color: Colors.white,
                                    size: 35,
                                  )
                                : Text(
                                    'Sign Up',
                                    style: TextStyle(
                                      fontSize: 20,
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
