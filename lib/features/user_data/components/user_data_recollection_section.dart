import 'package:go_router/go_router.dart';
import 'package:drift/drift.dart' as drift;
import 'package:dropit/app/router_destinations.dart';
import 'package:dropit/core/components/custom_text_field.dart';
import 'package:dropit/database/database.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class UserDataRecollectionSection extends ConsumerStatefulWidget {
  const new({super.key, required this.onNextPressed});

  final VoidCallback onNextPressed;

  @override
  ConsumerState<UserDataRecollectionSection> createState() =>
      _UserDataRecollectionSectionState();
}

class _UserDataRecollectionSectionState
    extends ConsumerState<UserDataRecollectionSection> {
  TextEditingController cigarettesPerDayController = TextEditingController();
  TextEditingController pricePerPackController = TextEditingController();
  TextEditingController cigarettesPerPackController = TextEditingController();
  TextEditingController minutesToFirstCigaretteController =
      TextEditingController();
  @override
  Widget build(BuildContext context) {
    final db = ref.watch(databaseProvider);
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
              controller: cigarettesPerDayController,
              label: "Cigarrillos al día",
              keyboardType: TextInputType.number,
            ),
            CustomTextField(
              controller: pricePerPackController,
              label: "Precio por paquete",
              keyboardType: TextInputType.number,
            ),
            CustomTextField(
              controller: cigarettesPerPackController,
              label: "Cantidad de cigarrillos por paquete",
              keyboardType: TextInputType.number,
            ),
            CustomTextField(
              controller: minutesToFirstCigaretteController,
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
                onPressed: () async {
                  final router = GoRouter.of(context);

                  final cigarettesPerDay = int.tryParse(
                    cigarettesPerDayController.text.trim(),
                  );

                  final pricePerPack = double.tryParse(
                    pricePerPackController.text.trim(),
                  );

                  final cigarettesPerPack = int.tryParse(
                    cigarettesPerPackController.text.trim(),
                  );

                  final firstCigaretteMinutes = int.tryParse(
                    minutesToFirstCigaretteController.text.trim(),
                  );

                  // Check parsing errors
                  if (cigarettesPerDay == null ||
                      pricePerPack == null ||
                      cigarettesPerPack == null ||
                      firstCigaretteMinutes == null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Introduce valores válidos'),
                      ),
                    );

                    return;
                  }

                  try {
                    await db.userProfileDao.insertUserProfile(
                      UserProfileCompanion(
                        cigarettesPerDay: drift.Value(cigarettesPerDay),
                        pricePerPack: drift.Value(pricePerPack),
                        cigarettesPerPack: drift.Value(cigarettesPerPack),
                        firstCigarreteMinutes: drift.Value(
                          firstCigaretteMinutes,
                        ),
                      ),
                    );

                    if (!mounted) return;

                    widget.onNextPressed();
                  } catch (e, stackTrace) {
                    debugPrint('Failed to insert user profile: $e');
                    debugPrintStack(stackTrace: stackTrace);

                    if (!mounted) return;

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('No se pudo guardar el perfil'),
                      ),
                    );
                  }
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
