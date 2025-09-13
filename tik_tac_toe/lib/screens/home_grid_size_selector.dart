import 'package:flutter/material.dart';

class HomeGridSizeSelector extends StatelessWidget {
  final int selectedSize;
  final Function(int) onSelect;

  const HomeGridSizeSelector({
    super.key,
    required this.selectedSize,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [3, 4].map((size) {
        final isSelected = selectedSize == size;
        return Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4.0),
            child: ElevatedButton(
              onPressed: () => onSelect(size),
              style: ElevatedButton.styleFrom(
                backgroundColor: isSelected ? Colors.blue : Colors.grey[300],
                foregroundColor: isSelected ? Colors.white : Colors.black,
              ),
              child: Text("${size}×$size"),
            ),
          ),
        );
      }).toList(),
    );
  }
}
