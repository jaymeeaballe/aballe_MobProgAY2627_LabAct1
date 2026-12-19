import 'package:material_ui/material_ui.dart';

// ignore_for_file: constant_identifier_names

const Color APP_PRIMARY = Color(0xFFD98AAF);
const Color APP_PRIMARY_DARK = Color(0xFF9C4F72);
const Color APP_PRIMARY_LIGHT = Color(0xFFF9E2EC);
const Color APP_ACCENT = Color(0xFFF4E2A8);
const Color APP_SURFACE = Color(0xFFFFFEFC);
const Color APP_BACKGROUND = Color(0xFFFFF8FA);
const Color APP_TEXT = Color(0xFF4F3B45);
const Color APP_MUTED_TEXT = Color(0xFF8A747E);

/// Turns an image path into an [ImageProvider].
/// - empty / null  -> null (the caller shows its fallback, e.g. a person icon)
/// - starts with http -> network image
/// - anything else -> asset image (e.g. 'assets/images/jk.jpg')
ImageProvider? imageProviderFor(String? path) {
  final value = path?.trim() ?? '';
  if (value.isEmpty) return null;
  if (value.startsWith('http://') || value.startsWith('https://')) {
    return NetworkImage(value);
  }
  return AssetImage(value);
}
