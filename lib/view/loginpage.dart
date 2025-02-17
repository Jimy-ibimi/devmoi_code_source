import 'package:devmoi/controller/auth.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class Loginpage extends StatefulWidget {
  const Loginpage({super.key});

  @override
  State<Loginpage> createState() => _LoginpageState();
}

class _LoginpageState extends State<Loginpage> {
  final _formkey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final passwordController1 = TextEditingController();
  bool _isloading = false;
  bool _login = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("${_login ? "connexion" : "creation du compte "} "),
        backgroundColor: Colors.blue,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            Form(
                key: _formkey,
                child: Column(
                  children: [
                    TextFormField(
                        controller: emailController,
                        decoration: InputDecoration(
                            border: OutlineInputBorder(),
                            labelText: 'email',
                            prefixIcon: Icon(Icons.email)),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "email obligatoire";
                          } else {
                            return null;
                          }
                        }),
                    SizedBox(
                      height: 20,
                    ),
                    TextFormField(
                      controller: passwordController,
                      obscureText: true,
                      decoration: InputDecoration(
                          border: OutlineInputBorder(),
                          labelText: 'mot de passe',
                          prefixIcon: Icon(Icons.key)),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Mot de passe obligatoire";
                        } else {
                          return null;
                        }
                      },
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    _login
                        ? SizedBox()
                        : TextFormField(
                            controller: passwordController1,
                            obscureText: true,
                            decoration: InputDecoration(
                                border: OutlineInputBorder(),
                                labelText: 'confirmer mot de passe',
                                prefixIcon: Icon(Icons.key)),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "Mot de passe obligatoire";
                              } else if (passwordController.text !=
                                  passwordController1.text) {
                                return "le mot de passe ne corespond pas";
                              } else {
                                return null;
                              }
                            },
                          ),
                    Container(
                      margin: EdgeInsets.all(10),
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _isloading
                            ? null
                            : () async {
                                setState(() {
                                  _isloading = true;
                                });
                                if (_formkey.currentState!.validate()) {
                                  try {
                                    _login
                                        ? await Auth()
                                            .loginWithEmailAndPassword(
                                                emailController.text,
                                                passwordController.text)
                                        : await Auth()
                                            .createUserWithEmailAndPassword(
                                                emailController.text,
                                                passwordController.text);
                                    setState(() {
                                      _isloading = false;
                                    });
                                  } on FirebaseAuthException catch (e) {
                                    ScaffoldMessenger.of(context)
                                        .showSnackBar(SnackBar(
                                      content: Text("${e.message}"),
                                      backgroundColor: Colors.redAccent,
                                      behavior: SnackBarBehavior.floating,
                                      showCloseIcon: true,
                                    ));
                                    setState(() {
                                      _isloading = false;
                                    });
                                  }
                                }
                                setState(() {
                                  _isloading = false;
                                });
                              },
                        child: _isloading
                            ? CircularProgressIndicator()
                            : Text(_login ? "connexion" : "creation"),
                      ),
                    ),
                    TextButton(
                        onPressed: () {
                          setState(() {
                            _login = !_login;
                            emailController.text = "";
                            passwordController.text = "";
                            passwordController1.text = "";
                          });
                        },
                        child: Text(
                            " ${_login ? "creer un" : " se connecter a son "} compte")),
                    SizedBox(
                      width: 20,
                    ),
                    Divider(),
                    Container(
                      width: double.infinity,
                      margin: EdgeInsets.all(10),
                      child: ElevatedButton.icon(
                          onPressed: () {
                            Auth().signWithGoogle();
                          },
                          icon: Image.asset(
                            "asset/img/google.png",
                            width: 30,
                          ),
                          label: Text("Continuer avec google")),
                    )
                  ],
                ))
          ],
        ),
      ),
    );
  }
}
