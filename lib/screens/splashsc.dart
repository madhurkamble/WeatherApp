import 'package:flutter/material.dart';
import 'package:weather_app/screens/mainsc.dart';

class Splashsc extends StatefulWidget {
  const Splashsc({super.key});

  @override
  State<Splashsc> createState() => _SplashscState();
}

class _SplashscState extends State<Splashsc> {
  loadnextpage() async {
    await Future.delayed(Duration(seconds: 2), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => Mainsc()),
      );
    });
  }

  @override
  void initState() {
    super.initState();
    loadnextpage();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Spacer(),
            Image.asset("assets/images/logo.png", height: 200),
            // Image.network(
            //   "https://imgs.search.brave.com/_TMuU5awwmn_eQTmpmi4UyzQZJ6yG4jMMC6vAsN03fc/rs:fit:500:0:1:0/g:ce/aHR0cHM6Ly9tZWRp/YS5nZXR0eWltYWdl/cy5jb20vaWQvNDgx/MTIyNzc5L3ZlY3Rv/ci93ZWF0aGVyLWZv/cmVjYXN0LmpwZz9z/PTYxMng2MTImdz0w/Jms9MjAmYz1MdEhs/WWlxanJYV3NiQXNB/R2dGM1M4N0dScS1i/VVlWc1ZVV0RUenFr/Tzc0PQ",
            // ),
            Text(
              "Weather App",
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
            ),
            Spacer(),
            Text("Developed By...", style: TextStyle(fontSize: 18)),
            Text(
              "Madhur",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
