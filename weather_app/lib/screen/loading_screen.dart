import 'package:flutter/material.dart';
import 'package:http/http.dart';

import 'package:weather_app/services/location.dart';

class LoadingScreen extends StatefulWidget {
  @override
  _LoadingScreenState createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<LoadingScreen> {
  void initState() {
    super.initState();
    getLocationData();
  }

  void getLocationData() async {
    Location location = Location();
    await location.getLocationData();
    print(location.latitude);
    print(location.longitude);
  }

  void getData() async {
    Response response = await get(
      Uri.parse(
        'https://api.openweathermap.org/data/2.5/weather?q=Lahore&appid=4e1d287548d6d3cbdbfa9108754c6118&units=metric',
      ),
    );
    print(response);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            getLocationData();
          },
          child: Text('Get Location'),
        ),
      ),
    );
  }
}
