import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:my_first_app/config/config.dart';
import 'package:my_first_app/config/internal_config.dart';
import 'package:my_first_app/model/request/customer_register_post_req.dart';

import 'login.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  String text = 'หากมีบัญชีอยู่แล้ว?';
  String url = '';

  @override
  void initState() {
    super.initState();
    Configuration.getConfig().then((config) {
      url = config['apiEndpoint'];
    });
  }

  TextEditingController fullnameCtl = TextEditingController();
  TextEditingController phoneCtl = TextEditingController();
  TextEditingController emailCtl = TextEditingController();
  TextEditingController imageCtl = TextEditingController();
  TextEditingController passwordCtl = TextEditingController();
  TextEditingController confirmPasswordCtl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    void login() {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const LoginPage()),
      );
    }

    void register() async {
      if (passwordCtl.text != confirmPasswordCtl.text) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('รหัสผ่านไม่ตรงกัน')));
        return;
      }
      CustomerRegisterPostRequest req = CustomerRegisterPostRequest(
        fullname: fullnameCtl.text,
        phone: phoneCtl.text,
        email: emailCtl.text,
        image: imageCtl.text,
        password: passwordCtl.text,
      );
      http
          .post(
            Uri.parse("$API_ENDPOINT/customers"),
            headers: {"Content-Type": "application/json; charset=utf-8"},
            body: customerRegisterPostRequestToJson(req),
          )
          .then((value) {
            log(value.body);
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const LoginPage()),
            );
          })
          .catchError((error) {
            log("❌ Error: $error");
          });
    }

    return Scaffold(
      appBar: AppBar(title: const Text('ลงทะเบียนสมาชิกใหม่')),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.fromLTRB(10, 20, 0, 0),
                child: Text("ชื่อ-สกุล", style: TextStyle(fontSize: 15)),
              ),
              Padding(
                padding: EdgeInsets.all(8.0),
                child: TextField(
                  controller: fullnameCtl,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderSide: BorderSide(width: 1),
                    ),
                  ),
                ),
              ),

              Padding(
                padding: EdgeInsets.fromLTRB(10, 20, 0, 0),
                child: Text("หมายเลขโทรศัพท์", style: TextStyle(fontSize: 15)),
              ),
              Padding(
                padding: EdgeInsets.all(8.0),
                child: TextField(
                  controller: phoneCtl,
                  keyboardType: TextInputType.phone,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderSide: BorderSide(width: 1),
                    ),
                  ),
                ),
              ),

              Padding(
                padding: EdgeInsets.fromLTRB(10, 20, 0, 0),
                child: Text("อีเมล", style: TextStyle(fontSize: 15)),
              ),
              Padding(
                padding: EdgeInsets.all(8.0),
                child: TextField(
                  controller: emailCtl,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderSide: BorderSide(width: 1),
                    ),
                  ),
                ),
              ),

              Padding(
                padding: EdgeInsets.fromLTRB(10, 20, 0, 0),
                child: Text("รหัสผ่าน", style: TextStyle(fontSize: 15)),
              ),
              Padding(
                padding: EdgeInsets.all(8.0),
                child: TextField(
                  controller: passwordCtl,
                  obscureText: true,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderSide: BorderSide(width: 1),
                    ),
                  ),
                ),
              ),

              Padding(
                padding: EdgeInsets.fromLTRB(10, 20, 0, 0),
                child: Text("ยืนยันรหัสผ่าน", style: TextStyle(fontSize: 15)),
              ),
              Padding(
                padding: EdgeInsets.all(8.0),
                child: TextField(
                  controller: confirmPasswordCtl,
                  obscureText: true,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderSide: BorderSide(width: 1),
                    ),
                  ),
                ),
              ),

              Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Padding(
                        padding: EdgeInsets.all(8.0),
                        child: FilledButton(
                          onPressed: register,
                          child: Text('สมัครสมาชิก'),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(text, style: const TextStyle(fontSize: 15)),
                      Padding(
                        padding: EdgeInsets.all(8.0),
                        child: TextButton(
                          onPressed: login,
                          child: Text('เข้าสู่ระบบ'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
