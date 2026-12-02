import 'package:flutter/material.dart';

class InputsScreen extends StatelessWidget {
   
  const InputsScreen({Key? key}) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Formularios: Inputs'),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Column(
          children: [
            TextFormField(
              autofocus: true,
              textCapitalization: TextCapitalization.words,
              onChanged: (value) {
                print(value);
              },
              validator: (value) {
                if (value!.length < 3) 
                return 'Mínimo 3 caracteres';
              },
              autovalidateMode: AutovalidateMode.onUserInteraction,
              decoration: InputDecoration(
                labelText: 'Nombre',
                hintText: 'Nombre del usuario',
                helperText: 'Solo es el nombre',
                suffixIcon: Icon(Icons.people_outlined),
                icon: Icon(Icons.person_outlined),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(10),
                    topRight: Radius.circular(10)
                  )
                )
              ),
            ),
            SizedBox(height: 30),
            TextFormField(
              decoration: InputDecoration(
                labelText: 'Apellido',
                hintText: 'Apellido del usuario',
                helperText: 'Solo es el apellido',
                suffixIcon: Icon(Icons.people_outlined),
                icon: Icon(Icons.person_outlined),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(10),
                    topRight: Radius.circular(10)
                  )
                )
              ),
            ),
          ],
        ),
      ),
    );
  }
}