import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sartoria/src/core/presentation/widgets/buttons/bouncy_button.dart';

class HomeVideoTopBar extends StatelessWidget {
  const HomeVideoTopBar({
    required this.title,
    required this.isMuted,
    required this.onCloseTap,
    required this.onMuteTap,
    super.key,
  });

  final String title;
  final bool isMuted;
  final VoidCallback onCloseTap;
  final VoidCallback onMuteTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      child: Row(
        children: [
          BouncyButton(
            onTap: () {
              HapticFeedback.selectionClick();
              onCloseTap();
            },
            child: const SizedBox(
              width: 40,
              height: 40,
              child: Center(child: Icon(Icons.close_rounded, color: Colors.white, size: 26)),
            ),
          ),
          Expanded(
            child: Text(
              title,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 15.5,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
          BouncyButton(
            onTap: () {
              HapticFeedback.selectionClick();
              onMuteTap();
            },
            child: SizedBox(
              width: 40,
              height: 40,
              child: Center(
                child: Icon(
                  isMuted ? Icons.volume_off_outlined : Icons.volume_up_outlined,
                  color: Colors.white,
                  size: 24,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
