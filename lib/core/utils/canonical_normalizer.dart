import 'dart:convert';
import 'package:crypto/crypto.dart';

String normalizeCanonical(String input) {
  return input
      .trim()
      .toLowerCase()
      .replaceAll(RegExp(r'\s+'), ' ');
}

String normalizeQuote(String input) {
  return input
      .trim()
      .toLowerCase()
      .replaceAll(RegExp(r'[\u2018\u2019]'), "'")
      .replaceAll(RegExp(r'[\u201C\u201D]'), '"')
      .replaceAll(RegExp(r'\s+'), ' ');
}

String sha256Hex(String input) {
  return sha256.convert(utf8.encode(input)).toString();
}

String normalizeStateAlias(String? raw) {
  switch ((raw ?? '').trim().toLowerCase()) {
    case 'active':
    case 'active_used':
      return 'active_used';
    case 'unknown':
    case 'new':
      return 'unknown';
    case 'passive':
    case 'passive_recognized':
    default:
      return 'passive_recognized';
  }
}

String formatCategoryLabel(String category) {
  return category.replaceAll('_', ' ').toUpperCase();
}

String formatStateShort(String state) {
  switch (state) {
    case 'active_used':
      return 'ACTIVE';
    case 'unknown':
      return 'UNKNOWN';
    case 'passive_recognized':
    default:
      return 'PASSIVE';
  }
}

String formatInterferenceType(String? type) {
  switch ((type ?? '').toLowerCase()) {
    case 'falso_amico':
      return 'FALSO AMICO';
    case 'preposition':
      return 'PREPOSITION';
    case 'calque':
      return 'CALQUE';
    case 'auxiliary':
      return 'AUXILIARY';
    case 'syntax':
      return 'SYNTAX';
    default:
      return 'RO → IT';
  }
}

String formatInterval(Duration duration) {
  if (duration.inSeconds < 60) return '<1m';
  if (duration.inMinutes < 60) return '${duration.inMinutes}m';
  if (duration.inHours < 24) return '${duration.inHours}h';
  if (duration.inDays < 30) return '${duration.inDays}d';
  final months = (duration.inDays / 30).round();
  if (months < 12) return '${months}mo';
  final years = duration.inDays / 365;
  return '${years.toStringAsFixed(1)}y';
}

String dayKey(DateTime dt) {
  final local = dt.toLocal();
  final m = local.month.toString().padLeft(2, '0');
  final d = local.day.toString().padLeft(2, '0');
  return '${local.year}-$m-$d';
}
