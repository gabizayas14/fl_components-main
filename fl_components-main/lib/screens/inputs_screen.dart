import 'package:flutter/material.dart';
import 'package:fl_components/widgets/widgets.dart';

class InputsScreen extends StatelessWidget {
   
  const InputsScreen({Key? key}) : super(key: key);
  
  @override
  Widget build(BuildContext context) {

    final myFormKey = GlobalKey<FormState>();

    final Map<String, String> formValues = {
      'Nombre': 'Jason',
      'Apellido' : 'Duval',
      'Correo'     : 'jason.duval@example.com',
      'Contraseña' : 'ilovelucia',
      'role'  : 'Usuario'
    };

    return Scaffold(
      appBar: AppBar(
        title: Text('Formularios: Inputs'),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Form(
          key: myFormKey,
          child: Column(
            children: [
              CustomTextFormField(
                labelText: 'Nombre',
                hintText: 'Nombre del usuario',
                suffixIcon: Icons.people_outlined,
                icon: Icons.person_outlined, 
                formProperty: 'Nombre', 
                formValues: formValues,
              ),
              SizedBox(height: 30),
          
              CustomTextFormField(
                labelText: 'Apellido',
                hintText: 'Apellido del usuario',
                suffixIcon: Icons.people_outlined,
                icon: Icons.person_outline,
                formProperty: 'Apellido', 
                formValues: formValues,
              ),
              SizedBox(height: 30),
          
              CustomTextFormField(
                labelText: 'Correo',
                hintText: 'Correo del usuario',
                suffixIcon: Icons.alternate_email_outlined,
                icon: Icons.email_outlined,
                keyboardType: TextInputType.emailAddress,
                formProperty: 'Correo', 
                formValues: formValues,
              ),
              SizedBox(height: 30),
          
              CustomTextFormField(
                labelText: 'Contraseña',
                hintText: 'Contraseña del usuario',
                suffixIcon: Icons.lock_outline,
                icon: Icons.lock_outline,
                keyboardType: TextInputType.visiblePassword,
                obscureText: true,
                formProperty: 'Contraseña', 
                formValues: formValues,
              ),
              SizedBox(height: 30),
              DropdownButtonFormField<String>(
                initialValue: 'usuario',
                items: [
                  DropdownMenuItem(child: Text('Usuario'), value: 'usuario'),
                  DropdownMenuItem(child: Text('Editor'), value: 'editor'),
                  DropdownMenuItem(child: Text('Programador'), value: 'programador'),
                  DropdownMenuItem(child: Text('Admin'), value: 'admin'),
                ],
                onChanged: (value) {
                  print(value);
                  formValues['role'] = value ?? 'usuario';
                },
              ),

              SizedBox(height: 50),
              ElevatedButton(
                onPressed: () {

                  FocusScope.of(context).requestFocus(FocusNode());
                  
                  if (!myFormKey.currentState!.validate()) {
                    print('Formulario no válido');
                    return;
                  }
                  print(formValues);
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