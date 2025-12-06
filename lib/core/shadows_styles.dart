import 'package:flutter/material.dart';
import 'package:imc_calculator/core/app_colors.dart';

class ShadowsStyles {
  static const BoxShadow shadowComponent = BoxShadow(
    color: AppColors.backgroundComponent,
    blurRadius: 12,
    blurStyle: BlurStyle.normal,
    spreadRadius: 3,
  );
}
