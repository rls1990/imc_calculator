import 'package:flutter/material.dart';
import 'package:imc_calculator/core/app_colors.dart';
import 'package:imc_calculator/core/shadows_styles.dart';
import 'package:imc_calculator/core/text_styles.dart';

class HeightSelector extends StatefulWidget {
  final double height;
  final Function(double) onSliderChange;

  const HeightSelector({
    super.key,
    required this.height,
    required this.onSliderChange,
  });

  @override
  State<HeightSelector> createState() => _HeightSelectorState();
}

class _HeightSelectorState extends State<HeightSelector> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 16, right: 16),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.backgroundComponent,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [ShadowsStyles.shadowComponent],
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Text("ALTURA", style: TextStyles.bodyText),
              Text(
                "${widget.height.toStringAsFixed(0)} cm",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 37,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Slider(
                value: widget.height,
                onChanged: (value) {
                  widget.onSliderChange(value);
                },
                min: 150,
                max: 210,
                divisions: 60,
                activeColor: AppColors.primary,
                label: widget.height.toStringAsFixed(0),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
