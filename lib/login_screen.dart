import 'package:login_app/home_screen.dart';
import 'package:material_ui/material_ui.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  String name = "";
  bool isChanged = false;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  void moveToHome() async {
    if (formKey.currentState!.validate()) {
      setState(() {
        isChanged = true;
      });
      await Future.delayed(Duration(seconds: 1));
      await Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => HomeScreen()),
      );
      setState(() {
        isChanged = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 40),
              Image.asset('assets/images/login_image.png'),
              SizedBox(height: 20),
              Text(
                'Welcome $name',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 10,
                  horizontal: 26,
                ),
                child: Form(
                  key: formKey,
                  child: Column(
                    children: [
                      TextFormField(
                        decoration: InputDecoration(
                          hintText: 'Enter UserName',
                          labelText: 'UserName',
                        ),
                        validator: (value) {
                          if (value!.isEmpty) {
                            return 'PLease Enter Username';
                          }
                          return null;
                        },
                        onChanged: ((value) {
                          name = value;
                          setState(() {});
                        }),
                      ),
                      SizedBox(height: 10),
                      TextFormField(
                        obscureText: true,
                        decoration: InputDecoration(
                          hintText: 'Enter Password',
                          labelText: 'Password',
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
                                    'Login',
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
              ),
            ],
          ),
        ),
      ),
    );
  }
}
