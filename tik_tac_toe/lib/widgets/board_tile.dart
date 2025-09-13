import 'package:flutter/material.dart';

class BoardTile extends StatelessWidget {
  final String? symbol;
  final VoidCallback onTap;
  final bool isDisabled;
  final double size;

  const BoardTile({
    super.key,
    required this.symbol,
    required this.onTap,
    required this.isDisabled,
    this.size = 80,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: isDisabled ? null : onTap,
      child: Container(
        width: size,
        height: size,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: Colors.grey[200],
          border: Border.all(color: Colors.grey),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          symbol ?? '',
          style: TextStyle(
            fontSize: size * 0.5,
            fontWeight: FontWeight.bold,
            color: symbol == 'X' ? Colors.blue : Colors.red,
          ),
        ),
      ),
    );
  }
}
