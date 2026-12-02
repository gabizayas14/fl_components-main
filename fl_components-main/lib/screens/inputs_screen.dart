import 'package:flutter/material.dart';
import 'package:fl_components/widgets/widgets.dart';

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
        child: Form(
          child: Column(
            children: [
              CustomTextFormField(
                labelText: 'Nombre',
                hintText: 'Nombre del usuario',
                suffixIcon: Icons.people_outlined,
                icon: Icons.person_outlined,
              ),
              SizedBox(height: 30),
          
              CustomTextFormField(
                labelText: 'Apellido',
                hintText: 'Apellido del usuario',
                suffixIcon: Icons.people_outlined,
                icon: Icons.person_outline,
              ),
              SizedBox(height: 30),
          
              CustomTextFormField(
                labelText: 'Correo',
                hintText: 'Correo del usuario',
                suffixIcon: Icons.alternate_email_outlined,
                icon: Icons.email_outlined,
                keyboardType: TextInputType.emailAddress,
              ),
              SizedBox(height: 30),
          
              CustomTextFormField(
                labelText: 'Contraseña',
                hintText: 'Contraseña del usuario',
                suffixIcon: Icons.lock_outline,
                icon: Icons.lock_outline,
                keyboardType: TextInputType.visiblePassword,
                obscureText: true,
              ),
              SizedBox(height: 50),
          
              ElevatedButton(
                onPressed: () {
                  
                },
                child: SizedBox(
                  width: double.infinity,
                  child: Center(child: Text('Enviar'))
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}