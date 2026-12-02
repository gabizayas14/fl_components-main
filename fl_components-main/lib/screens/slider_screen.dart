import 'package:flutter/material.dart';

class SliderScreen extends StatefulWidget {
   
  const SliderScreen({Key? key}) : super(key: key);
  
  @override
  State<SliderScreen> createState() => _SliderScreenState();
}

class _SliderScreenState extends State<SliderScreen> {
  double _sliderValue = 100;

  bool _sliderEnabled = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('SliderScreen'),
      ),
      body: Column(
        children: [
          Slider(
            value: _sliderValue,
            min: 0,
            max: 100,
            onChanged: _sliderEnabled ? (value) {
              setState(() {
                _sliderValue = value;
                print(_sliderValue);
              });
            }
            : null
          ),

          /*Checkbox(
            value: _sliderEnabled,
            onChanged: (value) {
              _sliderEnabled = value ?? true;
              setState(() {
                
              });
            },
          ),*/

          Switch(
            value: _sliderEnabled,
            onChanged: (value) {
              _sliderEnabled = value;
              setState(() {
                
              });
            },
          )
        ],
      ),
    );
  }
}