import 'dart:ffi';
import 'dart:math';

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: const Color.fromARGB(255, 0, 0, 255)),
      ),
      home: const MyHomePage(title: 'PENGHITUNG VOLUME BANGUN 183'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyCalculatorState();
}

class _MyCalculatorState  extends State<MyHomePage> {
  // Controller
  final _cubeValueController = TextEditingController();
  final _cylinderValueControllerh = TextEditingController();
  final _cylinderValueControllerr = TextEditingController();
  final _sphereValueController = TextEditingController();
  
  // ID untuk form
  final _cube = GlobalKey<FormState>();
  final _cylinder = GlobalKey<FormState>();
  final _sphere = GlobalKey<FormState>();

  // Kubus
  double _cubeSide = 0;
  double _cubeVolume = 0;

  // Tabung
  double _cylinderRadius = 0;
  double _cylinderHeight = 0;
  double _cylinderVolume = 0;

  // Bola
  double _sphereRadius = 0;
  double _sphereVolume = 0;

  void _calculateCube() {
    if (_cube.currentState!.validate()) {
      _cube.currentState!.save();
      setState(() {
        _cubeVolume = _cubeSide * 4;
      }); 
    }
  }

  void _calculateCylinder() {
    if (_cylinder.currentState!.validate()) {
      _cylinder.currentState!.save();
      setState(() {
        _cylinderVolume = pi * pow(_cylinderRadius, 2) * _cylinderHeight;
      });
    }
  }

  void _calculateSphere() {
    if (_sphere.currentState!.validate()) {
      _sphere.currentState!.save();
      setState(() {
        _sphereVolume = (4/3)* pi * pow(_sphereRadius, 3);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              spacing: 16,
              children: [
                SizedBox(
                  width: MediaQuery.of(context).size.width * 0.4,
                  height: MediaQuery.of(context).size.height * 0.1,
                  child: Image.asset('images/cube.webp'),
                ),
                Expanded(
                child: Form(
                  key: _cube,
                  child: Column(
                    mainAxisAlignment: .center,
                    children: <Widget>[
                      Row(
                        spacing: 16,
                        children: [
                          Text("s",
                            style: TextStyle(
                              fontFamily: 'Georgia',
                              fontSize: 24,
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                          Expanded(
                            child: TextFormField(
                              controller: _cubeValueController,
                              keyboardType: TextInputType.number,
                              validator: (value) {
                                if (double.tryParse(value!) == null) {
                                  return "Nilai input tidak valid!";
                                }
                                return null;
                              },
                              onSaved: (value) {
                                _cubeSide = double.parse(_cubeValueController.text);
                              },
                            ),
                          )
                        ],
                      ),
                      Row(
                        mainAxisAlignment: .spaceBetween,
                        children: [
                          Text("Volume:"),
                          Text(_cubeVolume.toStringAsFixed(2)),
                          Align(
                            alignment: Alignment.centerRight,
                            child: OutlinedButton(onPressed: _calculateCube, child: const Text("Hitung!")),
                          )
                        ],
                      )
                    ],
                  ),
                )
              ),
            ],
          ),
          Row(
            children: [
            SizedBox(
              width: MediaQuery.of(context).size.width * 0.4,
              height: MediaQuery.of(context).size.height * 0.1,
              child: Image.asset('images/cylinder.png'),
            ),
            Expanded(
              child: Form(
                key: _cylinder,
                child: Column(
                  mainAxisAlignment: .center,
                  children: <Widget>[
                    Row(
                      spacing: 16,
                      children: [
                        Text("r",
                          style: TextStyle(
                            fontFamily: 'Georgia',
                            fontSize: 24,
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                        Expanded(
                          child: TextFormField(
                            controller: _cylinderValueControllerr,
                            keyboardType: TextInputType.number,
                            validator: (value) {
                              if (double.tryParse(value!) == null) {
                                return "Nilai input tidak valid!";
                              }
                              return null;
                            },
                            onSaved: (value) {
                              _cylinderRadius = double.parse(_cylinderValueControllerr.text);
                            },
                          ),
                        )
                      ],
                    ),
                    Row(
                      spacing: 16,
                      children: [
                        Text("h",
                          style: TextStyle(
                            fontFamily: 'Georgia',
                            fontSize: 24,
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                        Expanded(
                          child: TextFormField(
                            controller: _cylinderValueControllerh,
                            keyboardType: TextInputType.number,
                            validator: (value) {
                              if (double.tryParse(value!) == null) {
                                return "Nilai input tidak valid!";
                              }
                              return null;
                            },
                            onSaved: (value) {
                              _cylinderHeight = double.parse(_cylinderValueControllerh.text);
                            },
                          ),
                        )
                      ],
                    ),
                    Row(
                      mainAxisAlignment: .spaceBetween,
                      children: [
                        Text("Volume:"),
                        Text(_cylinderVolume.toStringAsFixed(2)),
                        Align(
                          alignment: Alignment.centerRight,
                          child: OutlinedButton(onPressed: _calculateCylinder, child: const Text("Hitung!")),
                        )
                      ],
                    )
                  ],
                ),
              )
            ),
            ],
          ),
          Row(
            spacing: 16,
            children: [
              SizedBox(
                width: MediaQuery.of(context).size.width * 0.4,
                height: MediaQuery.of(context).size.height * 0.1,
                child: Image.asset('images/sphere.png'),
              ),
              Expanded(
                child: Form(
                  key: _sphere,
                  child: Column(
                    mainAxisAlignment: .center,
                    children: <Widget>[
                      Row(
                        spacing: 16,
                        children: [
                          Text("s",
                            style: TextStyle(
                              fontFamily: 'Georgia',
                              fontSize: 24,
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                          Expanded(
                            child: TextFormField(
                              controller: _sphereValueController,
                              keyboardType: TextInputType.number,
                              validator: (value) {
                                if (double.tryParse(value!) == null) {
                                  return "Nilai input tidak valid!";
                                }
                                return null;
                              },
                              onSaved: (value) {
                                _sphereRadius = double.parse(_sphereValueController.text);
                              },
                            ),
                          )
                        ],
                      ),
                      Row(
                        mainAxisAlignment: .spaceBetween,
                        children: [
                          Text("Volume:"),
                          Text(_sphereVolume.toStringAsFixed(2)),
                          Align(
                            alignment: Alignment.centerRight,
                            child: OutlinedButton(onPressed: _calculateSphere, child: const Text("Hitung!")),
                          )
                        ],
                      )
                    ],
                  ),
                )
              ),
            ],
          ),
        ]
      ),
    );
  }
}
