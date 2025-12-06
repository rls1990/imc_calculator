import 'package:flutter/material.dart';
import 'package:imc_calculator/core/app_colors.dart';
import 'package:imc_calculator/core/shadows_styles.dart';
import 'package:imc_calculator/core/text_styles.dart';

class GenderSelector extends StatefulWidget {
  final String? gender;
  final Function(String) changeGender;

  const GenderSelector({
    super.key,
    required this.gender,
    required this.changeGender,
  });

  @override
  State<GenderSelector> createState() => _GenderSelectorState();
}

class _GenderSelectorState extends State<GenderSelector> {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: GestureDetector(
            //hace que cualquier widget sea clickeable
            onTap: () {
              // setState(() {
              //   selectedGender = "MALE";
              // });
              widget.changeGender("MALE");
            },
            child: Padding(
              padding: const EdgeInsets.only(
                top: 16,
                left: 16,
                bottom: 16,
                right: 8,
              ),
              child: Container(
                decoration: BoxDecoration(
                  color: widget.gender == "MALE"
                      ? AppColors.backgroundComponentSelected
                      : AppColors.backgroundComponent,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [ShadowsStyles.shadowComponent],
                ),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    children: [
                      Icon(Icons.male, color: Colors.white, size: 100),
                      SizedBox(height: 8),
                      Text("HOMBRE", style: TextStyles.bodyText),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
        Expanded(
          child: GestureDetector(
            onTap: () {
              //Click normal
              // setState(() {
              //   selectedGender = "FEMALE";
              // });
              widget.changeGender("FEMALE");
            },
            child: Padding(
              padding: const EdgeInsets.only(
                left: 8,
                top: 16,
                bottom: 16,
                right: 16,
              ),
              child: Container(
                decoration: BoxDecoration(
                  color: widget.gender == "FEMALE"
                      ? AppColors.backgroundComponentSelected
                      : AppColors.backgroundComponent,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [ShadowsStyles.shadowComponent],
                ),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    children: [
                      Icon(Icons.female, color: Colors.white, size: 100),
                      SizedBox(height: 8),
                      Text("MUJER", style: TextStyles.bodyText),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
