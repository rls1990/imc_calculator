import 'package:flutter/material.dart';
import 'package:imc_calculator/core/app_colors.dart';
import 'package:imc_calculator/core/text_styles.dart';
import 'package:imc_calculator/utils/router.dart';

class ImcResultScreen extends StatelessWidget {
  final double height;
  final int weight;
  const ImcResultScreen({
    super.key,
    required this.height,
    required this.weight,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: toolBarResult(),
      body: bodyResult(context),
    );
  }

  Padding bodyResult(BuildContext context) {
    double fixedHeight = height / 100;
    double imcResult = weight / (fixedHeight * fixedHeight);
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Tu resultado:",
            style: TextStyle(
              fontSize: 38,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: 32, bottom: 16),
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppColors.backgroundComponent,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Text(
                      getTitleByIMC(imcResult),
                      style: TextStyle(
                        color: getColorByImc(imcResult),
                        fontSize: 30,
                      ),
                    ),
                    Text(
                      imcResult.toStringAsFixed(2),
                      style: TextStyle(color: Colors.white, fontSize: 77),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(18.0),
                      child: Text(
                        "Descripción:\n ${getDescriptionByIMC(imcResult)}",
                        style: TextStyles.bodyText,
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          SizedBox(
            height: 60,
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                //RouterApp.to(context: context,)
                // Navigator.pop(context);
                RouterApp.back(context: context);
              },
              style: ButtonStyle(
                backgroundColor: WidgetStateProperty.all(AppColors.primary),
                shape: WidgetStateProperty.all(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
              child: Text("Finalizar", style: TextStyles.bodyText),
            ),
          ),
        ],
      ),
    );
  }

  AppBar toolBarResult() {
    return AppBar(
      title: Text("Resultado:"),
      backgroundColor: AppColors.primary,
      foregroundColor: Colors.white,
    );
  }

  Color? getColorByImc(double imcResult) {
    return switch (imcResult) {
      < 18.5 => Colors.blue, //IMC Bajo
      < 24.9 => Colors.green, //IMC Normal
      < 29.99 => Colors.orange, //Sobrepeso
      _ => Colors.red, //Obecidad
    };
  }

  String getTitleByIMC(double imcResult) {
    return switch (imcResult) {
      < 18.5 => "Imc Bajo", //IMC Bajo
      < 24.9 => "Imc Normal", //IMC Normal
      < 29.99 => "Imc Sobrepeso", //Sobrepeso
      _ => "Imc Obesidad", //Obesidad
    };
  }

  String getDescriptionByIMC(double imcResult) {
    return switch (imcResult) {
      < 18.5 => "Tu peso está por debajo de lo recomendado.", //IMC Bajo
      < 24.9 => "Tu peso está por debajo de lo saludable.", //IMC Normal
      < 29.99 => "Tienes sobrepeso, cuida tu alimentación.", //Sobrepeso
      _ => "Tienes obesidad, consulta con un especialista.", //Obesidad
    };
  }
}
