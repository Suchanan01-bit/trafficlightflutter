import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Traffic Light Animation',
      home: TrafficLightScreen(),
    );
  }
}


enum LightState { red, yellow, green }

class TrafficLightScreen extends StatefulWidget {
  const TrafficLightScreen({super.key});

  @override
  State<TrafficLightScreen> createState() => _TrafficLightScreenState();
}

class _TrafficLightScreenState extends State<TrafficLightScreen> {
  LightState _currentState = LightState.red; 

 
  static const double _lightOn = 1.0;
  static const double _lightOff = 0.3;
  static const Duration _animationDuration = Duration(milliseconds: 500);

  void _changeLight() {
    setState(() {
      switch (_currentState) {
        case LightState.red:
          _currentState = LightState.yellow; 
          break;
        case LightState.yellow:
          _currentState = LightState.green; 
          break;
        case LightState.green:
          _currentState = LightState.red; 
          break;
      }
    });
  }


  Widget _buildLightBulb(Color color, double opacity) {
    
    return AnimatedOpacity(
      opacity: opacity,
      duration: _animationDuration,
      child: Container(
        width: 80,
        height: 80,
        margin: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(opacity > _lightOff ? 0.8 : 0.2),
              blurRadius: 10.0,
              spreadRadius: 2.0,
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Traffic Light Animation'),
        backgroundColor: Colors.blueGrey,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            // ไฟแดง
            _buildLightBulb(
              Colors.red,
              _currentState == LightState.red ? _lightOn : _lightOff,
            ),
            
            _buildLightBulb(
              Colors.yellow,
              _currentState == LightState.yellow ? _lightOn : _lightOff,
            ),
            
            _buildLightBulb(
              Colors.green,
              _currentState == LightState.green ? _lightOn : _lightOff,
            ),
            
            const SizedBox(height: 50),
            
            
            ElevatedButton(
              onPressed: _changeLight,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
              ),
              child: const Text(
                'เปลี่ยนไฟ',
                style: TextStyle(fontSize: 18),
              ),
            ),
          ],
        ),
      ),
    );
  }
}