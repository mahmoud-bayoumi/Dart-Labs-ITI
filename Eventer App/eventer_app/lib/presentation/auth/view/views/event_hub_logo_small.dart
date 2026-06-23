import 'package:flutter/material.dart';

/// Compact gradient EventHub logo used at the top of the auth screens.
///
/// Shows a circular gradient icon followed by the "Event**Hub**" wordmark
/// where "Hub" is tinted with the brand gradient.
class EventHubLogoSmall extends StatelessWidget {
  const EventHubLogoSmall({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Circular gradient icon
        Container(
          width: 68,
          height: 68,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              colors: [Color(0xFF5669FF), Color(0xFF00D0FF)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: const Icon(
            Icons.rotate_left_rounded,
            size: 36,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 10),
        RichText(
          text: const TextSpan(
            children: [
              TextSpan(
                text: 'Event',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF120D26),
                  fontFamily: 'Nunito',
                ),
              ),
              TextSpan(
                text: 'Hub',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF5669FF),
                  fontFamily: 'Nunito',
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
