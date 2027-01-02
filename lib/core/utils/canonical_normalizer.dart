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

String formatInterferenceType(
  String? type, {
  String fallback = 'TRANSFER',
}) {
  switch ((type ?? '').trim().toLowerCase()) {
    case 'false_friend':
    case 'falso_amico':
      return 'FALSE FRIEND';
    case 'preposition':
      return 'PREPOSITION';
    case 'calque':
      return 'CALQUE';
    case 'auxiliary':
      return 'AUXILIARY';
    case 'syntax':
      return 'SYNTAX';
    case 'gender_case':
      return 'GENDER / CASE';
    case 'word_order':
      return 'WORD ORDER';
    default:
      return fallback;
  }
}

String slugifyTrackId(
  String langCode,
  String scenarioDb,
  Set<String> existingIds,
) {
  final safeLang = langCode
      .trim()
      .toLowerCase()
      .replaceAll(RegExp(r'[^a-z0-9]+'), '')
      .ifEmpty('lang');
  final safeScenario = scenarioDb
      .trim()
      .toLowerCase()
      .replaceAll(RegExp(r'[^a-z0-9_]+'), '_');
  final base = '$safeLang-$safeScenario';
  if (!existingIds.contains(base)) return base;
  var i = 2;
  while (existingIds.contains('$base-$i')) {
    i++;
  }
  return '$base-$i';
}

extension _StringIfEmpty on String {
  String ifEmpty(String fallback) => isEmpty ? fallback : this;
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
