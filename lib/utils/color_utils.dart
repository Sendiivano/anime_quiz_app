import 'package:flutter/material.dart';

/// Utility extensions for Color to provide a safe opacity helper.
///
/// Use [withOpacitySafe] to apply opacity using integer alpha values (0-255)
/// to avoid precision loss when converting from a double (0.0 - 1.0).
extension ColorExtensions on Color {
  /// Returns a copy of this color with the given [opacity] applied using
  /// integer alpha (0-255), clamped to the 0.0..1.0 range.
  Color withOpacitySafe(double opacity) => withAlpha((opacity.clamp(0.0, 1.0) * 255).round());
}
