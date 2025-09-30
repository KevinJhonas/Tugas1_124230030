import 'dart:developer';
import 'homepage.dart';

import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final usernameC = TextEditingController();
  final passC = TextEditingController();
  bool isLoginSuccess = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Login Page'), centerTitle: true),
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [_usernameField(), _passField(), _btnLogin(context)],
        ),
      ),
    );
  }

  Widget _usernameField() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: TextFormField(
        controller: usernameC, //agar bisa diambil valuenya
        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        decoration: InputDecoration(
          hintText: "Username. . .",
          hintStyle: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(10)),
          ),
          fillColor: Colors.blueGrey,
          filled: true,
        ),
      ),
    );
  }

  Widget _passField() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: TextFormField(
        controller: passC, //agar bisa diambil valuenya
        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        obscureText: true,
        decoration: InputDecoration(
          hintText: "Password. . .",
          hintStyle: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(10)),
          ),
          fillColor: Colors.blueGrey,
          filled: true,
        ),
      ),
    );
  }

  Widget _btnLogin(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      width: MediaQuery.of(context).size.width,
      child: ElevatedButton(
        onPressed: () {
          _login(context);
          log(
            "LOGINNN",
          ); //ada underline biru karena dia ga nyaranin pake print, tapi pakai log
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: (isLoginSuccess)
              ? Colors.grey
              : Colors.red, //tanda ? artinya maka
          foregroundColor: Colors.white,
        ),
        child: Text("LOGIN", style: TextStyle(fontWeight: FontWeight.bold)),
      ),
    );
  }

  void _login(BuildContext context) {
    log("LOGINNN");
    String username, password;
    String text = "";
    username = usernameC.text.trim(); //trim untuk menghilangkan spasi
    password = passC.text.trim();
    log("username: $username");
    log("password: $password");

    if (username == "asep" && password == "123") {
      // login berhasil
      setState(() {
        text = "Berhasil Login";
        isLoginSuccess = true;
      });

      //minta tolong mau ke dashboard
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) {
            return HomePage(username: username);
          },
        ),
      );

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(text), backgroundColor: Colors.green),
      );
    } else {
      // login gagal
      setState(() {
        text = "Login Gagal";
        isLoginSuccess = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(text), backgroundColor: Colors.red),
      );
    }

    SnackBar snackBar = SnackBar(
      //popup bawah buat login berhasil/gagal
      content: Text(text),
      backgroundColor: (isLoginSuccess) ? Colors.green : Colors.red,
    );
    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }
}
