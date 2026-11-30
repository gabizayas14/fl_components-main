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
          CustomCardTipo2(imageURL: 'https://media.gettyimages.com/id/573817693/es/foto/beauceron-with-cropped-ears.jpg',),
          CustomCardTipo2(imageURL: 'https://media.gettyimages.com/id/661855288/es/foto/lindo-cachorro-de-perro-pinscher-miniatura.jpg',),
          CustomCardTipo2(imageURL: 'https://media.istockphoto.com/id/823759312/es/foto/delgado-galgo-sentado-aislado-en-blanco.jpg',),
          CustomCardTipo2(imageURL: 'https://media.istockphoto.com/id/157333376/es/foto/retrato-de-un-galgo-italiano.jpg',),
         ],
      ),
    );
  }
}