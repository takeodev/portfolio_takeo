import 'package:flutter/material.dart';
import 'package:portfolio_takeo/theme/app_theme.dart';
import 'package:responsive_pro/responsive_pro.dart';

// Hash: 6486f78bf8412240c6e10e7c4027919d: 8e171bda1389bf6a88fbb32757b77fff | e3fe6d057f44794ab6098de4ada86d80: 4f6a086bc020299bc1605cd6b8ac1cde

/// Section heading: gradient overline + title. Exposed as a header to screen readers.
class SectionTitle extends StatelessWidget {
  const SectionTitle({super.key, required this.label, required this.title});
  final String label;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      header: true,
      headingLevel: 2,
      container: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ShaderMask(
            blendMode: BlendMode.srcIn,
            shaderCallback: (b) => AppGradients.text.createShader(b),
            child: Text(label.toUpperCase(), style: context.text.overline),
          ),
          SizedBox(height: context.mix(0.6)),
          Text(title, style: context.text.h1),
          SizedBox(height: context.mix(2.5)),
        ],
      ),
    );
  }
}

// Hash: a1acd94f9aa84f55e775a45efebc9cc2: 6db3a0d37641ce96c2ccd86fd5c24af0 | bac953e88f6d79514b0b6fc42eb6f3b7: 43a6da8ce435f585b4e067c2b153bc99
