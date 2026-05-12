import 'package:flutter/material.dart';
import 'planet_detail.dart';
import 'planet_list.dart';

void main() {
  runApp(SolarSystemApp());
}

class SolarSystemApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Our Solar System',
      theme: ThemeData(
        primarySwatch: Colors.blueGrey,
      ),
      home: PlanetListScreen(),
    );
  }
}

class PlanetListScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Our Solar System'),
      ),
      body: ListView.builder(
        itemCount: planets.length,
        itemBuilder: (context, index) {
          return Card(
            margin: EdgeInsets.all(10),
            child: ListTile(
              leading: Image.asset(
                planets[index]['image'],
                width: 50,
                height: 50,
                fit: BoxFit.cover,
              ),
              title: Text(
                planets[index]['name'],
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              trailing: Icon(Icons.arrow_forward),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => PlanetDetailScreen(
                      name: planets[index]['name'],
                      image: planets[index]['image'],
                      description: planets[index]['description'],
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}