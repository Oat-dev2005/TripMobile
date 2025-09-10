//import 'package:async_dart/async_dart.dart' as async_dart;

import 'package:http/http.dart' as http;

void main(List<String> arguments) async {
  print('AAA');

  /* var res = */
  await http
      .get(Uri.parse('http://202.28.34.197/tripbooking/trip/15'))
      .then((value) => print(value.body));
  //print(res.body);
  print('CCC');
}

Future<void> testAsync() {
  return Future.delayed(const Duration(seconds: 2), () => print("BBB"));
}

/* import 'package:http/http.dart' as http;

void main(List<String> arguments) async {
  print('AAA');
  var value = await http.get(
    Uri.parse('http://202.28.34.197/tripbooking/trip'),
  );
  print(value.body);
  print('CCC');
}

Future<void> testAsync() {
  return Future.delayed(const Duration(seconds: 2), () => print("BBB"));
} */

/* void main(List<String> arguments) {
  print('AAA');
  testAsync().then((value) {
    print("DDD");
  });
  print('CCC');
}

Future<void> testAsync() {
  return Future.delayed(const Duration(seconds: 2), () => print("BBB"));
} */

/* void main(List<String> arguments) async {
  print('AAA');
  await testAsync();
  print('CCC');
}

Future<void> testAsync() {
  return Future.delayed(const Duration(seconds: 2), () => print("BBB"));
}
 */
