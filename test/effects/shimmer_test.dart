import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../tester_extensions.dart';

void main() {
  testWidgets('ShimmerEffect: shimmer', (tester) async {
    final animation = const FlutterLogo().animate().shimmer(duration: 1000.ms);

    // Check halfway:
    await tester.pumpAnimation(animation, initialDelay: 500.ms);
    _verifyShimmer(tester, _defaultBlendMode);
  });

  testWidgets('ShimmerEffect: blendMode', (tester) async {
    final animation = const FlutterLogo().animate().shimmer(
          duration: 1000.ms,
          blendMode: _customBlendMode,
        );

    // Check halfway:
    await tester.pumpAnimation(animation, initialDelay: 500.ms);
    _verifyShimmer(tester, _customBlendMode);
  });

  testWidgets('ShimmerEffect: padding', (tester) async {
    // With default padding (0.5)
    final withPadding =
        const FlutterLogo().animate().shimmer(duration: 1000.ms);
    await tester.pumpAnimation(withPadding, initialDelay: 500.ms);
    final countWithDefault = tester.widgetList(find.byType(Padding)).length;

    // With padding: 0
    final withoutPadding =
        const FlutterLogo().animate().shimmer(duration: 1000.ms, padding: 0);
    await tester.pumpAnimation(withoutPadding, initialDelay: 500.ms);
    final countWithZero = tester.widgetList(find.byType(Padding)).length;

    // Should have fewer Padding widgets when padding: 0
    expect(countWithZero, lessThan(countWithDefault));
  });
}

_verifyShimmer(WidgetTester tester, BlendMode blendMode) {
  final shaderMask = tester.widget<ShaderMask>(find.byType(ShaderMask));
  expect(shaderMask.blendMode, blendMode);
}

const BlendMode _defaultBlendMode = BlendMode.srcATop;
const BlendMode _customBlendMode = BlendMode.srcIn;
