import 'dart:ui';

import 'package:flutter/material.dart';

class GlassCard extends StatelessWidget {

  final Widget child;

  final double borderRadius;

  const GlassCard({
    super.key,
    required this.child,
    this.borderRadius = 24,
  });

  @override
  Widget build(BuildContext context) {

    return ClipRRect(

      borderRadius:
      BorderRadius.circular(borderRadius),

      child: BackdropFilter(

        filter:
        ImageFilter.blur(
          sigmaX: 15,
          sigmaY: 15,
        ),

        child: Container(

          padding:
          const EdgeInsets.all(18),

          decoration: BoxDecoration(

            borderRadius:
            BorderRadius.circular(borderRadius),

            color:
            Theme.of(context).brightness == Brightness.dark
                ? Colors.white.withOpacity(.08)
                : Colors.white.withOpacity(.55),

            border: Border.all(
              color: Colors.white.withOpacity(.25),
            ),

            boxShadow: [

              BoxShadow(
                color: Colors.black.withOpacity(.08),
                blurRadius: 15,
                offset: const Offset(0, 8),
              ),
            ],
          ),

          child: child,
        ),
      ),
    );
  }
}