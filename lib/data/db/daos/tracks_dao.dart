import 'package:drift/drift.dart';
import 'package:profero/core/constants/language_catalog.dart';
import 'package:profero/core/utils/canonical_normalizer.dart';
import 'package:profero/data/db/app_database.dart';
import 'package:profero/data/db/daos/settings_dao.dart';
import 'package:profero/data/db/tables.dart';

part 'tracks_dao.g.dart';

@DriftAccessor(tables: [LanguageTracks, AppSettings])
class TracksDao extends DatabaseAccessor<AppDatabase> with _$TracksDaoMixin {
  TracksDao(super.db);

  Stream<List<LanguageTrack>> watchAllTracks() {
    return (select(languageTracks)
          ..orderBy([
            (t) => OrderingTerm.asc(t.sortOrder),
            (t) => OrderingTerm.asc(t.createdAt),
          ]))
        .watch();
  }

  Future<List<LanguageTrack>> getAllTracks() {
    return (select(languageTracks)
          ..orderBy([
            (t) => OrderingTerm.asc(t.sortOrder),
            (t) => OrderingTerm.asc(t.createdAt),
          ]))
        .get();
  }

  Future<LanguageTrack?> getById(String id) {
    return (select(languageTracks)
          ..where((t) => t.id.equals(id))
          ..limit(1))
        .getSingleOrNull();
  }

  Future<LanguageTrack> createTrack({
    String? idOverride,
    required String targetLangCode,
    required String targetLangName,
    required String nativeLangCode,
    required String nativeLangName,
    required LearningScenario scenario,
    required String currentLevel,
    required String targetLevel,
    bool? trackInterference,
    String? interferenceLangCode,
    String? interferenceLangName,
    bool usesNonLatinScript = false,
    String personalContext = '',
    List<String>? focusTopics,
    Map<String, String>? colorMap,
    bool setActive = true,
  }) async {
    final existing = await getAllTracks();
    final existingIds = existing.map((t) => t.id).toSet();
    final id = (idOverride != null &&
            idOverride.trim().isNotEmpty &&
            !existingIds.contains(idOverride.trim()))
        ? idOverride.trim()
        : slugifyTrackId(targetLangCode, scenario.dbValue, existingIds);

    final useInterference =
        trackInterference ?? scenario.defaultTrackInterference;
    final srcCode = (interferenceLangCode?.trim().isNotEmpty ?? false)
        ? interferenceLangCode!.trim().toUpperCase()
        : nativeLangCode.trim().toUpperCase();
    final pairLabel = '$srcCode → ${targetLangCode.trim().toUpperCase()}';

    final resolvedTopics = focusTopics ?? LanguageCatalog.defaultFocusTopics(scenario);
    final resolvedColors = colorMap ??
        LanguageCatalog.defaultColorMap(
          scenario,
          interferencePairLabel: pairLabel,
        );

    final now = DateTime.now().toUtc();
    final sortOrder = existing.isEmpty
        ? 0
        : (existing.map((t) => t.sortOrder).reduce((a, b) => a > b ? a : b) + 1);

    final companion = LanguageTracksCompanion.insert(
      id: id,
      targetLangCode: targetLangCode.trim().toLowerCase(),
      targetLangName: targetLangName.trim(),
      nativeLangCode: nativeLangCode.trim().toLowerCase(),
      nativeLangName: nativeLangName.trim(),
      scenario: scenario.dbValue,
      currentLevel: currentLevel.trim(),
      targetLevel: targetLevel.trim(),
      trackInterference: Value(useInterference),
      interferenceLangCode: Value(
        (interferenceLangCode?.trim().isNotEmpty ?? false)
            ? interferenceLangCode!.trim().toLowerCase()
            : null,
      ),
      interferenceLangName: Value(
        (interferenceLangName?.trim().isNotEmpty ?? false)
            ? interferenceLangName!.trim()
            : null,
      ),
      usesNonLatinScript: Value(usesNonLatinScript),
      personalContext: Value(personalContext.trim()),
      focusTopicsJson: Value(LanguageCatalog.encodeStringList(resolvedTopics)),
      colorMapJson: Value(LanguageCatalog.encodeColorMap(resolvedColors)),
      sortOrder: Value(sortOrder),
      createdAt: now,
      updatedAt: now,
    );

    await into(languageTracks).insert(companion);
    if (setActive) {
      await db.settingsDao.setValue(SettingKeys.activeTrackId, id);
    }
    return (await getById(id))!;
  }

  Future<void> updateTrack({
    required String trackId,
    required String targetLangCode,
    required String targetLangName,
    required String nativeLangCode,
    required String nativeLangName,
    required LearningScenario scenario,
    required String currentLevel,
    required String targetLevel,
    required bool trackInterference,
    String? interferenceLangCode,
    String? interferenceLangName,
    required bool usesNonLatinScript,
    required String personalContext,
    required List<String> focusTopics,
  }) async {
    await (update(languageTracks)..where((t) => t.id.equals(trackId))).write(
      LanguageTracksCompanion(
        targetLangCode: Value(targetLangCode.trim().toLowerCase()),
        targetLangName: Value(targetLangName.trim()),
        nativeLangCode: Value(nativeLangCode.trim().toLowerCase()),
        nativeLangName: Value(nativeLangName.trim()),
        scenario: Value(scenario.dbValue),
        currentLevel: Value(currentLevel.trim()),
        targetLevel: Value(targetLevel.trim()),
        trackInterference: Value(trackInterference),
        interferenceLangCode: Value(
          (interferenceLangCode?.trim().isNotEmpty ?? false)
              ? interferenceLangCode!.trim().toLowerCase()
              : null,
        ),
        interferenceLangName: Value(
          (interferenceLangName?.trim().isNotEmpty ?? false)
              ? interferenceLangName!.trim()
              : null,
        ),
        usesNonLatinScript: Value(usesNonLatinScript),
        personalContext: Value(personalContext.trim()),
        focusTopicsJson: Value(LanguageCatalog.encodeStringList(focusTopics)),
        updatedAt: Value(DateTime.now().toUtc()),
      ),
    );
  }

  Future<void> updateFocusTopics(String trackId, List<String> topics) {
    final cleaned = topics
        .map((t) => t.trim())
        .where((t) => t.isNotEmpty)
        .toList();
    return (update(languageTracks)..where((t) => t.id.equals(trackId))).write(
      LanguageTracksCompanion(
        focusTopicsJson: Value(LanguageCatalog.encodeStringList(cleaned)),
        updatedAt: Value(DateTime.now().toUtc()),
      ),
    );
  }

  Future<void> updateCustomPrompt(String trackId, String? prompt) {
    final trimmed = prompt?.trim();
    return (update(languageTracks)..where((t) => t.id.equals(trackId))).write(
      LanguageTracksCompanion(
        customSystemPrompt: Value(
          (trimmed != null && trimmed.isNotEmpty) ? trimmed : null,
        ),
        updatedAt: Value(DateTime.now().toUtc()),
      ),
    );
  }

  Future<void> updateColorMap(String trackId, Map<String, String> colorMap) {
    return (update(languageTracks)..where((t) => t.id.equals(trackId))).write(
      LanguageTracksCompanion(
        colorMapJson: Value(LanguageCatalog.encodeColorMap(colorMap)),
        updatedAt: Value(DateTime.now().toUtc()),
      ),
    );
  }

  /// Deletes the track and cascades all its entries, cards, sessions, and inbox items.
  /// Returns the fallback active track ID (or null if no tracks remain).
  Future<String?> deleteTrack(String trackId) async {
    return db.transaction(() async {
      await (delete(languageTracks)..where((t) => t.id.equals(trackId))).go();
      final remaining = await getAllTracks();
      final settings = await db.settingsDao.getSettings();
      if (remaining.isEmpty) {
        await db.settingsDao.deleteKey(SettingKeys.activeTrackId);
        return null;
      }
      final currentActive = settings.activeTrackId;
      final stillExists =
          currentActive != null && remaining.any((t) => t.id == currentActive);
      final nextId = stillExists ? currentActive : remaining.first.id;
      await db.settingsDao.setValue(SettingKeys.activeTrackId, nextId);
      return nextId;
    });
  }
}
