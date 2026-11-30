import 'package:fl_components/theme/app_theme.dart';
import 'package:fl_components/widgets/widgets.dart';
import 'package:flutter/material.dart';

class CardScreen extends StatelessWidget {
   
  const CardScreen({Key? key}) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
        title: Text('Tarjetas (cards)'), 
      ),
      body: ListView(
        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 20),
         children: [
          CustomCardTipo1(),
          SizedBox(height: 10,),
          CustomCardTipo2(nombre: 'Jack Russel Terrier', imageURL: 'https://content.elmueble.com/medio/2023/07/17/perro-jack-russell-terrier_00000000_eed645f2_230717142228_1000x1500.jpg',),
          SizedBox(height: 10,),
          CustomCardTipo2(nombre: 'Boston Terrier', imageURL: 'https://content.elmueble.com/medio/2025/01/29/boston-terrier_c5bee00e_1831176667_250129103751_1000x1334.webp',),
          SizedBox(height: 10,),
          CustomCardTipo2(nombre: 'Pekinés', imageURL: 'https://content.elmueble.com/medio/2023/11/07/perro-pekines_b1d45f9f_231107142930_1000x665.jpg',),
          SizedBox(height: 10,),
          CustomCardTipo2(nombre: 'Pomerania', imageURL: 'https://content.elmueble.com/medio/2023/03/29/un-perro-de-la-raza-pomerania_00000000_bf6fd9e2_230329114910_1000x1500.jpg',),
          SizedBox(height: 10,),
          CustomCardTipo2(nombre: 'Rat Terrier', imageURL: 'https://content.elmueble.com/medio/2024/01/11/rat-terrier_342f336c_240111130918_1000x784.jpg',),
          SizedBox(height: 10,),
         ],
      ),
    );
  }
}