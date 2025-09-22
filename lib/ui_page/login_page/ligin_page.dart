import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_notes/ui_page/home_page.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../sing_up/singup_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  @override
  Widget build(BuildContext context) {
    TextEditingController emailControlar = TextEditingController();
    TextEditingController passwordControlar = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: Text("Login")),
      body: Container(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              _snTextField(
                hint: "Email",
                Controlar: emailControlar,
                lable: "Email",
                icon: Icon(Icons.email),
              ),
              SizedBox(height: 20),
              _snTextField(
                hint: "Password",
                Controlar: passwordControlar,
                lable: "Password",
                icon: Icon(Icons.password),
                obscureText: true,
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () async {
                  try {
                    UserCredential mUser = await FirebaseAuth.instance
                        .signInWithEmailAndPassword(
                          email: emailControlar.text,
                          password: passwordControlar.text,
                        );
                    if (mUser.user != null) {
                      SharedPreferences prefs = await SharedPreferences.getInstance();
                      prefs.setString("uid", mUser.user!.uid);

                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Login Successfully")));

                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => HomePage()),
                      );
                    }
                  } on FirebaseAuthException catch (e) {
                    if (e.code == 'user-not-found') {
                      print('No user found for that email.');
                    } else if (e.code == 'wrong-password') {
                      print('Wrong password provided for that user.');
                    } else {
                      print("${e.code} : ${e.message}");
                    }
                  } catch (e) {
                    print(e);
                  }
                },
                child: Text("Login"),
              ),
              SizedBox(height: 20),
              InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => SingupPage()),
                  );
                },
                child: Text(
                  "Don't have an account? Sign Up",
                  style: TextStyle(color: Colors.blue),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Widget _snTextField({
  required String hint,
  required TextEditingController Controlar,
  required String lable,
  required Icon icon,
  bool obscureText = false,
}) {
  return TextField(
    obscureText: obscureText,
    controller: Controlar,
    decoration: InputDecoration(
      hintText: hint,
      labelText: lable,
      icon: icon,
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(11),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(11),
        borderSide: BorderSide(width: 2, color: Colors.red),
      ),
    ),
  );
}
