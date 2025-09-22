import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_notes/ui_page/home_page.dart';
import 'package:firebase_notes/ui_page/login_page/ligin_page.dart';
import 'package:flutter/material.dart';

class SingupPage extends StatelessWidget {
  const SingupPage({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController nameController = TextEditingController();
    TextEditingController emailController = TextEditingController();
    TextEditingController genderController = TextEditingController();
    TextEditingController phoneController = TextEditingController();
    TextEditingController passwordController = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: Text("Sign Up")),
      body: Container(
        width: double.infinity,
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: SingleChildScrollView(
            child: Column(
              children: [
                _snTextField(
                  hint: "Name",
                  Controlar: nameController,
                  lable: "Name",
                  icon: Icon(Icons.person),
                ),
                SizedBox(height: 20),
                _snTextField(
                  hint: "Email",
                  Controlar: emailController,
                  lable: "Email",
                  icon: Icon(Icons.email),
                ),
                SizedBox(height: 20),
                _snTextField(
                  hint: "Gender",
                  Controlar: genderController,
                  lable: "Gender",
                  icon: Icon(Icons.person),
                ),
                SizedBox(height: 20),
                _snTextField(
                  hint: "Phone",
                  Controlar: phoneController,
                  lable: "Phone",
                  icon: Icon(Icons.phone),
                ),
                SizedBox(height: 20),
                _snTextField(
                  hint: "Password",
                  Controlar: passwordController,
                  lable: "Password",
                  icon: Icon(Icons.lock),
                  obscureText: true,
                ),
                SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () async  {
                    // Sign Up logic
                    try {
                      UserCredential mUser = await FirebaseAuth.instance.createUserWithEmailAndPassword(
                        email: emailController.text,
                        password: passwordController.text,
                      );

                      if(mUser.user!=null){
                        FirebaseFirestore.instance.collection("users ").doc(mUser.user!.uid).set({
                          "name": nameController.text,
                          "email": emailController.text,
                          "gender": genderController.text,
                          "phone": phoneController.text,
                          "password": passwordController.text,
                          "created_at" : DateTime.now().millisecondsSinceEpoch.toString()
                        });
                        Navigator.pop(context);
                      }

                    } on FirebaseAuthException catch(e){
                      if (e.code == 'weak-password') {
                        print('The password provided is too weak.');
                      } else if (e.code == 'email-already-in-use') {
                        print('The account already exists for that email.');
                      }
                    } catch (e){}

                  },
                  child: Text("Sign Up"),
                ),
              ],
            ),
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
