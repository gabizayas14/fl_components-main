import 'package:flutter/material.dart';

class AlertScreen extends StatelessWidget {
   
  const AlertScreen({Key? key}) : super(key: key);

  void displaydialog(BuildContext context) {
    showDialog(
      barrierDismissible: true,
      context: context,
      builder: (context){
        return AlertDialog(
          title: Text('Alertaaa!!!'),
          content: Text('Este es el contenido del mensaje de alerta'),
        );
      },
    );
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ElevatedButton(
          onPressed: displaydialog,
          child: Text('Mostrar alerta', style: TextStyle(color: Colors.white),)
        )
      ),

      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.close),
        onPressed: () => Navigator.pop(context)
      ),
    );
  }
}