import 'package:dropit/core/components/custom_text_field.dart';
import 'package:flutter/material.dart';

class UserDataRecollectionSection extends StatefulWidget {
  const new({super.key});

  @override
  State<UserDataRecollectionSection> createState() =>
      _UserDataRecollectionSectionState();
}

class _UserDataRecollectionSectionState
    extends State<UserDataRecollectionSection> {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          spacing: 30,
          children: [
            Text(
              'Crearemos tu perfil de usuario',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            CustomTextField(
              label: "Cigarrillos al día",
              keyboardType: TextInputType.number,
            ),
            CustomTextField(
              label: "Precio por paquete",
              keyboardType: TextInputType.number,
            ),
            CustomTextField(
              label: "Cantidad de cigarrillos por paquete",
              keyboardType: TextInputType.number,
            ),
            CustomTextField(
              label: "Minutos para fumar el primer cigarrillo",
              keyboardType: TextInputType.number,
            ),
          ],
        ),
        Column(
          children: [
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Theme.of(context).colorScheme.primary,
                ),
                onPressed: () {
                  print("Hello");
                },
                child: Text("Guardar", style: TextStyle(color: Colors.white)),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
