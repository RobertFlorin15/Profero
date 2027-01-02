import 'package:drift/drift.dart';
import 'package:profero/core/constants/language_catalog.dart';
import 'package:profero/core/utils/canonical_normalizer.dart';
import 'package:profero/data/db/app_database.dart';
import 'package:profero/data/db/daos/settings_dao.dart';

/// Optional demo data loader (never auto-invoked on first launch).
/// Populates 3 authentic tracks covering all 3 learning scenarios:
/// - English (Level Up: B2 -> C1)
/// - Italian (Reactivation: Rusty -> Fluent, RO -> IT)
/// - Japanese (Beginner: A0 -> A2, non-Latin script with reading & translations)
Future<void> clearAllProferoData(AppDatabase db) async {
  await db.transaction(() async {
    await db.customStatement('PRAGMA defer_foreign_keys = ON');
    await db.delete(db.fsrsReviewLogs).go();
    await db.delete(db.fsrsCards).go();
    await db.delete(db.stateTransitions).go();
    await db.delete(db.entryExamples).go();
    await db.delete(db.lexicalEntries).go();
    await db.delete(db.inboxItems).go();
    await db.delete(db.sessions).go();
    await db.delete(db.languageTracks).go();
    await db.settingsDao.deleteKey(SettingKeys.activeTrackId);
  });
}

Future<void> seedDemoData(AppDatabase db) async {
  await clearAllProferoData(db);
  final now = DateTime.now().toUtc();

  const enTrackId = 'en-level_up';
  const itTrackId = 'it-reactivation';
  const jaTrackId = 'ja-beginner';

  await db.tracksDao.createTrack(
    idOverride: enTrackId,
    targetLangCode: 'en',
    targetLangName: 'English',
    nativeLangCode: 'ro',
    nativeLangName: 'Romanian',
    scenario: LearningScenario.levelUp,
    currentLevel: 'B2',
    targetLevel: 'C1',
    trackInterference: false,
    usesNonLatinScript: false,
    personalContext: 'Reading literary fiction and essays; fighting B2 fossilization.',
    setActive: true,
  );

  await db.tracksDao.createTrack(
    idOverride: itTrackId,
    targetLangCode: 'it',
    targetLangName: 'Italian',
    nativeLangCode: 'ro',
    nativeLangName: 'Romanian',
    scenario: LearningScenario.reactivation,
    currentLevel: 'Rusty',
    targetLevel: 'Fluent',
    trackInterference: true,
    usesNonLatinScript: false,
    personalContext: 'Spoke Italian until age 7; reactivating adult fluency and filtering RO transfer.',
    setActive: false,
  );

  await db.tracksDao.createTrack(
    idOverride: jaTrackId,
    targetLangCode: 'ja',
    targetLangName: 'Japanese',
    nativeLangCode: 'ro',
    nativeLangName: 'Romanian',
    scenario: LearningScenario.beginner,
    currentLevel: 'A0',
    targetLevel: 'A2',
    trackInterference: false,
    usesNonLatinScript: true,
    personalContext: 'Preparing for a two-week trip to Kyoto this autumn.',
    setActive: false,
  );

  Future<int> insertEntry({
    required String trackId,
    required String canonical,
    required String display,
    required String category,
    required String register,
    required String state,
    required String context,
    required String sourceLabel,
    required String note,
    required String clozePrompt,
    required String clozeAnswer,
    required String clozeHint,
    required String accent,
    required int dueOffsetMinutes,
    String? translation,
    String? pronunciation,
    bool isInterference = false,
    String? basePhrasing,
    String? interferenceType,
    String? sourceTransfer,
    String? userSaid,
    String? naturalTarget,
    String? userProduced,
    int createdDaysAgo = 14,
    int promotedDaysAgo = 4,
    int reviewCount = 2,
    double stability = 8.4,
    double difficulty = 4.5,
  }) async {
    final created = now.subtract(Duration(days: createdDaysAgo));
    final promoted = now.subtract(Duration(days: promotedDaysAgo));
    final entryId = await db.into(db.lexicalEntries).insert(
          LexicalEntriesCompanion.insert(
            trackId: trackId,
            canonical: normalizeCanonical(canonical),
            displayChunk: display,
            translation: Value(translation),
            pronunciation: Value(pronunciation),
            category: category,
            register: Value(register),
            state: Value(state),
            isInterference: Value(isInterference),
            basePhrasing: Value(basePhrasing),
            interferenceType: Value(interferenceType),
            sourceTransfer: Value(sourceTransfer),
            userSaid: Value(userSaid),
            naturalTarget: Value(naturalTarget),
            note: Value(note),
            createdAt: created,
            updatedAt: promoted,
            stateChangedAt: state == 'active_used' ? promoted : created,
            lastRelapseAt: Value(isInterference ? promoted : null),
          ),
        );

    await db.lexicalDao.addExampleIfAbsent(
      entryId: entryId,
      kind: 'context',
      sentence: context,
      sourceLabel: sourceLabel,
      createdAt: created,
    );

    if (userProduced != null) {
      await db.lexicalDao.addExampleIfAbsent(
        entryId: entryId,
        kind: 'user_produced',
        sentence: userProduced,
        createdAt: promoted,
      );
    }

    await db.into(db.stateTransitions).insert(
          StateTransitionsCompanion.insert(
            entryId: entryId,
            fromState: const Value(null),
            toState: 'unknown',
            reason: 'import',
            createdAt: created,
          ),
        );

    if (state != 'unknown') {
      await db.into(db.stateTransitions).insert(
            StateTransitionsCompanion.insert(
              entryId: entryId,
              fromState: const Value('unknown'),
              toState: 'passive_recognized',
              reason: 'import',
              createdAt: created.add(const Duration(days: 2)),
            ),
          );
    }

    if (state == 'active_used') {
      await db.into(db.stateTransitions).insert(
            StateTransitionsCompanion.insert(
              entryId: entryId,
              fromState: const Value('passive_recognized'),
              toState: 'active_used',
              reason: 'llm_promotion',
              createdAt: promoted,
            ),
          );
    }

    await db.into(db.fsrsCards).insert(
          FsrsCardsCompanion.insert(
            entryId: entryId,
            trackId: trackId,
            prompt: clozePrompt,
            answer: clozeAnswer,
            hint: Value(clozeHint),
            accentKind: Value(accent),
            fsrsState: Value(reviewCount > 0 ? 2 : 1),
            step: Value(reviewCount > 0 ? null : 0),
            stability: Value(reviewCount > 0 ? stability : null),
            difficulty: Value(reviewCount > 0 ? difficulty : null),
            dueAt: now.add(Duration(minutes: dueOffsetMinutes)),
            lastReviewAt: Value(reviewCount > 0 ? promoted : null),
            reviewCount: Value(reviewCount),
          ),
        );

    return entryId;
  }

  await db.transaction(() async {
    // EN lexical entries (Level Up: B2 -> C1)
    final en1 = await insertEntry(
      trackId: enTrackId,
      canonical: 'err on the side of caution',
      display: 'err on the side of caution',
      category: 'collocation',
      register: 'formal',
      state: 'active_used',
      basePhrasing: 'It is very important to think carefully',
      context:
          'Policymakers have chosen to err on the side of caution rather than risk cutting rates prematurely.',
      sourceLabel: 'The Economist',
      userProduced:
          'When estimating migration timelines, it pays to err on the side of caution.',
      note:
          'Replaces generic adverbial hedging with a crisp, idiomatic C1 verb frame.',
      clozePrompt:
          'Given the incomplete telemetry, it pays to _____ and delay the release by 48 hours.',
      clozeAnswer: 'err on the side of caution',
      clozeHint: 'formal · avoid unnecessary risk',
      accent: 'sage',
      dueOffsetMinutes: -30,
      createdDaysAgo: 22,
      promotedDaysAgo: 6,
      reviewCount: 4,
      stability: 14.2,
      difficulty: 4.1,
    );

    final en2 = await insertEntry(
      trackId: enTrackId,
      canonical: 'gloss over [sth]',
      display: 'gloss over [sth]',
      category: 'register_upgrade',
      register: 'neutral',
      state: 'passive_recognized',
      basePhrasing: 'quickly ignore an uncomfortable detail',
      context:
          'The quarterly memo glossed over the drop in enterprise retention and focused solely on signups.',
      sourceLabel: 'The Remains of the Day',
      note:
          'Implies deliberately treating a serious flaw lightly in order to move on quickly.',
      clozePrompt:
          'During the Q&A, the founder tried to _____ the sudden departure of the CTO.',
      clozeAnswer: 'gloss over',
      clozeHint: 'treat an awkward detail lightly to move past it',
      accent: 'sage',
      dueOffsetMinutes: -20,
      createdDaysAgo: 16,
      reviewCount: 3,
    );

    final en3 = await insertEntry(
      trackId: enTrackId,
      canonical: 'bear the brunt of [sth]',
      display: 'bear the brunt of [sth]',
      category: 'collocation',
      register: 'formal',
      state: 'passive_recognized',
      basePhrasing: 'suffer the worst part of the new rules',
      context:
          'Small independent suppliers will bear the brunt of the new compliance requirements.',
      sourceLabel: 'Financial Times',
      note:
          'Standard high-register collocation for absorbing the heaviest impact.',
      clozePrompt: 'Local commuters will _____ the rail strike throughout the week.',
      clozeAnswer: 'bear the brunt of',
      clozeHint: 'absorb the worst impact of a crisis or policy',
      accent: 'sage',
      dueOffsetMinutes: -10,
      createdDaysAgo: 12,
      reviewCount: 2,
    );

    await insertEntry(
      trackId: enTrackId,
      canonical: 'take [sth] for granted',
      display: 'take [sth] for granted',
      category: 'idiom',
      register: 'neutral',
      state: 'active_used',
      basePhrasing: 'not appreciate something because it is always there',
      context:
          'You only notice how much infrastructure you take for granted when a single dependency fails.',
      sourceLabel: 'Perfection · Latronico',
      userProduced:
          'We took offline reliability for granted until the first flaky train ride.',
      note: 'Essential idiomatic chunk that compresses a clunky B2 explanation.',
      clozePrompt:
          'Most engineers _____ how reliable modern SQLite transactions are.',
      clozeAnswer: 'take for granted',
      clozeHint: 'assume something will always be there',
      accent: 'sage',
      dueOffsetMinutes: 1440 * 4,
      createdDaysAgo: 28,
      promotedDaysAgo: 10,
      reviewCount: 5,
      stability: 18.6,
    );

    await insertEntry(
      trackId: enTrackId,
      canonical: 'cast aspersions on [sb]',
      display: 'cast aspersions on [sb]',
      category: 'collocation',
      register: 'literary',
      state: 'passive_recognized',
      basePhrasing: 'say bad things about his motives',
      context:
          "She was careful not to cast aspersions on the committee's integrity during the hearing.",
      sourceLabel: 'The Remains of the Day',
      note:
          'High-register literary/editorial collocation for attacking someone’s reputation.',
      clozePrompt:
          "It is not my place to _____ his motives without concrete evidence.",
      clozeAnswer: 'cast aspersions on',
      clozeHint: 'literary · attack reputation or integrity',
      accent: 'sage',
      dueOffsetMinutes: 1440 * 2,
      createdDaysAgo: 9,
      reviewCount: 1,
    );

    await insertEntry(
      trackId: enTrackId,
      canonical: 'be tantamount to [sth]',
      display: 'be tantamount to [sth]',
      category: 'syntax',
      register: 'academic',
      state: 'unknown',
      basePhrasing: 'be almost the same as giving up',
      context:
          'Ignoring the warning signs is tantamount to accepting failure before the trial begins.',
      sourceLabel: 'Aeon Essays',
      note: 'Followed by a noun or gerund; typically carries critical judgment.',
      clozePrompt:
          'Refusing to audit the dataset is _____ endorsing its underlying bias.',
      clozeAnswer: 'tantamount to',
      clozeHint: 'formal · virtually equivalent to',
      accent: 'sage',
      dueOffsetMinutes: -5,
      createdDaysAgo: 3,
      reviewCount: 0,
    );

    await insertEntry(
      trackId: enTrackId,
      canonical: 'by no means',
      display: 'by no means',
      category: 'discourse_marker',
      register: 'concise',
      state: 'active_used',
      basePhrasing: 'definitely not just a small update',
      context:
          'The redesign is by no means a cosmetic update; it rewrites the core storage engine.',
      sourceLabel: 'Engineering Notes',
      userProduced:
          'Migrating away from API calls is by no means a step backward.',
      note: 'Elevates analytical writing with emphatic formal negation.',
      clozePrompt:
          'The redesign is _____ a cosmetic update; it rewrites the core storage engine.',
      clozeAnswer: 'by no means',
      clozeHint: 'concise formal negation',
      accent: 'sage',
      dueOffsetMinutes: 1440 * 6,
      createdDaysAgo: 19,
      promotedDaysAgo: 2,
      reviewCount: 3,
    );

    // IT lexical entries & RO->IT interferences (Reactivation)
    final it1 = await insertEntry(
      trackId: itTrackId,
      canonical: 'dipendere da [qlcs]',
      display: 'dipendere da [qlcs]',
      category: 'syntax',
      register: 'neutral',
      state: 'passive_recognized',
      isInterference: true,
      interferenceType: 'preposition',
      sourceTransfer: 'RO: a depinde de',
      userSaid: '*dipendere di',
      naturalTarget: 'dipendere da',
      context:
          'Tutto dipende da quanta costanza riesci a mantenere nelle prossime settimane.',
      sourceLabel: 'La coscienza di Zeno',
      note:
          'Preposition transfer from Romanian "de". In Italian, "dipendere" always takes "da".',
      clozePrompt:
          'Il risultato finale _____ quanto riesci a parlare senza tradurre mentalmente.',
      clozeAnswer: 'dipende da',
      clozeHint: "attenzione: non 'di' (RO: a depinde de)",
      accent: 'terra',
      dueOffsetMinutes: -30,
      createdDaysAgo: 18,
      promotedDaysAgo: 3,
      reviewCount: 3,
    );

    final it2 = await insertEntry(
      trackId: itTrackId,
      canonical: 'rendersi conto di [qlcs]',
      display: 'rendersi conto di [qlcs]',
      category: 'core_vocab',
      register: 'neutral',
      state: 'passive_recognized',
      isInterference: true,
      interferenceType: 'false_friend',
      sourceTransfer: 'RO: a realiza',
      userSaid: '*ho realizzato che',
      naturalTarget: 'mi sono reso conto',
      context:
          'Solo dopo aver riletto la pagina mi sono reso conto del vero significato.',
      sourceLabel: 'La coscienza di Zeno',
      note:
          '"Realizzare" means to build/achieve; mental realization is "rendersi conto di".',
      clozePrompt:
          'Solo dopo aver riletto la pagina mi sono _____ del vero significato.',
      clozeAnswer: 'reso conto',
      clozeHint: "non 'realizzato' (RO: a realiza)",
      accent: 'terra',
      dueOffsetMinutes: -20,
      createdDaysAgo: 15,
      promotedDaysAgo: 5,
      reviewCount: 2,
    );

    await insertEntry(
      trackId: itTrackId,
      canonical: 'salire su [qlcs]',
      display: 'salire su [qlcs]',
      category: 'core_vocab',
      register: 'neutral',
      state: 'passive_recognized',
      isInterference: true,
      interferenceType: 'false_friend',
      sourceTransfer: 'RO: a sări (to jump)',
      userSaid: '*salire = a sări',
      naturalTarget: 'salire su (board/climb)',
      context: 'Appena siamo saliti sul treno ha iniziato a piovere forte.',
      sourceLabel: 'Conversazione',
      note:
          'Uses auxiliary "essere" when intransitive. Jumping is "saltare".',
      clozePrompt:
          'Siamo _____ sul tram proprio mentre si chiudevano le porte.',
      clozeAnswer: 'saliti',
      clozeHint: 'salire su = a se urca (nu a sări)',
      accent: 'terra',
      dueOffsetMinutes: -10,
      createdDaysAgo: 10,
      promotedDaysAgo: 4,
      reviewCount: 1,
    );

    await insertEntry(
      trackId: itTrackId,
      canonical: 'benché + congiuntivo',
      display: 'benché + congiuntivo',
      category: 'grammar_pattern',
      register: 'formal',
      state: 'active_used',
      context:
          'Ha continuato a parlare in italiano benché fosse evidente la sua stanchezza.',
      sourceLabel: 'Le città invisibili · Calvino',
      userProduced: 'Ho continuato a leggere benché fosse tardi.',
      note: 'Triggers congiuntivo; breaks the habit of defaulting to "anche se".',
      clozePrompt:
          "Ha accettato l'incarico benché _____ pochissimo tempo a disposizione.",
      clozeAnswer: 'avesse',
      clozeHint: 'congiuntivo imperfetto di avere',
      accent: 'neutral',
      dueOffsetMinutes: -5,
      createdDaysAgo: 20,
      promotedDaysAgo: 2,
      reviewCount: 3,
    );

    await insertEntry(
      trackId: itTrackId,
      canonical: 'farsene una ragione',
      display: 'farsene una ragione',
      category: 'pronoun_particle',
      register: 'neutral',
      state: 'active_used',
      context:
          'Ormai la decisione è stata presa, conviene farsene una ragione e andare avanti.',
      sourceLabel: 'Internazionale',
      userProduced: 'Dobbiamo farcene una ragione e ripartire.',
      note: 'Combined pronominal verb (se + ne): to come to terms with something.',
      clozePrompt: 'È inutile rimuginarci sopra, dobbiamo _____ e ripartire.',
      clozeAnswer: 'farcene una ragione',
      clozeHint: 'come to terms with it (farci + ne)',
      accent: 'neutral',
      dueOffsetMinutes: 1440 * 3,
      createdDaysAgo: 25,
      promotedDaysAgo: 8,
      reviewCount: 4,
    );

    await insertEntry(
      trackId: itTrackId,
      canonical: 'consistere in [qlcs]',
      display: 'consistere in [qlcs]',
      category: 'syntax',
      register: 'formal',
      state: 'passive_recognized',
      isInterference: true,
      interferenceType: 'preposition',
      sourceTransfer: 'RO: a consta în (drifted to *di)',
      userSaid: '*consiste di due parti',
      naturalTarget: 'consiste in due parti',
      context: 'Il problema consiste in due parti distinte.',
      sourceLabel: 'Sessione vocale',
      note: 'Keep "in" after "consistere" without over-correcting toward "di".',
      clozePrompt: 'Il problema _____ due parti distinte.',
      clozeAnswer: 'consiste in',
      clozeHint: "non 'consiste di' (RO: a consta în)",
      accent: 'terra',
      dueOffsetMinutes: 1440,
      createdDaysAgo: 6,
      promotedDaysAgo: 1,
      reviewCount: 0,
    );

    // JA lexical entries (Beginner: A0 -> A2, non-Latin script)
    final ja1 = await insertEntry(
      trackId: jaTrackId,
      canonical: 'すみません、[sth]をください',
      display: 'すみません、[sth]をください',
      translation: 'Excuse me, [sth] please',
      pronunciation: 'sumimasen, [sth] o kudasai',
      category: 'survival_phrase',
      register: 'polite',
      state: 'passive_recognized',
      context: 'すみません、コーヒーをひとつください。',
      sourceLabel: 'Genki I · Ch. 3',
      note: 'Polite default formula for ordering food, drinks, or asking for items in shops.',
      clozePrompt: 'すみません、_____ください。',
      clozeAnswer: 'コーヒーをひとつ',
      clozeHint: 'polite cafe order · one coffee',
      accent: 'neutral',
      dueOffsetMinutes: -25,
      createdDaysAgo: 10,
      promotedDaysAgo: 3,
      reviewCount: 2,
      stability: 6.2,
      difficulty: 4.4,
    );

    await insertEntry(
      trackId: jaTrackId,
      canonical: '[verb]てもいいですか',
      display: '[verb]てもいいですか',
      translation: 'May I [verb]?',
      pronunciation: '[verb]-te mo ii desu ka',
      category: 'grammar_pattern',
      register: 'polite',
      state: 'unknown',
      context: 'ここで写真を撮ってもいいですか？',
      sourceLabel: 'Comprehensible Japanese',
      note: 'Attach -te form before もいいですか to politely ask for permission.',
      clozePrompt: 'ここで写真を_____？',
      clozeAnswer: '撮ってもいいですか',
      clozeHint: 'asking permission to take a photo',
      accent: 'neutral',
      dueOffsetMinutes: -15,
      createdDaysAgo: 5,
      reviewCount: 0,
    );

    await insertEntry(
      trackId: jaTrackId,
      canonical: '[place]に行きたいです',
      display: '[place]に行きたいです',
      translation: 'I want to go to [place]',
      pronunciation: '[place] ni ikitai desu',
      category: 'grammar_pattern',
      register: 'polite',
      state: 'unknown',
      context: '来月、京都に行きたいです。',
      sourceLabel: 'Genki I · Ch. 5',
      note: 'Particle に marks the destination; -tai expresses personal desire.',
      clozePrompt: '来月、京都に_____。',
      clozeAnswer: '行きたいです',
      clozeHint: 'want to go',
      accent: 'neutral',
      dueOffsetMinutes: -10,
      createdDaysAgo: 4,
      reviewCount: 0,
    );

    await insertEntry(
      trackId: jaTrackId,
      canonical: 'これはいくらですか',
      display: 'これはいくらですか',
      translation: 'How much is this?',
      pronunciation: 'kore wa ikura desu ka',
      category: 'survival_phrase',
      register: 'polite',
      state: 'unknown',
      context: 'すみません、これはいくらですか？',
      sourceLabel: 'Kyoto Phrasebook',
      note: 'Essential shopping pattern; replace これ with それ when pointing near the clerk.',
      clozePrompt: 'すみません、_____？',
      clozeAnswer: 'これはいくらですか',
      clozeHint: 'asking the price of something nearby',
      accent: 'neutral',
      dueOffsetMinutes: -5,
      createdDaysAgo: 3,
      reviewCount: 0,
    );

    await insertEntry(
      trackId: jaTrackId,
      canonical: 'ありがとうございます',
      display: 'ありがとうございます',
      translation: 'Thank you very much',
      pronunciation: 'arigatō gozaimasu',
      category: 'survival_phrase',
      register: 'polite',
      state: 'active_used',
      context: '手伝ってくれて、ありがとうございます。',
      sourceLabel: 'Daily Dialogue',
      userProduced: 'コーヒー、ありがとうございます！',
      note: 'Polite standard gratitude; add ございました for completed past favors.',
      clozePrompt: '手伝ってくれて、_____。',
      clozeAnswer: 'ありがとうございます',
      clozeHint: 'polite thank you',
      accent: 'neutral',
      dueOffsetMinutes: 1440 * 3,
      createdDaysAgo: 12,
      promotedDaysAgo: 2,
      reviewCount: 3,
      stability: 9.5,
    );

    await insertEntry(
      trackId: jaTrackId,
      canonical: 'お会計お願いします',
      display: 'お会計お願いします',
      translation: 'Check, please',
      pronunciation: 'okaikei onegai shimasu',
      category: 'survival_phrase',
      register: 'polite',
      state: 'unknown',
      context: 'すみません、お会計お願いします。',
      sourceLabel: 'Kyoto Phrasebook',
      note: 'Natural phrase for asking for the bill at restaurants or cafes.',
      clozePrompt: 'すみません、_____。',
      clozeAnswer: 'お会計お願いします',
      clozeHint: 'asking for the bill',
      accent: 'neutral',
      dueOffsetMinutes: 1440,
      createdDaysAgo: 2,
      reviewCount: 0,
    );

    // EN Readest Inbox
    final enInbox = [
      (
        id: 'en_hl_1',
        source: 'The Remains of the Day · Ishiguro',
        section: 'Ch. 3',
        color: 'blue',
        intent: 'Register Study',
        selected: true,
        text:
            'It is not my place to cast aspersions on his motives, though I could not help noticing how swiftly he glossed over the more inconvenient details of the arrangement.',
      ),
      (
        id: 'en_hl_2',
        source: 'Perfection · Vincenzo Latronico',
        section: 'Ch. 2',
        color: 'yellow',
        intent: 'Target Collocation',
        selected: true,
        text:
            'Their apartment looked curated to the point of sterility, yet they took this effortless aesthetic for granted as though it were simply the default texture of adult life.',
      ),
      (
        id: 'en_hl_3',
        source: 'The Economist · Finance & Economics',
        section: null,
        color: 'yellow',
        intent: 'Target Collocation',
        selected: false,
        text:
            'With inflation proving stubbornly sticky, policymakers have chosen to err on the side of caution rather than risk cutting rates prematurely.',
      ),
      (
        id: 'en_hl_4',
        source: 'The Sense of an Ending · Julian Barnes',
        section: 'Part I',
        color: 'red',
        intent: 'Natural Phrasing',
        selected: false,
        text:
            'History is that certainty produced at the point where the imperfections of memory meet the inadequacies of documentation.',
      ),
    ];

    for (final h in enInbox) {
      await db.into(db.inboxItems).insert(
            InboxItemsCompanion.insert(
              id: h.id,
              trackId: enTrackId,
              textContent: h.text,
              normalizedHash:
                  sha256Hex('${normalizeQuote(h.source)}|${normalizeQuote(h.text)}'),
              sourceTitle: Value(h.source),
              section: Value(h.section),
              rawColor: Value(h.color),
              intent: h.intent,
              sourceType: 'readest_json',
              isSelected: Value(h.selected),
              createdAt: now.subtract(const Duration(hours: 6)),
            ),
          );
    }

    // IT Readest Inbox
    final itInbox = [
      (
        id: 'it_hl_1',
        source: 'Le città invisibili · Italo Calvino',
        section: 'Le città e la memoria',
        color: 'blue',
        intent: 'Grammar Structure',
        selected: true,
        text:
            "La città non dice il suo passato, lo contiene come le linee d'una mano, scritto negli spigoli delle vie, nelle griglie delle finestre, benché nessuno si soffermi più a leggerlo.",
      ),
      (
        id: 'it_hl_2',
        source: 'La coscienza di Zeno · Italo Svevo',
        section: 'Il fumo',
        color: 'yellow',
        intent: 'Core Vocab',
        selected: true,
        text:
            'Mi ero ripromesso di smettere, ma finivo sempre per rendermi conto troppo tardi di quanto la mia risoluzione dipendesse da circostanze del tutto banali.',
      ),
      (
        id: 'it_hl_3',
        source: 'Internazionale · Saggi & Società',
        section: null,
        color: 'red',
        intent: 'RO → IT Watch',
        selected: false,
        text:
            "Attualmente il dibattito pubblico sembra aver perso la capacità di distinguere tra l'urgenza del momento e le trasformazioni strutturali di lungo periodo.",
      ),
    ];

    for (final h in itInbox) {
      await db.into(db.inboxItems).insert(
            InboxItemsCompanion.insert(
              id: h.id,
              trackId: itTrackId,
              textContent: h.text,
              normalizedHash:
                  sha256Hex('${normalizeQuote(h.source)}|${normalizeQuote(h.text)}'),
              sourceTitle: Value(h.source),
              section: Value(h.section),
              rawColor: Value(h.color),
              intent: h.intent,
              sourceType: 'readest_json',
              isSelected: Value(h.selected),
              createdAt: now.subtract(const Duration(hours: 8)),
            ),
          );
    }

    // JA Captures
    final jaInbox = [
      (
        id: 'ja_hl_1',
        source: 'Genki I',
        section: 'Ch. 3',
        color: 'yellow',
        intent: 'Core Phrase',
        selected: true,
        text: 'すみません、コーヒーをひとつください。お会計はカードでお願いします。',
      ),
      (
        id: 'ja_hl_2',
        source: 'Comprehensible Japanese',
        section: null,
        color: 'blue',
        intent: 'Grammar Pattern',
        selected: true,
        text: 'ここで写真を撮ってもいいですか？とてもきれいな庭ですね。',
      ),
      (
        id: 'ja_hl_3',
        source: 'Quick Capture',
        section: null,
        color: 'red',
        intent: 'Confusing / Ask Tutor',
        selected: false,
        text: '駅までどうやって行きますか？歩いて十分くらいかかりますか。',
      ),
    ];

    for (final h in jaInbox) {
      await db.into(db.inboxItems).insert(
            InboxItemsCompanion.insert(
              id: h.id,
              trackId: jaTrackId,
              textContent: h.text,
              normalizedHash:
                  sha256Hex('${normalizeQuote(h.source)}|${normalizeQuote(h.text)}'),
              sourceTitle: Value(h.source),
              section: Value(h.section),
              rawColor: Value(h.color),
              intent: h.intent,
              sourceType: 'manual',
              isSelected: Value(h.selected),
              createdAt: now.subtract(const Duration(hours: 4)),
            ),
          );
    }

    // Seed 14-day review logs & sessions so dot-matrix and heatmap come alive
    final enCards = await (db.select(db.fsrsCards)
          ..where((t) => t.trackId.equals(enTrackId)))
        .get();
    final itCards = await (db.select(db.fsrsCards)
          ..where((t) => t.trackId.equals(itTrackId)))
        .get();
    final jaCards = await (db.select(db.fsrsCards)
          ..where((t) => t.trackId.equals(jaTrackId)))
        .get();

    const enDailyReviews = [6, 9, 5, 4, 8, 11, 7, 12, 10, 6, 4, 8, 10, 9];
    const enDailySessions = [0, 1, 0, 1, 1, 1, 0, 1, 1, 0, 0, 1, 1, 1];
    for (var i = 0; i < 14; i++) {
      final day = now.subtract(Duration(days: 13 - i));
      for (var r = 0; r < enDailyReviews[i]; r++) {
        final c = enCards[r % enCards.length];
        await db.into(db.fsrsReviewLogs).insert(
              FsrsReviewLogsCompanion.insert(
                cardId: c.id,
                entryId: c.entryId,
                trackId: enTrackId,
                rating: 3,
                reviewAt: day.subtract(Duration(minutes: r * 3)),
                stateBefore: 2,
              ),
            );
      }
      if (enDailySessions[i] > 0) {
        await db.into(db.sessions).insert(
              SessionsCompanion.insert(
                trackId: enTrackId,
                summary: 'Demo English B2→C1 practice session',
                importedAt: day,
                promotionsCount: Value(i % 2),
                newItemsCount: const Value(2),
              ),
            );
      }
    }

    const itDailyReviews = [4, 6, 5, 3, 7, 8, 5, 9, 7, 4, 6, 8, 7, 8];
    const itDailySessions = [0, 1, 0, 0, 1, 1, 0, 1, 1, 0, 1, 1, 1, 1];
    for (var i = 0; i < 14; i++) {
      final day = now.subtract(Duration(days: 13 - i));
      for (var r = 0; r < itDailyReviews[i]; r++) {
        final c = itCards[r % itCards.length];
        await db.into(db.fsrsReviewLogs).insert(
              FsrsReviewLogsCompanion.insert(
                cardId: c.id,
                entryId: c.entryId,
                trackId: itTrackId,
                rating: 3,
                reviewAt: day.subtract(Duration(minutes: r * 3)),
                stateBefore: 2,
              ),
            );
      }
      if (itDailySessions[i] > 0) {
        await db.into(db.sessions).insert(
              SessionsCompanion.insert(
                trackId: itTrackId,
                summary: 'Demo Italian reactivation session',
                importedAt: day,
                promotionsCount: Value(i % 3 == 0 ? 1 : 0),
                interferencesCount: Value(i % 2),
              ),
            );
      }
    }

    const jaDailyReviews = [0, 0, 2, 4, 3, 5, 4, 6, 5, 7, 4, 6, 8, 7];
    const jaDailySessions = [0, 0, 1, 0, 1, 0, 1, 1, 0, 1, 0, 1, 1, 1];
    for (var i = 0; i < 14; i++) {
      final day = now.subtract(Duration(days: 13 - i));
      for (var r = 0; r < jaDailyReviews[i]; r++) {
        final c = jaCards[r % jaCards.length];
        await db.into(db.fsrsReviewLogs).insert(
              FsrsReviewLogsCompanion.insert(
                cardId: c.id,
                entryId: c.entryId,
                trackId: jaTrackId,
                rating: 3,
                reviewAt: day.subtract(Duration(minutes: r * 3)),
                stateBefore: 1,
              ),
            );
      }
      if (jaDailySessions[i] > 0) {
        await db.into(db.sessions).insert(
              SessionsCompanion.insert(
                trackId: jaTrackId,
                summary: 'Demo Japanese A0→A2 starter session',
                importedAt: day,
                newItemsCount: const Value(2),
              ),
            );
      }
    }

    // Add sparse older history for heatmap progression across 12 weeks
    for (var d = 14; d < 72; d += 3) {
      final day = now.subtract(Duration(days: d));
      await db.into(db.fsrsReviewLogs).insert(
            FsrsReviewLogsCompanion.insert(
              cardId: enCards.first.id,
              entryId: en1,
              trackId: enTrackId,
              rating: 3,
              reviewAt: day,
              stateBefore: 2,
            ),
          );
      if (d < 45) {
        await db.into(db.stateTransitions).insert(
              StateTransitionsCompanion.insert(
                entryId: d % 2 == 0 ? en2 : en3,
                fromState: const Value('passive_recognized'),
                toState: 'active_used',
                reason: 'llm_promotion',
                createdAt: day,
              ),
            );
      }
      await db.into(db.fsrsReviewLogs).insert(
            FsrsReviewLogsCompanion.insert(
              cardId: itCards.first.id,
              entryId: d % 2 == 0 ? it1 : it2,
              trackId: itTrackId,
              rating: 3,
              reviewAt: day,
              stateBefore: 2,
            ),
          );
      if (d < 32) {
        await db.into(db.fsrsReviewLogs).insert(
              FsrsReviewLogsCompanion.insert(
                cardId: jaCards.first.id,
                entryId: ja1,
                trackId: jaTrackId,
                rating: 3,
                reviewAt: day,
                stateBefore: 1,
              ),
            );
      }
    }
  });
}
