/*import 'package:flutter/material.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    //return Container();
    return Scaffold(
      appBar: AppBar(title: const Text('Login Page')),
      /*body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Hello World!!!',
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: Colors.red,
              ),
            ),
            Padding(
              padding: EdgeInsets.all(8.0),
              child: TextField(
                decoration: InputDecoration(
                  border: OutlineInputBorder(borderSide: BorderSide(width: 1)),
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {},
              child: const Text('ElevatedButton'),
            ),
            FilledButton(onPressed: () {}, child: const Text('FilledButton')),
            OutlinedButton(
              onPressed: () {},
              child: const Text('OutlinedButton'),
            ),
            TextButton(onPressed: () {}, child: const Text('TextButton')),
            IconButton(onPressed: () {}, icon: const Icon(Icons.file_download)),
            /*Image.network(
              'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT2-TVphB148wg1omRxgqXTMk9lDbLyunCmdw&s',
            ),*/
            Image.asset('assets/images/image.png'),
          ],
        ),
      ),*/
      body: Column(
        // crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Hello World!!!',
            style: TextStyle(
                fontSize: 30, fontWeight: FontWeight.bold, color: Colors.red),
          ),
          const Padding(
            padding: EdgeInsets.all(8.0),
            child: TextField(
                decoration: InputDecoration(
                    border:
                        OutlineInputBorder(borderSide: BorderSide(width: 1)))),
          ),
          Expanded(
            child: ListView(
              children: [
                ElevatedButton(
                    onPressed: () {}, child: const Text('ElevatedButton')),
                FilledButton(
                    onPressed: () {}, child: const Text('FilledButton')),
                OutlinedButton(
                    onPressed: () {}, child: const Text('OutlinedButton')),
                TextButton(onPressed: () {}, child: const Text('TextButton')),
                IconButton(
                    onPressed: () {}, icon: const Icon(Icons.file_download)),
                Image.asset('assets/images/image.png'),
              ],
            ),
          ),
        ],
      ),
      /*body: SizedBox(
        width: MediaQuery.of(context).size.width,
        child: Container(
          color: Colors.amber,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 100,
                width: 100,
                child: Container(color: Colors.blue),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Padding(
                    //padding: const EdgeInsets.all(8.0),
                    //padding: const EdgeInsets.only(top: 20.0, right: 20),
                    //padding: const EdgeInsets.fromLTRB(0, 0, 0, 20),
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: SizedBox(
                      height: 100,
                      width: 100,
                      child: Container(color: Colors.red),
                    ),
                  ),
                  SizedBox(
                    height: 100,
                    width: 100,
                    child: Container(color: Colors.green),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),*/
    );
  }
}*/
//import 'dart:convert';
import 'dart:developer';

import 'package:http/http.dart' as http;

import 'package:flutter/material.dart';
import 'package:my_first_app/config/config.dart';
import 'package:my_first_app/config/internal_config.dart';
import 'package:my_first_app/model/request/customer_login_post_req.dart';
import 'package:my_first_app/model/response/customer_login_post_res.dart';
import 'package:my_first_app/pages/showtrip.dart';
import 'register.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  String text = 'This is my text';
  String url = '';
  @override
  void initState() {
    super.initState();
    Configuration.getConfig().then((config) {
      url = config['apiEndpoint'];
    });
  }

  int number = 0;
  TextEditingController phoneCtl = TextEditingController();
  TextEditingController passwordCtl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    void register() {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const RegisterPage()),
      );
      /*log('This is the register button');
      setState(() {
        text = 'Hello World!!!';
      });*/
    }

    /* void login() {
      log(phoneCtl.text);
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const ShowTripPage()),
      );
      /*setState(() {
        number++;
        text = 'Login time: $number';
      });*/
    } */
    void login() async {
      // var data = {"phone": "0817399999", "password": "1111"};
      CustomerLoginPostRequest req = CustomerLoginPostRequest(
        phone: phoneCtl.text,
        password: passwordCtl.text,
        // phone: "0817399999",
        // password: "1111",
      );

      http
          .post(
            Uri.parse("$API_ENDPOINT/customers/login"),
            headers: {"Content-Type": "application/json; charset=utf-8"},
            body: customerLoginPostRequestToJson(req),
          )
          .then((value) {
            log(value.body);
            CustomerLoginPostResponse customerLoginPostResponse =
                customerLoginPostResponseFromJson(value.body);
            log(customerLoginPostResponse.customer.fullname);
            log(customerLoginPostResponse.customer.email);
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>
                    ShowTripPage(cid: customerLoginPostResponse.customer.idx),
              ),
            );
          })
          .catchError((error) {
            log('Error $error');
          });
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Login Page')),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.asset('assets/images/logo.png'),

              Padding(
                padding: EdgeInsets.fromLTRB(10, 20, 0, 0),
                child: Text("หมายเลขโทรศัพท์", style: TextStyle(fontSize: 15)),
              ),

              Padding(
                padding: EdgeInsets.all(8.0),
                child: TextField(
                  controller: phoneCtl,
                  keyboardType: TextInputType.phone,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(
                      borderSide: BorderSide(width: 1),
                    ),
                  ),
                ),
              ),

              Padding(
                padding: EdgeInsets.fromLTRB(10, 10, 0, 0),
                child: const Text('รหัสผ่าน', style: TextStyle(fontSize: 20)),
              ),

              Padding(
                padding: EdgeInsets.all(8.0),
                child: TextField(
                  controller: passwordCtl,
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
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: EdgeInsets.all(8.0),
                        child: TextButton(
                          onPressed: register,
                          child: Text('ลงทะเบียน'),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.all(8.0),
                        child: FilledButton(
                          onPressed: login,

                          child: Text('เข้าสู่ระบบ'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              //Text(text, style: const TextStyle(fontSize: 20)),
            ],
          ),
        ),
      ),
    );
  }
}
