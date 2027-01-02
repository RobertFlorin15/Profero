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
    await db.delete(db.grammarReviewLogs).go();
    await db.delete(db.grammarCards).go();
    await db.delete(db.grammarExamples).go();
    await db.delete(db.grammarTopics).go();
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

    // Helper for seeding Grammar topics + contrast examples + varied FSRS drills
    Future<void> insertGrammar({
      required String trackId,
      required String canonical,
      required String title,
      required String cefr,
      required String category,
      required String state,
      required String formula,
      required String summary,
      required String contrastNote,
      required int sortOrder,
      required List<({String kind, String sentence, String? wrong, String? translation, String? pronunciation, String note})> examples,
      required List<({String type, String prompt, String cue, String answer, String? pronunciation, String? translation, String explanation, int dueOffsetMinutes})> drills,
    }) async {
      final created = now.subtract(Duration(days: 12 - (sortOrder % 5)));
      final topicId = await db.into(db.grammarTopics).insert(
            GrammarTopicsCompanion.insert(
              trackId: trackId,
              canonical: canonical,
              title: title,
              cefrLevel: Value(cefr),
              category: Value(category),
              state: Value(state),
              formula: Value(formula),
              summary: Value(summary),
              contrastNote: Value(contrastNote),
              sortOrder: Value(sortOrder),
              createdAt: created,
              updatedAt: now.subtract(const Duration(days: 1)),
              stateChangedAt: state == 'applied'
                  ? now.subtract(const Duration(days: 2))
                  : created,
            ),
          );
      for (final ex in examples) {
        await db.grammarDao.addExampleIfAbsent(
          topicId: topicId,
          kind: ex.kind,
          sentence: ex.sentence,
          wrongSentence: ex.wrong,
          translation: ex.translation,
          pronunciation: ex.pronunciation,
          note: ex.note,
          createdAt: created,
        );
      }
      for (final dr in drills) {
        await db.grammarDao.addDrillCardIfAbsent(
          topicId: topicId,
          trackId: trackId,
          exerciseType: dr.type,
          prompt: dr.prompt,
          cue: dr.cue,
          answer: dr.answer,
          pronunciation: dr.pronunciation,
          translation: dr.translation,
          explanation: dr.explanation,
          dueAt: now.add(Duration(minutes: dr.dueOffsetMinutes)),
        );
      }
    }

    // EN Grammar (Level Up: B2 -> C1)
    await insertGrammar(
      trackId: enTrackId,
      canonical: 'negative_adverbial_inversion',
      title: 'Negative Adverbial Inversion',
      cefr: 'C1',
      category: 'word_order',
      state: 'studying',
      formula: 'Never / Seldom / Not only + aux + S + V',
      summary:
          'Fronting a negative or restrictive adverbial forces subject-auxiliary inversion for crisp, emphatic editorial tone.',
      contrastNote:
          'Always invert the first auxiliary (or insert do/does/did) immediately after the fronted adverbial.',
      sortOrder: 0,
      examples: const [
        (
          kind: 'contrast',
          sentence: 'Never have I seen such a clean migration.',
          wrong: 'Never I have seen such a clean migration.',
          translation: null,
          pronunciation: null,
          note: 'Auxiliary "have" moves before the subject.',
        ),
        (
          kind: 'user_produced',
          sentence: 'Not only did we ship on time, we also cut memory usage.',
          wrong: null,
          translation: null,
          pronunciation: null,
          note: 'Produced naturally in session.',
        ),
      ],
      drills: const [
        (
          type: 'transform',
          prompt: 'I had rarely encountered a more stubborn regression.',
          cue: 'Start with "Rarely..."',
          answer: 'Rarely had I encountered a more stubborn regression.',
          pronunciation: null,
          translation: null,
          explanation: 'Move "had" before "I" after fronting "Rarely".',
          dueOffsetMinutes: -20,
        ),
        (
          type: 'error_fix',
          prompt: 'Not only the API slowed down, it dropped packets.',
          cue: 'Fix the inversion after "Not only"',
          answer: 'Not only did the API slow down, it dropped packets.',
          pronunciation: null,
          translation: null,
          explanation: 'Insert dummy auxiliary "did" and reset "slowed" to base form.',
          dueOffsetMinutes: -10,
        ),
      ],
    );

    await insertGrammar(
      trackId: enTrackId,
      canonical: 'cleft_sentences',
      title: 'It- & Wh-Cleft Sentences',
      cefr: 'C1',
      category: 'clause_linking',
      state: 'applied',
      formula: 'What + S + V + is / It is X that...',
      summary:
          'Splits a single clause to spotlight one piece of information with natural spoken or analytical emphasis.',
      contrastNote:
          'Prefer "What matters is..." over clunky fillers like "The thing that I want to say is...".',
      sortOrder: 1,
      examples: const [
        (
          kind: 'correct',
          sentence: 'What threw us off was the silent schema mismatch.',
          wrong: null,
          translation: null,
          pronunciation: null,
          note: 'Focuses the cause at the end of the clause.',
        ),
        (
          kind: 'user_produced',
          sentence: 'It is consistency that beats intensity over six months.',
          wrong: null,
          translation: null,
          pronunciation: null,
          note: 'Used cleanly during voice retelling.',
        ),
      ],
      drills: const [
        (
          type: 'transform',
          prompt: 'The delayed feedback frustrates beginners most.',
          cue: 'Rewrite as a Wh-cleft ("What...")',
          answer: 'What frustrates beginners most is the delayed feedback.',
          pronunciation: null,
          translation: null,
          explanation: 'Wh-cleft puts the new/key point after "is".',
          dueOffsetMinutes: 1440 * 3,
        ),
      ],
    );

    await insertGrammar(
      trackId: enTrackId,
      canonical: 'mixed_conditionals',
      title: 'Mixed Conditionals',
      cefr: 'B2',
      category: 'tense_aspect',
      state: 'queued',
      formula: 'If + past perfect, would + base verb',
      summary:
          'Links an unreal past condition to a present consequence (or a general trait to a past outcome).',
      contrastNote:
          'Do not mirror "would have" in the result clause when the consequence is true right now.',
      sortOrder: 2,
      examples: const [
        (
          kind: 'contrast',
          sentence: 'If we had kept backups, we would not be scrambling now.',
          wrong: 'If we had kept backups, we would not have scrambled now.',
          translation: null,
          pronunciation: null,
          note: 'Present result uses "would + base verb".',
        ),
      ],
      drills: const [
        (
          type: 'cloze',
          prompt: 'If I had taken Italian seriously at school, I _____ fluently today.',
          cue: 'speak · present result',
          answer: 'would speak',
          pronunciation: null,
          translation: null,
          explanation: 'Past condition + present state = would + base verb.',
          dueOffsetMinutes: 1440,
        ),
      ],
    );

    // IT Grammar (Reactivation: RO -> IT)
    await insertGrammar(
      trackId: itTrackId,
      canonical: 'congiuntivo_presente',
      title: 'Congiuntivo Presente',
      cefr: 'B1',
      category: 'mood_voice',
      state: 'studying',
      formula: 'penso / credo / benché + che + -i / -a',
      summary:
          'Required after verbs of opinion, doubt, emotion, and concessive connectors like benché or nonostante.',
      contrastNote:
          'RO: uses indicative after "cred că" — Italian switches to congiuntivo ("credo che sia", not "*è").',
      sortOrder: 0,
      examples: const [
        (
          kind: 'contrast',
          sentence: 'Penso che tu abbia perfettamente ragione.',
          wrong: 'Penso che hai perfettamente ragione.',
          translation: 'I think you are completely right.',
          pronunciation: null,
          note: 'Opinion trigger "penso che" takes congiuntivo.',
        ),
        (
          kind: 'correct',
          sentence: 'Benché sia tardi, preferisco finire questa pagina.',
          wrong: null,
          translation: 'Although it is late, I prefer to finish this page.',
          pronunciation: null,
          note: 'Concessive "benché" always triggers congiuntivo.',
        ),
      ],
      drills: const [
        (
          type: 'conjugate',
          prompt: 'Credo che Marco _____ (essere) già partito.',
          cue: 'essere · 3rd sg. congiuntivo presente',
          answer: 'sia',
          pronunciation: null,
          translation: 'I believe Marco has already left.',
          explanation: 'Belief verb "credo che" selects congiuntivo "sia".',
          dueOffsetMinutes: -25,
        ),
        (
          type: 'transform',
          prompt: 'Anche se piove, usciamo lo stesso.',
          cue: 'Replace "Anche se" with "Benché"',
          answer: 'Benché piova, usciamo lo stesso.',
          pronunciation: null,
          translation: 'Even though it is raining, we are going out anyway.',
          explanation: '"Benché" requires congiuntivo presente "piova".',
          dueOffsetMinutes: -15,
        ),
        (
          type: 'error_fix',
          prompt: 'Non sono sicuro che lei capisce il contesto.',
          cue: 'RO → IT mood trap',
          answer: 'Non sono sicuro che lei capisca il contesto.',
          pronunciation: null,
          translation: "I'm not sure she understands the context.",
          explanation: 'Uncertainty takes congiuntivo "capisca", not indicative "capisce".',
          dueOffsetMinutes: -5,
        ),
      ],
    );

    await insertGrammar(
      trackId: itTrackId,
      canonical: 'periodo_ipotetico_3',
      title: 'Periodo Ipotetico (III Tipo)',
      cefr: 'B2',
      category: 'mood_voice',
      state: 'queued',
      formula: 'Se + congiuntivo trapassato, cond. passato',
      summary:
          'Expresses unreal past conditions and hypothetical outcomes that never happened.',
      contrastNote:
          'RO: never use conditional in the "se" clause (*se avrei saputo) — always congiuntivo trapassato.',
      sortOrder: 1,
      examples: const [
        (
          kind: 'contrast',
          sentence: 'Se lo avessi saputo, sarei venuto prima.',
          wrong: 'Se lo avrei saputo, sarei venuto prima.',
          translation: 'If I had known, I would have come earlier.',
          pronunciation: null,
          note: '"Se" takes congiuntivo trapassato, main clause takes condizionale passato.',
        ),
      ],
      drills: const [
        (
          type: 'conjugate',
          prompt: 'Se _____ (studiare) di più, avremmo passato l’esame.',
          cue: 'studiare · 1st pl. cong. trapassato',
          answer: 'avessimo studiato',
          pronunciation: null,
          translation: 'If we had studied more, we would have passed the exam.',
          explanation: 'After "se" in type-3 conditionals, use congiuntivo trapassato.',
          dueOffsetMinutes: 1440,
        ),
      ],
    );

    await insertGrammar(
      trackId: itTrackId,
      canonical: 'pronomi_combinati',
      title: 'Pronomi Combinati',
      cefr: 'B2',
      category: 'pronouns',
      state: 'studying',
      formula: 'mi/ti/gli/ci/vi → me/te/glie/ce/ve + lo/la/li/le/ne',
      summary:
          'Combines an indirect object pronoun with a direct object pronoun or "ne"; indirect always comes first and shifts -i to -e.',
      contrastNote:
          'Unlike Romanian fused forms, Italian combines gli/le + lo/la into one word: "glielo / gliela".',
      sortOrder: 2,
      examples: const [
        (
          kind: 'correct',
          sentence: 'Te lo spiego subito appena arrivo.',
          wrong: null,
          translation: "I'll explain it to you right away when I arrive.",
          pronunciation: null,
          note: 'ti + lo → te lo.',
        ),
      ],
      drills: const [
        (
          type: 'cloze',
          prompt: 'Hai visto il mio quaderno? Puoi _____ subito?',
          cue: 'pass it to me · mi + lo (attached)',
          answer: 'passarmelo',
          pronunciation: null,
          translation: 'Have you seen my notebook? Can you pass it to me right away?',
          explanation: 'mi + lo attaches to the infinitive as "-melo".',
          dueOffsetMinutes: -8,
        ),
      ],
    );

    await insertGrammar(
      trackId: itTrackId,
      canonical: 'stare_gerundio',
      title: 'Stare + Gerundio',
      cefr: 'A2',
      category: 'tense_aspect',
      state: 'applied',
      formula: 'stare (pres./impf.) + V-ando / -endo',
      summary:
          'Highlights an action actively unfolding at the exact moment of speech, sharper than simple present.',
      contrastNote:
          'Cannot be used with stative verbs (*sto sapendo) or repeated habits (*sto andando in palestra ogni lunedì).',
      sortOrder: 3,
      examples: const [
        (
          kind: 'user_produced',
          sentence: 'Sto leggendo un saggio molto interessante sull’architettura.',
          wrong: null,
          translation: 'I am reading a very interesting essay on architecture.',
          pronunciation: null,
          note: 'Ongoing activity in progress.',
        ),
      ],
      drills: const [
        (
          type: 'cloze',
          prompt: 'Scusa, non posso rispondere ora: _____ un caffè con Luca.',
          cue: 'bere · in progress right now',
          answer: 'sto bevendo',
          pronunciation: null,
          translation: "Sorry, I can't answer right now: I'm having a coffee with Luca.",
          explanation: 'Use irregular gerund stem "bev-" → "sto bevendo".',
          dueOffsetMinutes: 1440 * 4,
        ),
      ],
    );

    // JA Grammar (Beginner: A0 -> A2, non-Latin)
    await insertGrammar(
      trackId: jaTrackId,
      canonical: 'te_mo_ii_desu_ka',
      title: 'Polite Permission 〜てもいいですか',
      cefr: 'A1',
      category: 'politeness',
      state: 'studying',
      formula: 'V-て + もいいですか',
      summary:
          'Polite everyday structure for asking permission in shops, museums, trains, or cafes.',
      contrastNote:
          'Remember consonant sound changes in the -te form (e.g., 撮る → 撮って, not *撮るて).',
      sortOrder: 0,
      examples: const [
        (
          kind: 'contrast',
          sentence: 'ここで写真を撮ってもいいですか？',
          wrong: 'ここで写真を撮るてもいいですか？',
          translation: 'May I take a photo here?',
          pronunciation: 'koko de shashin o totte mo ii desu ka?',
          note: 'Godan verb 撮る (toru) becomes 撮って (totte).',
        ),
      ],
      drills: const [
        (
          type: 'error_fix',
          prompt: 'ここで写真を撮るてもいいですか？',
          cue: 'Fix the -te form of 撮る (toru)',
          answer: 'ここで写真を撮ってもいいですか？',
          pronunciation: 'koko de shashin o totte mo ii desu ka?',
          translation: 'May I take a photo here?',
          explanation: 'る-ending godan verb 撮る conjugates to 撮って before もいいですか.',
          dueOffsetMinutes: -18,
        ),
        (
          type: 'conjugate',
          prompt: '窓を_____もいいですか？ (開ける)',
          cue: '開ける (akeru) · -te form',
          answer: '開けて',
          pronunciation: 'akete',
          translation: 'May I open the window?',
          explanation: 'Ichidan verb 開ける drops る and adds て.',
          dueOffsetMinutes: -8,
        ),
      ],
    );

    await insertGrammar(
      trackId: jaTrackId,
      canonical: 'tai_desu',
      title: 'Wanting to Do 〜たいです',
      cefr: 'A1',
      category: 'clause_linking',
      state: 'queued',
      formula: 'V-stem + たいです',
      summary:
          'Expresses the speaker’s own desire to do an action. Conjugates like an i-adjective.',
      contrastNote:
          'Use only for your own desires (or direct questions), not third-person statements.',
      sortOrder: 1,
      examples: const [
        (
          kind: 'correct',
          sentence: '来月、京都に行きたいです。',
          wrong: null,
          translation: 'I want to go to Kyoto next month.',
          pronunciation: 'raigetsu, Kyōto ni ikitai desu.',
          note: '行き (iki) + たいです.',
        ),
      ],
      drills: const [
        (
          type: 'cloze',
          prompt: '京都でラーメンを_____です。',
          cue: '食べる (taberu) · want to eat',
          answer: '食べたい',
          pronunciation: 'tabetai',
          translation: 'I want to eat ramen in Kyoto.',
          explanation: 'Drop る from 食べる and attach たい.',
          dueOffsetMinutes: 1440,
        ),
      ],
    );

    await insertGrammar(
      trackId: jaTrackId,
      canonical: 'particles_wa_ga',
      title: 'Particles は vs が',
      cefr: 'A1',
      category: 'particles_cases',
      state: 'queued',
      formula: 'Topic + は · New / Focus subject + が',
      summary:
          'は frames what the sentence is about; が spotlights new information, question words, or existence/ability.',
      contrastNote:
          'Question words (誰, 何, どこ) take が, never は (*誰は来ましたか).',
      sortOrder: 2,
      examples: const [
        (
          kind: 'contrast',
          sentence: '誰が来ましたか？',
          wrong: '誰は来ましたか？',
          translation: 'Who came?',
          pronunciation: 'dare ga kimashita ka?',
          note: 'Interrogative subjects always take が.',
        ),
      ],
      drills: const [
        (
          type: 'cloze',
          prompt: 'あそこに猫_____います。',
          cue: 'particle marking newly noticed subject',
          answer: 'が',
          pronunciation: 'ga',
          translation: 'There is a cat over there.',
          explanation: 'Existence sentences with いる/ある introduce new subjects with が.',
          dueOffsetMinutes: 1440 * 2,
        ),
      ],
    );
  });
}
