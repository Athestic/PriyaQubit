import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'Helper/UIHelper.dart';
import 'Homepage.dart';
import 'package:firebase_auth/firebase_auth.dart';
class SignupPage extends StatefulWidget {
  @override
  _SignupPageState createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final TextEditingController _emailcontroller = TextEditingController();
  final TextEditingController _passwordcontroller = TextEditingController();


  Future<void> signup(BuildContext context, String email, String password) async {
    if (email.isEmpty || password.isEmpty) {
      Uihelper.CustomAlert(context, "Please enter all required fields");
      return;
    }

    try {
      // Create a new user with Firebase Authentication
      UserCredential userCredential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: email, password: password);

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => Homepage()),
      );
    } on FirebaseAuthException catch (ex) {
      String message;
      switch (ex.code) {
        case 'email-already-in-use':
          message = "This email is already in use.";
          break;
        case 'invalid-email':
          message = "The email address is invalid.";
          break;
        case 'weak-password':
          message = "The password is too weak.";
          break;
        default:
          message = "Error: ${ex.message}";
      }
      Uihelper.CustomAlert(context, message);
    } catch (e) {
      Uihelper.CustomAlert(context, "Something went wrong. Please try again.");
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Signup")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Uihelper.CustomTexField(
                _emailcontroller, "Email", Icons.mail, false),
            Uihelper.CustomTexField(
                _passwordcontroller, "Password", Icons.password, true),
            SizedBox(height: 20),
            Uihelper.CustomButton(() {
              signup(context,_emailcontroller.text, _passwordcontroller.text);
            }, "Sign Up"),
          ],
        ),
      ),
    );
  }
}



