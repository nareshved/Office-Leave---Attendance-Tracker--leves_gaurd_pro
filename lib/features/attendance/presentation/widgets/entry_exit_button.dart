import 'package:flutter/material.dart';
import '../../../../core/theme/color_scheme.dart';

class EntryExitButton extends StatelessWidget {
  final bool isCheckedIn;
  final VoidCallback onPressed;
  final String? entryTime;

  const EntryExitButton({
    super.key,
    required this.isCheckedIn,
    required this.onPressed,
    this.entryTime,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: 80,
        height: 80,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: isCheckedIn
              ? AppColorScheme.absent.withValues(alpha: 0.2)
              : AppColorScheme.primaryDark.withValues(alpha: 0.2),
          border: Border.all(
            color: isCheckedIn ? AppColorScheme.absent : AppColorScheme.primaryDark,
            width: 3,
          ),
          boxShadow: [
            BoxShadow(
              color: (isCheckedIn
                      ? AppColorScheme.absent
                      : AppColorScheme.primaryDark)
                  .withValues(alpha: 0.3),
              blurRadius: 20,
              spreadRadius: 2,
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              isCheckedIn ? Icons.logout : Icons.login,
              color: isCheckedIn ? AppColorScheme.absent : AppColorScheme.primaryDark,
              size: 28,
            ),
            const SizedBox(height: 2),
            Text(
              isCheckedIn ? 'EXIT' : 'ENTRY',
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.bold,
                color: isCheckedIn ? AppColorScheme.absent : AppColorScheme.primaryDark,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
