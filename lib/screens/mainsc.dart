import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

double temp = 0;

String weatherIcon = "c01d";

double windspeed = 0;

double aqi = 0;

String weatherText = "";

int uvIndex = 0;

String winddir = "";

bool isloading = true;

String weathericon12 = "c02d";

String timest = "";

double temp12 = 00;

String urlst = "";

String Moredetails = "";
List<Map<String, dynamic>> data6days = [];
List<Map<String, dynamic>> data12h = [];

class Mainsc extends StatefulWidget {
  Mainsc({super.key});

  @override
  State<Mainsc> createState() => _MainscState();
}

class _MainscState extends State<Mainsc> {
  String apiKey = "254154f3dc2d41d39ce1a24baf88f4ec";

  Future<void> fetchCurrentCond() async {
    try {
      final url =
          'https://api.weatherbit.io/v2.0/current?city=Pune&key=$apiKey&units=M';

      final res = await http.get(Uri.parse(url));
      final json = jsonDecode(res.body);
      final weather = json['data'][0];

      setState(() {
        temp = weather['temp'].toDouble();
        aqi = weather['aqi'].toDouble();
        windspeed = weather['wind_spd'].toDouble();
        weatherText = weather['weather']['description'];
        weatherIcon = weather['weather']['icon'];
        uvIndex = weather['uv'];
        winddir = weather['wind_dir_full'];
        urlst = weather['moreDetails'];

        isloading = false;
      });

      fetch12hrsdata();
      fetch6daysdata();
    } catch (e) {
      setState(() {
        isloading = false;
      });
      debugPrint("Error: $e");
    }
  }

  fetch12hrsdata() async {
    final url =
        'https://api.weatherbit.io/v2.0/forecast/hourly?city=Pune&key=$apiKey&hours=12';

    final res = await http.get(Uri.parse(url));
    final decoded = jsonDecode(res.body);

    data12h.clear();

    final List list = decoded["data"];

    for (var map in list) {
      data12h.add({
        "wi": map["weather"]["icon"],
        "time": map["datetime"],
        "temp": map["temp"],
      });
    }

    setState(() {});
  }

  fetch6daysdata() async {
    final url =
        'https://api.weatherbit.io/v2.0/forecast/daily?city=Pune&country=IN&days=6&key=$apiKey';
    final res = await http.get(Uri.parse(url));
    final decoded = jsonDecode(res.body);

    data6days.clear();

    final List list = decoded["data"];

    for (var map in list) {
      data6days.add({
        "wi": map["weather"]["icon"],
        "date": map["valid_date"],
        "temp6day": map["temp"],
      });
    }

    setState(() {});
  }

  Future<void> _launchUrl(String urlst) async {
    if (!await launchUrl(Uri.parse(urlst))) {
      throw Exception('Could not launch $urlst');
    }
  }

  @override
  void initState() {
    super.initState();
    fetchCurrentCond();
    fetch12hrsdata();
    fetch6daysdata();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: isloading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 100),
                Padding(
                  padding: const EdgeInsets.only(left: 10.0),
                  child: Text(
                    "Pune,Maharashtra",
                    style: TextStyle(fontSize: 27, fontWeight: FontWeight.bold),
                  ),
                ),
                Container(
                  margin: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Color.fromARGB(255, 243, 239, 232),
                    border: Border.all(color: Colors.grey, width: 1.5),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 2.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Now", style: TextStyle(fontSize: 13)),
                            Row(
                              children: [
                                Text(
                                  temp.toString(),
                                  style: TextStyle(
                                    fontSize: 50,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                SizedBox(width: 5),
                                Image.network(
                                  "https://cdn.weatherbit.io/static/img/icons/$weatherIcon.png",
                                ),
                              ],
                            ),
                            Text("AQI: $aqi"),
                          ],
                        ),
                      ),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              weatherText,
                              style: TextStyle(fontSize: 21),
                              textAlign: TextAlign.end,
                            ),
                            Text(winddir),
                            Text("Wind: $windspeed m/s"),
                            Text("UV Index: $uvIndex"),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                Container(
                  margin: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Color.fromARGB(255, 243, 239, 232),
                    border: Border.all(color: Colors.grey, width: 1.5),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Next 12 Hours",
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 20),
                      SizedBox(
                        height: 100,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: data12h.length,
                          itemBuilder: (context, index) {
                            return Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 2,
                              ),
                              child: Column(
                                children: [
                                  Text(data12h[index]["time"].toString()),
                                  SizedBox(height: 10),
                                  if (data12h[index]["wi"] != null)
                                    Image.network(
                                      "https://cdn.weatherbit.io/static/img/icons/${data12h[index]["wi"].toString().padLeft(2, "0")}.png",
                                      width: 30,
                                    )
                                  else
                                    Icon(Icons.cloud),
                                  SizedBox(height: 10),
                                  Text(
                                    data12h[index]["temp"].toString(),
                                    style: TextStyle(fontSize: 16),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),

                Container(
                  margin: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Color.fromARGB(255, 243, 239, 232),
                    border: Border.all(color: Colors.grey, width: 1.5),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 2,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Next 5 Days",
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: 20),
                        SizedBox(
                          height: 100,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,

                            itemCount: 5,
                            itemBuilder: (context, index) {
                              SizedBox(width: 5);
                              return Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8.0,
                                  vertical: 2,
                                ),
                                child: Column(
                                  children: [
                                    Text(
                                      data6days[index]["date"].toString(),
                                      style: TextStyle(fontSize: 15),
                                    ),
                                    SizedBox(height: 10),
                                    if (data12h[index]["wi"] != null)
                                      Image.network(
                                        "https://cdn.weatherbit.io/static/img/icons/${data6days[index]["wi"].toString().padLeft(2, "0")}.png",
                                        width: 30,
                                      )
                                    else
                                      Icon(Icons.cloud),
                                    SizedBox(height: 10),
                                    Text(
                                      data6days[index]["temp6day"].toString(),
                                      style: TextStyle(fontSize: 15),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    ElevatedButton(
                      onPressed: () {
                        _launchUrl("https://www.weatherbit.io/");
                      },
                      child: Text("Weatherbit"),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        _launchUrl(
                          "https://api.weatherbit.io/v2.0/current?city=Pune&key=ce9120eedf93441a9371e3a837c1d0b8&units=M",
                        );
                      },
                      child: Text("More Details"),
                    ),
                  ],
                ),
              ],
            ),
    );
  }
}
