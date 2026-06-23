import 'package:flutter/material.dart';

/// The EventHub logo shown on the splash screen.
///
/// Layout: gradient "e" icon + plain "vent" + gradient "Hub" wordmark.
class EventHubLogo extends StatelessWidget {
  const EventHubLogo({super.key});

  @override
  Widget build(BuildContext context) {
    const gradient = LinearGradient(
      colors: [Color(0xFF5669FF), Color(0xFF00D0FF)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    );

    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Gradient "e" circle icon
        ShaderMask(
          shaderCallback: (bounds) => gradient.createShader(bounds),
          child: const Icon(
            Icons.rotate_left_rounded,
            size: 48,
            color: Colors.white,
          ),
        ),
        const SizedBox(width: 4),
        // "vent" plain dark
        RichText(
          text: const TextSpan(
            children: [
              TextSpan(
                text: 'vent',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF120D26),
                  fontFamily: 'Nunito',
                ),
              ),
            ],
          ),
        ),
        // "Hub" gradient
        ShaderMask(
          shaderCallback: (bounds) => gradient.createShader(bounds),
          child: const Text(
            'Hub',
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.w600,
              color: Colors.white,
              fontFamily: 'Nunito',
            ),
          ),
        ),
      ],
    );
  }
}
