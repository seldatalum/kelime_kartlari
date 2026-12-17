import 'package:flutter/material.dart';
import '../models/grammar_topic.dart';

const _navy = Color(0xFF2C3E50);
const _rust = Color(0xFFB33A3A);
const _mustard = Color(0xFFC9A227);
const _olive = Color(0xFF7A8B5C);

final List<GrammarTopic> grammarTopics = [
  // ---------- Verb tables (reference) ----------
    GrammarTopic(
    id: 'regular_verbs',
    title: 'Düzenli Fiiller (Regular Verbs)',
    subtitle: 'V2 ve V3 hali aynı, -ed eklenir',
    icon: Icons.autorenew_rounded,
    accent: _olive,
    sections: const [
      TopicSection(
        heading: 'Kural',
        explanation:
            'Fiil sonuna genelde -ed eklenir. Fiil "e" ile bitiyorsa sadece -d eklenir '
            '(like → liked). Fiil sessiz harf + y ile bitiyorsa y, i olur (study → studied). '
            'Tek heceli, sessiz-sesli-sessiz ile biten fiillerde son harf ikizlenir (stop → stopped).',
      ),
    ],
    verbTable: [
      VerbEntry('work', 'worked', 'worked', 'çalışmak'),
      VerbEntry('play', 'played', 'played', 'oynamak'),
      VerbEntry('watch', 'watched', 'watched', 'izlemek'),
      VerbEntry('help', 'helped', 'helped', 'yardım etmek'),
      VerbEntry('live', 'lived', 'lived', 'yaşamak'),
      VerbEntry('study', 'studied', 'studied', 'çalışmak/okumak'),
      VerbEntry('stop', 'stopped', 'stopped', 'durmak'),
      VerbEntry('open', 'opened', 'opened', 'açmak'),
      VerbEntry('close', 'closed', 'closed', 'kapatmak'),
      VerbEntry('walk', 'walked', 'walked', 'yürümek'),
      VerbEntry('talk', 'talked', 'talked', 'konuşmak'),
      VerbEntry('ask', 'asked', 'asked', 'sormak'),
      VerbEntry('call', 'called', 'called', 'aramak'),
      VerbEntry('like', 'liked', 'liked', 'hoşlanmak'),
      VerbEntry('use', 'used', 'used', 'kullanmak'),
      VerbEntry('need', 'needed', 'needed', 'ihtiyaç duymak'),
      VerbEntry('decide', 'decided', 'decided', 'karar vermek'),
      VerbEntry('carry', 'carried', 'carried', 'taşımak'),
      VerbEntry('try', 'tried', 'tried', 'denemek'),
      VerbEntry('cry', 'cried', 'cried', 'ağlamak'),
      VerbEntry('plan', 'planned', 'planned', 'planlamak'),
      VerbEntry('travel', 'travelled', 'travelled', 'seyahat etmek'),
      VerbEntry('prefer', 'preferred', 'preferred', 'tercih etmek'),
      VerbEntry('offer', 'offered', 'offered', 'teklif etmek'),
      VerbEntry('happen', 'happened', 'happened', 'olmak (olayın olması)'),
      VerbEntry('change', 'changed', 'changed', 'değiştirmek'),
      VerbEntry('move', 'moved', 'moved', 'hareket etmek'),
      VerbEntry('believe', 'believed', 'believed', 'inanmak'),
      VerbEntry('continue', 'continued', 'continued', 'devam etmek'),
      VerbEntry('follow', 'followed', 'followed', 'takip etmek'),
      VerbEntry('create', 'created', 'created', 'yaratmak'),
      VerbEntry('remember', 'remembered', 'remembered', 'hatırlamak'),
      VerbEntry('answer', 'answered', 'answered', 'cevap vermek'),
      VerbEntry('arrive', 'arrived', 'arrived', 'varmak'),
      VerbEntry('explain', 'explained', 'explained', 'açıklamak'),
      VerbEntry('prepare', 'prepared', 'prepared', 'hazırlamak'),
      VerbEntry('produce', 'produced', 'produced', 'üretmek'),
      VerbEntry('receive', 'received', 'received', 'almak'),
      VerbEntry('return', 'returned', 'returned', 'geri dönmek'),
      VerbEntry('start', 'started', 'started', 'başlamak'),
      VerbEntry('finish', 'finished', 'finished', 'bitirmek'),
      VerbEntry('watch', 'watched', 'watched', 'izlemek'),
      VerbEntry('cook', 'cooked', 'cooked', 'pişirmek'),
      VerbEntry('clean', 'cleaned', 'cleaned', 'temizlemek'),
      VerbEntry('listen', 'listened', 'listened', 'dinlemek'),
      VerbEntry('learn', 'learned', 'learned', 'öğrenmek'),
      VerbEntry('wait', 'waited', 'waited', 'beklemek'),
      VerbEntry('visit', 'visited', 'visited', 'ziyaret etmek'),
      VerbEntry('enjoy', 'enjoyed', 'enjoyed', 'keyif almak'),
      VerbEntry('agree', 'agreed', 'agreed', 'aynı fikirde olmak'),
      VerbEntry('worry', 'worried', 'worried', 'endişelenmek'),
    ],
  ),
  GrammarTopic(
    id: 'irregular_verbs',
    title: 'Düzensiz Fiiller (Irregular Verbs)',
    subtitle: 'V2 ve V3 hali kuralsız, ezberlenir',
    icon: Icons.shuffle_rounded,
    accent: _rust,
    sections: const [
      TopicSection(
        heading: 'Kural',
        explanation:
            'Bu fiillerin geçmiş zaman (V2) ve sıfat-fiil (V3) hali kurala uymaz, her biri '
            'farklı şekilde çekimlenir. En sık kullanılan fiillerin çoğu düzensizdir, bu yüzden '
            'ezberlemek gerekir.',
      ),
    ],
    verbTable: [
      VerbEntry('arise', 'arose', 'arisen', 'ortaya çıkmak, doğmak'),
      VerbEntry('awake', 'awoke', 'awoken', 'uyanmak'),
      VerbEntry('be', 'was/were', 'been', 'olmak'),
      VerbEntry('bear', 'bore', 'borne', 'taşımak, katlanmak'),
      VerbEntry('beat', 'beat', 'beaten', 'dövmek, yenmek'),
      VerbEntry('become', 'became', 'become', 'olmak (hale gelmek)'),
      VerbEntry('begin', 'began', 'begun', 'başlamak'),
      VerbEntry('bend', 'bent', 'bent', 'bükmek, eğilmek'),
      VerbEntry('bet', 'bet', 'bet', 'bahis yapmak'),
      VerbEntry('bid', 'bid/bade', 'bid/bidden', 'teklif vermek, emretmek'),
      VerbEntry('bind', 'bound', 'bound', 'bağlamak, ciltlemek'),
      VerbEntry('bite', 'bit', 'bitten', 'ısırmak'),
      VerbEntry('bleed', 'bled', 'bled', 'kanamak'),
      VerbEntry('blow', 'blew', 'blown', 'üflemek, (rüzgar) esmek'),
      VerbEntry('break', 'broke', 'broken', 'kırmak'),
      VerbEntry('breed', 'bred', 'bred', 'yetiştirmek, üremek'),
      VerbEntry('bring', 'brought', 'brought', 'getirmek'),
      VerbEntry('broadcast', 'broadcast', 'broadcast', 'yayın yapmak'),
      VerbEntry('build', 'built', 'built', 'inşa etmek'),
      VerbEntry('burn', 'burnt/burned', 'burnt/burned', 'yanmak, yakmak'),
      VerbEntry('burst', 'burst', 'burst', 'patlamak, infilak etmek'),
      VerbEntry('buy', 'bought', 'bought', 'satın almak'),
      VerbEntry('catch', 'caught', 'caught', 'yakalamak, tutmak'),
      VerbEntry('choose', 'chose', 'chosen', 'seçmek'),
      VerbEntry('cling', 'clung', 'clung', 'yapışmak, sarılmak'),
      VerbEntry('come', 'came', 'come', 'gelmek'),
      VerbEntry('cost', 'cost', 'cost', 'maliyeti olmak'),
      VerbEntry('creep', 'crept', 'crept', 'sürünmek, sessizce gitmek'),
      VerbEntry('cut', 'cut', 'cut', 'kesmek'),
      VerbEntry('deal', 'dealt', 'dealt', 'pazarlık etmek, ele almak'),
      VerbEntry('dig', 'dug', 'dug', 'kazmak'),
      VerbEntry('do', 'did', 'done', 'yapmak'),
      VerbEntry('draw', 'drew', 'drawn', 'çizmek, (perde) çekmek'),
      VerbEntry('dream', 'dreamt/dreamed', 'dreamt/dreamed', 'rüya görmek'),
      VerbEntry('drink', 'drank', 'drunk', 'içmek'),
      VerbEntry('drive', 'drove', 'driven', 'araç kullanmak, sürmek'),
      VerbEntry('eat', 'ate', 'eaten', 'yemek yemek'),
      VerbEntry('fall', 'fell', 'fallen', 'düşmek'),
      VerbEntry('feed', 'fed', 'fed', 'beslemek'),
      VerbEntry('feel', 'felt', 'felt', 'hissetmek'),
      VerbEntry('fight', 'fought', 'fought', 'kavga etmek, savaşmak'),
      VerbEntry('find', 'found', 'found', 'bulmak'),
      VerbEntry('flee', 'fled', 'fled', 'kaçmak, sıvışmak'),
      VerbEntry('fly', 'flew', 'flown', 'uçmak'),
      VerbEntry('forbid', 'forbade', 'forbidden', 'yasaklamak'),
      VerbEntry('forget', 'forgot', 'forgotten', 'unutmak'),
      VerbEntry('forgive', 'forgave', 'forgiven', 'affetmek'),
      VerbEntry('freeze', 'froze', 'frozen', 'donmak, dondurmak'),
      VerbEntry('get', 'got', 'got/gotten', 'almak, elde etmek'),
      VerbEntry('give', 'gave', 'given', 'vermek'),
      VerbEntry('go', 'went', 'gone', 'gitmek'),
      VerbEntry('grind', 'ground', 'ground', 'öğütmek, ezmek'),
      VerbEntry('grow', 'grew', 'grown', 'büyümek, yetiştirmek'),
      VerbEntry('hang', 'hung/hanged', 'hung/hanged', 'asmak (hanged: idam etmek)'),
      VerbEntry('have', 'had', 'had', 'sahip olmak'),
      VerbEntry('hear', 'heard', 'heard', 'duymak, işitmek'),
      VerbEntry('hide', 'hid', 'hidden', 'saklamak, gizlenmek'),
      VerbEntry('hit', 'hit', 'hit', 'vurmak, çarpmak'),
      VerbEntry('hold', 'held', 'held', 'tutmak, düzenlemek'),
      VerbEntry('hurt', 'hurt', 'hurt', 'incitmek, zarar vermek'),
      VerbEntry('keep', 'kept', 'kept', 'saklamak, tutmak'),
      VerbEntry('kneel', 'knelt', 'knelt', 'diz çökmek'),
      VerbEntry('knit', 'knit/knitted', 'knit/knitted', 'örgü örmek'),
      VerbEntry('know', 'knew', 'known', 'bilmek, tanımak'),
      VerbEntry('lay', 'laid', 'laid', 'sermek, yatırmak, (yumurta) bırakmak'),
      VerbEntry('lead', 'led', 'led', 'liderlik etmek, yönlendirmek'),
      VerbEntry('lean', 'leant/leaned', 'leant/leaned', 'yaslanmak, eğilmek'),
      VerbEntry('leap', 'leapt/leaped', 'leapt/leaped', 'sıçramak, atlamak'),
      VerbEntry('leave', 'left', 'left', 'ayrılmak, terk etmek'),
      VerbEntry('lend', 'lent', 'lent', 'ödünç vermek'),
      VerbEntry('let', 'let', 'let', 'izin vermek, bırakmak'),
      VerbEntry('lie', 'lay', 'lain', 'uzanmak, yatmak (NOT: yalan söylemek)'),
      VerbEntry('light', 'lit/lighted', 'lit/lighted', 'yakmak, aydınlatmak'),
      VerbEntry('lose', 'lost', 'lost', 'kaybetmek'),
      VerbEntry('make', 'made', 'made', 'yapmak, üretmek'),
      VerbEntry('mean', 'meant', 'meant', 'anlamına gelmek, demek istemek'),
      VerbEntry('meet', 'met', 'met', 'karşılaşmak, tanışmak'),
      VerbEntry('mow', 'mowed', 'mown/mowed', 'çim biçmek'),
      VerbEntry('pay', 'paid', 'paid', 'ödemek'),
      VerbEntry('put', 'put', 'put', 'koymak'),
      VerbEntry('quit', 'quit', 'quit', 'bırakmak, ayrılmak (ABD)'),
      VerbEntry('read', 'read', 'read', 'okumak (okunuşu: red)'),
      VerbEntry('rid', 'rid', 'rid', 'kurtulmak, arındırmak'),
      VerbEntry('ride', 'rode', 'ridden', 'binmek (ata, bisiklete)'),
      VerbEntry('ring', 'rang', 'rung', 'çalmak (zil), telefon etmek'),
      VerbEntry('rise', 'rose', 'risen', 'doğmak (güneş), yükselmek'),
      VerbEntry('run', 'ran', 'run', 'koşmak, işletmek'),
      VerbEntry('saw', 'sawed', 'sawed/sawn', 'testereyle kesmek'),
      VerbEntry('say', 'said', 'said', 'söylemek, demek'),
      VerbEntry('see', 'saw', 'seen', 'görmek'),
      VerbEntry('seek', 'sought', 'sought', 'aramak, arayışında olmak'),
      VerbEntry('sell', 'sold', 'sold', 'satmak'),
      VerbEntry('send', 'sent', 'sent', 'göndermek'),
      VerbEntry('set', 'set', 'set', 'kurmak, ayarlamak, (güneş) batmak'),
      VerbEntry('sew', 'sewed', 'sewn/sewed', 'dikmek (nakış/iplikle)'),
      VerbEntry('shake', 'shook', 'shaken', 'sallamak, sarsmak'),
      VerbEntry('shear', 'sheared', 'shorn/sheared', 'kırkmak (koyun)'),
      VerbEntry('shed', 'shed', 'shed', 'dökmek (kan, gözyaşı), atmak'),
      VerbEntry('shine', 'shone', 'shone', 'parlamak, ışık saçmak'),
      VerbEntry('shoot', 'shot', 'shot', 'vurmak (silahla), çekmek (film)'),
      VerbEntry('show', 'showed', 'shown', 'göstermek'),
      VerbEntry('shrink', 'shrank', 'shrunk', 'çekmek, küçülmek'),
      VerbEntry('shut', 'shut', 'shut', 'kapatmak'),
      VerbEntry('sing', 'sang', 'sung', 'şarkı söylemek'),
      VerbEntry('sink', 'sank', 'sunk', 'batmak'),
      VerbEntry('sit', 'sat', 'sat', 'oturmak'),
      VerbEntry('slay', 'slew', 'slain', 'öldürmek, katletmek (edebi)'),
      VerbEntry('sleep', 'slept', 'slept', 'uyumak'),
      VerbEntry('slide', 'slid', 'slid', 'kaymak, süzülmek'),
      VerbEntry('sling', 'slung', 'slung', 'fırlatmak, atmak'),
      VerbEntry('smell', 'smelt/smelled', 'smelt/smelled', 'kokmak, koklamak'),
      VerbEntry('speak', 'spoke', 'spoken', 'konuşmak'),
      VerbEntry('spend', 'spent', 'spent', 'harcamak, geçirmek (zaman)'),
      VerbEntry('spill', 'spilt/spilled', 'spilt/spilled', 'dökmek (sıvı)'),
      VerbEntry('spin', 'spun', 'spun', 'eğirmek, döndürmek'),
      VerbEntry('spit', 'spat', 'spat', 'tükürmek'),
      VerbEntry('split', 'split', 'split', 'bölmek, yarmak'),
      VerbEntry('spread', 'spread', 'spread', 'yaymak, sermek'),
      VerbEntry('spring', 'sprang', 'sprung', 'sıçramak, fırlamak'),
      VerbEntry('stand', 'stood', 'stood', 'ayakta durmak, katlanmak'),
      VerbEntry('steal', 'stole', 'stolen', 'çalmak, hırsızlık yapmak'),
      VerbEntry('stick', 'stuck', 'stuck', 'saplamak, yapıştırmak, takılı kalmak'),
      VerbEntry('sting', 'stung', 'stung', 'sokmak (arı, böcek)'),
      VerbEntry('stink', 'stank', 'stunk', 'kokmak, kötü koku yaymak'),
      VerbEntry('strike', 'struck', 'struck', 'vurmak, çarpmak (greve gitmek)'),
      VerbEntry('swear', 'swore', 'sworn', 'yemin etmek, küfretmek'),
      VerbEntry('sweep', 'swept', 'swept', 'süpürmek'),
      VerbEntry('swim', 'swam', 'swum', 'yüzmek'),
      VerbEntry('swing', 'swung', 'swung', 'sallamak, sallanmak'),
      VerbEntry('take', 'took', 'taken', 'almak, götürmek'),
      VerbEntry('teach', 'taught', 'taught', 'öğretmek'),
      VerbEntry('tear', 'tore', 'torn', 'yırtmak, yırtılmak'),
      VerbEntry('tell', 'told', 'told', 'söylemek, anlatmak'),
      VerbEntry('think', 'thought', 'thought', 'düşünmek, sanmak'),
      VerbEntry('throw', 'threw', 'thrown', 'fırlatmak, atmak'),
      VerbEntry('thrust', 'thrust', 'thrust', 'itmek, sokmak'),
      VerbEntry('tread', 'trod', 'trodden/trod', 'basmak, çiğnemek'),
      VerbEntry('understand', 'understood', 'understood', 'anlamak'),
      VerbEntry('wake', 'woke', 'woken', 'uyanmak, uyandırmak'),
      VerbEntry('wear', 'wore', 'worn', 'giymek, takmak (eşya)'),
      VerbEntry('weave', 'wove', 'woven', 'dokumak (kumaş)'),
      VerbEntry('wed', 'wed/wedded', 'wed/wedded', 'evlenmek, evlendirmek'),
      VerbEntry('weep', 'wept', 'wept', 'ağlamak, sızlamak'),
      VerbEntry('win', 'won', 'won', 'kazanmak'),
      VerbEntry('wind', 'wound', 'wound', 'sarmak, kurmak (saat), dolanmak'),
      VerbEntry('withdraw', 'withdrew', 'withdrawn', 'geri çekmek, para çekmek'),
      VerbEntry('wring', 'wrung', 'wrung', 'burmak, sıkmak'),
      VerbEntry('write', 'wrote', 'written', 'yazmak'),
    ],
  ),

  // ---------- 1-16: Present / Past / Perfect tenses ----------
  GrammarTopic(
    id: 't01_present_continuous',
    title: 'Present Continuous',
    subtitle: 'I am doing',
    icon: Icons.autorenew_rounded,
    accent: _navy,
    sections: const [
      TopicSection(
        heading: 'Kullanım',
        formula: 'am/is/are + V-ing',
        explanation:
            'Konuşma anında devam etmekte olan, geçici bir eylemi anlatır.',
        examples: [
          'I am reading a book right now.',
          'They are building a new house this year.',
        ],
      ),
    ],
  ),
  GrammarTopic(
    id: 't02_present_simple',
    title: 'Present Simple',
    subtitle: 'I do',
    icon: Icons.check_rounded,
    accent: _rust,
    sections: const [
      TopicSection(
        heading: 'Kullanım',
        formula: 'V1 (he/she/it + s/es)',
        explanation: 'Alışkanlıkları, rutinleri ve genel doğruları anlatır.',
        examples: ['I get up at seven every morning.', 'Water boils at 100°C.'],
      ),
    ],
  ),
  GrammarTopic(
    id: 't03_pc_vs_ps_1',
    title: 'Present Continuous and Present Simple 1',
    subtitle: 'I am doing / I do',
    icon: Icons.compare_arrows_rounded,
    accent: _mustard,
    sections: const [
      TopicSection(
        heading: 'Temel fark',
        explanation:
            'Continuous, şu anda süren geçici bir durumu; simple ise kalıcı, tekrar eden bir durumu anlatır.',
        examples: [
          'I am living with my parents at the moment. (geçici)',
          'I live in Konya. (kalıcı)',
        ],
      ),
    ],
  ),
  GrammarTopic(
    id: 't04_pc_vs_ps_2',
    title: 'Present Continuous and Present Simple 2',
    subtitle: 'State (durum) fiilleri',
    icon: Icons.compare_arrows_rounded,
    accent: _olive,
    sections: const [
      TopicSection(
        heading: 'Continuous almayan fiiller',
        explanation:
            'like, love, hate, want, need, know, believe, understand, remember, belong gibi '
            'durum bildiren fiiller genellikle continuous formda kullanılmaz.',
        examples: [
          'I need some help now. (NOT: I am needing)',
          'She understands the rule.',
        ],
      ),
    ],
  ),
  GrammarTopic(
    id: 't05_past_simple',
    title: 'Past Simple',
    subtitle: 'I did',
    icon: Icons.history_rounded,
    accent: _navy,
    sections: const [
      TopicSection(
        heading: 'Kullanım',
        formula: 'V2',
        explanation:
            'Geçmişte belirli bir zamanda tamamlanmış eylemler için kullanılır.',
        examples: ['I called her yesterday.', 'We moved to this city in 2020.'],
      ),
    ],
  ),
  GrammarTopic(
    id: 't06_past_continuous',
    title: 'Past Continuous',
    subtitle: 'I was doing',
    icon: Icons.hourglass_bottom_rounded,
    accent: _rust,
    sections: const [
      TopicSection(
        heading: 'Kullanım',
        formula: 'was/were + V-ing',
        explanation:
            'Geçmişte belirli bir anda devam eden, genellikle başka bir eylem tarafından bölünen eylemi anlatır.',
        examples: [
          'I was sleeping when you called.',
          'They were driving to work during the storm.',
        ],
      ),
    ],
  ),
  GrammarTopic(
    id: 't07_present_perfect_1',
    title: 'Present Perfect 1',
    subtitle: 'I have done',
    icon: Icons.check_circle_outline_rounded,
    accent: _mustard,
    sections: const [
      TopicSection(
        heading: 'Kullanım',
        formula: 'have/has + V3',
        explanation:
            'Zamanı önemli olmayan ya da şimdiyle bağlantılı, geçmişte olmuş bir eylemi anlatır.',
        examples: ['I have lost my wallet.', 'Have you ever tried sushi?'],
      ),
    ],
  ),
  GrammarTopic(
    id: 't08_present_perfect_2',
    title: 'Present Perfect 2',
    subtitle: 'just / already / yet / since / for',
    icon: Icons.timeline_rounded,
    accent: _olive,
    sections: const [
      TopicSection(
        heading: 'Kullanım',
        examples: [
          'I have just arrived home.',
          'She has already finished the report.',
          'Have you done your homework yet?',
        ],
      ),
    ],
  ),
  GrammarTopic(
    id: 't09_present_perfect_continuous',
    title: 'Present Perfect Continuous',
    subtitle: 'I have been doing',
    icon: Icons.all_inclusive_rounded,
    accent: _navy,
    sections: const [
      TopicSection(
        heading: 'Kullanım',
        formula: 'have/has been + V-ing',
        explanation:
            'Geçmişte başlayıp hâlâ süren, ya da yeni bitmiş bir eylemin sürecine vurgu yapar.',
        examples: [
          'I have been waiting for an hour.',
          'It has been raining since morning.',
        ],
      ),
    ],
  ),
  GrammarTopic(
    id: 't10_ppc_vs_pp',
    title: 'Present Perfect Continuous and Simple',
    subtitle: 'have been doing / have done',
    icon: Icons.swap_vert_rounded,
    accent: _rust,
    sections: const [
      TopicSection(
        heading: 'Fark',
        explanation:
            'Continuous, sürece; simple ise sonuca/tamamlanmaya odaklanır.',
        examples: [
          'I have been painting the fence. (süreç, henüz bitmemiş olabilir)',
          'I have painted the fence. (bitti)',
        ],
      ),
    ],
  ),
  GrammarTopic(
    id: 't11_how_long_have_you_been',
    title: 'How long have you (been) …?',
    subtitle: 'Süre sormak',
    icon: Icons.help_outline_rounded,
    accent: _mustard,
    sections: const [
      TopicSection(
        heading: 'Örnekler',
        examples: [
          'How long have you known him?',
          'How long have you been learning English?',
        ],
      ),
    ],
  ),
  GrammarTopic(
    id: 't12_for_since_howlong',
    title: 'For and Since / How long …?',
    subtitle: 'Süre uzunluğu ve başlangıç noktası',
    icon: Icons.schedule_rounded,
    accent: _olive,
    sections: const [
      TopicSection(
        heading: 'for — süre uzunluğu',
        examples: ['for three years', 'for a long time'],
      ),
      TopicSection(
        heading: 'since — başlangıç noktası',
        examples: ['since 2019', 'since I moved here'],
      ),
    ],
  ),
  GrammarTopic(
    id: 't13_pp_vs_past_1',
    title: 'Present Perfect and Past 1',
    subtitle: 'I have done / I did',
    icon: Icons.compare_rounded,
    accent: _navy,
    sections: const [
      TopicSection(
        heading: 'Fark',
        explanation:
            'Past Simple belirli bir zamanla birlikte kullanılır; Present Perfect zaman belirtmez.',
        examples: [
          'I finished the project last week.',
          'I have finished the project.',
        ],
      ),
    ],
  ),
  GrammarTopic(
    id: 't14_pp_vs_past_2',
    title: 'Present Perfect and Past 2',
    subtitle: 'Geçmiş olayların sonuçları',
    icon: Icons.compare_rounded,
    accent: _rust,
    sections: const [
      TopicSection(
        heading: 'Örnekler',
        examples: [
          'I have cleaned the kitchen. (şimdi temiz)',
          'I cleaned the kitchen this morning. (belirli zaman)',
        ],
      ),
    ],
  ),
  GrammarTopic(
    id: 't15_past_perfect',
    title: 'Past Perfect',
    subtitle: 'I had done',
    icon: Icons.first_page_rounded,
    accent: _mustard,
    sections: const [
      TopicSection(
        heading: 'Kullanım',
        formula: 'had + V3',
        explanation:
            'Geçmişteki bir andan önce gerçekleşmiş olan, "geçmişin geçmişi" olan eylemi anlatır.',
        examples: [
          'When I arrived, the film had already started.',
          'She had never flown before that trip.',
        ],
      ),
    ],
  ),
  GrammarTopic(
    id: 't16_past_perfect_continuous',
    title: 'Past Perfect Continuous',
    subtitle: 'I had been doing',
    icon: Icons.update_rounded,
    accent: _olive,
    sections: const [
      TopicSection(
        heading: 'Kullanım',
        formula: 'had been + V-ing',
        explanation:
            'Geçmişteki bir andan önce bir süre devam etmiş olan eylemi anlatır.',
        examples: [
          'I was tired because I had been working all day.',
          'They had been waiting for hours before the train came.',
        ],
      ),
    ],
  ),

  // ---------- 17-41: have got, used to, future, modals, conditionals, wish ----------
  GrammarTopic(
    id: 't17_have_have_got',
    title: 'Have and Have Got',
    subtitle: 'Sahiplik ifade etmenin iki yolu',
    icon: Icons.inventory_2_outlined,
    accent: _navy,
    sections: const [
      TopicSection(
        heading: 'Kullanım',
        explanation:
            'İkisi de sahiplik anlatır; "have got" konuşma dilinde yaygındır.',
        examples: [
          'I have a car. / I have got a car.',
          'Do you have any siblings? / Have you got any siblings?',
        ],
      ),
    ],
  ),
  GrammarTopic(
    id: 't18_used_to',
    title: 'Used to (do)',
    subtitle: 'Geçmişteki alışkanlıklar',
    icon: Icons.replay_rounded,
    accent: _rust,
    sections: const [
      TopicSection(
        heading: 'Kullanım',
        formula: 'used to + V1',
        explanation:
            'Geçmişte düzenli yapılan ama artık yapılmayan eylemler için kullanılır.',
        examples: [
          'I used to play football every weekend.',
          'She used to live in Izmir.',
        ],
      ),
    ],
  ),
  GrammarTopic(
    id: 't19_present_tenses_for_future',
    title: 'Present Tenses for the Future',
    subtitle: 'I am doing / I do',
    icon: Icons.event_rounded,
    accent: _mustard,
    sections: const [
      TopicSection(
        heading: 'Kullanım',
        explanation:
            'Present Continuous planlanmış gelecek etkinlikler, Present Simple ise programlı '
            'olaylar (tarifeler, program) için kullanılır.',
        examples: ['I am meeting him tomorrow.', 'The train leaves at 9 pm.'],
      ),
    ],
  ),
  GrammarTopic(
    id: 't20_going_to',
    title: "I'm going to (do)",
    subtitle: 'Niyet ve önceden görülen olaylar',
    icon: Icons.arrow_forward_rounded,
    accent: _olive,
    sections: const [
      TopicSection(
        heading: 'Kullanım',
        formula: 'am/is/are going to + V1',
        explanation:
            'Önceden verilmiş bir kararı ya da işaretlere dayanan bir tahmini anlatır.',
        examples: [
          'I am going to study medicine.',
          'Look at those clouds — it is going to rain.',
        ],
      ),
    ],
  ),
  GrammarTopic(
    id: 't21_will_shall_1',
    title: 'Will and Shall 1',
    subtitle: 'Anlık kararlar, tahminler',
    icon: Icons.flash_on_rounded,
    accent: _navy,
    sections: const [
      TopicSection(
        heading: 'Kullanım',
        formula: 'will + V1',
        examples: ["I'll answer the phone.", 'I think it will rain later.'],
      ),
    ],
  ),
  GrammarTopic(
    id: 't22_will_shall_2',
    title: 'Will and Shall 2',
    subtitle: 'Teklif ve öneriler',
    icon: Icons.flash_on_rounded,
    accent: _rust,
    sections: const [
      TopicSection(
        heading: 'Shall — teklif/öneri',
        examples: ['Shall I open the window?', 'Shall we go now?'],
      ),
    ],
  ),
  GrammarTopic(
    id: 't23_will_vs_going_to',
    title: "I will and I'm going to",
    subtitle: 'Anlık karar / önceden planlanmış',
    icon: Icons.compare_arrows_rounded,
    accent: _mustard,
    sections: const [
      TopicSection(
        heading: 'Fark',
        examples: [
          "I'm hungry. — I'll make a sandwich. (anlık karar)",
          "I'm going to make dinner tonight. (önceden planlı)",
        ],
      ),
    ],
  ),
  GrammarTopic(
    id: 't24_future_cont_perfect',
    title: 'Will be doing and Will have done',
    subtitle: 'Gelecekte devam eden / tamamlanmış',
    icon: Icons.event_available_rounded,
    accent: _olive,
    sections: const [
      TopicSection(
        heading: 'will be doing',
        formula: 'will be + V-ing',
        examples: ['This time tomorrow, I will be flying to London.'],
      ),
      TopicSection(
        heading: 'will have done',
        formula: 'will have + V3',
        examples: ['By next year, I will have finished my degree.'],
      ),
    ],
  ),
  GrammarTopic(
    id: 't25_when_if_clauses',
    title: 'When I do / When I’ve done — If and When',
    subtitle: 'Zaman ve koşul cümlelerinde gelecek zaman kullanılmaz',
    icon: Icons.alt_route_rounded,
    accent: _navy,
    sections: const [
      TopicSection(
        heading: 'Kural',
        explanation:
            'when, before, after, if, as soon as gibi bağlaçlardan sonra "will" kullanılmaz, '
            'present tense kullanılır.',
        examples: [
          'I will call you when I arrive. (NOT: when I will arrive)',
          'If it rains, we will stay home.',
        ],
      ),
    ],
  ),
  GrammarTopic(
    id: 't26_can_could_able',
    title: 'Can, Could and (be) able to',
    subtitle: 'Yetenek',
    icon: Icons.bolt_rounded,
    accent: _rust,
    sections: const [
      TopicSection(
        heading: 'Kullanım',
        examples: [
          'I can speak French.',
          'I was able to finish the race despite the rain.',
        ],
      ),
    ],
  ),
  GrammarTopic(
    id: 't27_could_could_have',
    title: 'Could (do) and Could have (done)',
    subtitle: 'Geçmişte gerçekleşmemiş olasılık',
    icon: Icons.bolt_rounded,
    accent: _mustard,
    sections: const [
      TopicSection(
        heading: 'could have + V3',
        explanation:
            'Geçmişte mümkün olan ama gerçekleşmeyen bir eylemi anlatır.',
        examples: [
          'I could have won, but I gave up.',
          'You could have told me earlier!',
        ],
      ),
    ],
  ),
  GrammarTopic(
    id: 't28_must_cant',
    title: "Must and Can't",
    subtitle: 'Mantıksal çıkarım',
    icon: Icons.psychology_outlined,
    accent: _olive,
    sections: const [
      TopicSection(
        heading: 'Kullanım',
        examples: ['She must be tired after that trip.', "That can't be true."],
      ),
    ],
  ),
  GrammarTopic(
    id: 't29_may_might_1',
    title: 'May and Might 1',
    subtitle: 'Olasılık',
    icon: Icons.help_outline_rounded,
    accent: _navy,
    sections: const [
      TopicSection(
        heading: 'Kullanım',
        examples: ['It may rain this afternoon.', 'He might be at home.'],
      ),
    ],
  ),
  GrammarTopic(
    id: 't30_may_might_2',
    title: 'May and Might 2',
    subtitle: 'İzin ve öneri',
    icon: Icons.help_outline_rounded,
    accent: _rust,
    sections: const [
      TopicSection(
        heading: 'Kullanım',
        examples: [
          'You may leave early today.',
          'We might go to the cinema tonight.',
        ],
      ),
    ],
  ),
  GrammarTopic(
    id: 't31_have_to_must',
    title: 'Have to and Must',
    subtitle: 'Zorunluluk',
    icon: Icons.priority_high_rounded,
    accent: _mustard,
    sections: const [
      TopicSection(
        heading: 'Fark',
        explanation:
            '"must" konuşmacının kendi görüşünü, "have to" ise dışarıdan gelen bir kuralı yansıtır.',
        examples: [
          'I must finish this today. (kendi kararım)',
          'I have to wear a uniform at work. (kural)',
        ],
      ),
    ],
  ),
  GrammarTopic(
    id: 't32_must_mustnt_neednt',
    title: "Must, Mustn't, Needn't",
    subtitle: 'Zorunluluk ve yasak',
    icon: Icons.block_rounded,
    accent: _olive,
    sections: const [
      TopicSection(
        heading: 'Fark',
        examples: [
          'You must wear a seatbelt. (zorunlu)',
          "You mustn't smoke here. (yasak)",
          "You needn't come early. (gerek yok)",
        ],
      ),
    ],
  ),
  GrammarTopic(
    id: 't33_should_1',
    title: 'Should 1',
    subtitle: 'Tavsiye',
    icon: Icons.thumb_up_alt_outlined,
    accent: _navy,
    sections: const [
      TopicSection(
        heading: 'Kullanım',
        examples: ['You should drink more water.', 'She should see a dentist.'],
      ),
    ],
  ),
  GrammarTopic(
    id: 't34_should_2',
    title: 'Should 2',
    subtitle: 'Beklenti',
    icon: Icons.thumb_up_alt_outlined,
    accent: _rust,
    sections: const [
      TopicSection(
        heading: 'Kullanım',
        examples: [
          'The package should arrive tomorrow.',
          'This should be enough for everyone.',
        ],
      ),
    ],
  ),
  GrammarTopic(
    id: 't35_id_better_its_time',
    title: "I'd better … / It's time …",
    subtitle: 'Tavsiye ve zamanı geldi',
    icon: Icons.access_alarm_rounded,
    accent: _mustard,
    sections: const [
      TopicSection(
        heading: 'Kullanım',
        examples: ["I'd better leave now.", "It's time to go home."],
      ),
    ],
  ),
  GrammarTopic(
    id: 't36_would',
    title: 'Would',
    subtitle: 'Nezaket ve geçmiş alışkanlık',
    icon: Icons.emoji_objects_outlined,
    accent: _olive,
    sections: const [
      TopicSection(
        heading: 'Kullanım',
        examples: [
          'I would like a coffee, please.',
          'When I was young, I would visit my grandmother every summer.',
        ],
      ),
    ],
  ),
  GrammarTopic(
    id: 't37_requests_offers',
    title: 'Can/Could/Would you …?',
    subtitle: 'Rica, teklif, izin, davet',
    icon: Icons.record_voice_over_rounded,
    accent: _navy,
    sections: const [
      TopicSection(
        heading: 'Örnekler',
        examples: [
          'Could you help me with this bag?',
          'Would you like to join us for dinner?',
        ],
      ),
    ],
  ),
  GrammarTopic(
    id: 't38_if_do_did',
    title: 'If I do … and If I did …',
    subtitle: 'Type 1 ve Type 2 koşul cümleleri',
    icon: Icons.call_split_rounded,
    accent: _rust,
    sections: const [
      TopicSection(
        heading: 'Type 1 — muhtemel',
        formula: 'If + present, will + V1',
        examples: ['If it rains, I will take an umbrella.'],
      ),
      TopicSection(
        heading: 'Type 2 — hayali',
        formula: 'If + past, would + V1',
        examples: ['If I had more time, I would learn the piano.'],
      ),
    ],
  ),
  GrammarTopic(
    id: 't39_if_knew_wish_knew',
    title: 'If I knew … / I wish I knew …',
    subtitle: 'Şimdiki hayali durumlar',
    icon: Icons.psychology_alt_outlined,
    accent: _mustard,
    sections: const [
      TopicSection(
        heading: 'Kullanım',
        examples: [
          'If I knew the answer, I would tell you.',
          "I wish I knew how to fix this.",
        ],
      ),
    ],
  ),
  GrammarTopic(
    id: 't40_if_had_known_wish',
    title: 'If I had known … / I wish I had known …',
    subtitle: 'Geçmişte gerçekleşmemiş durumlar',
    icon: Icons.psychology_alt_outlined,
    accent: _olive,
    sections: const [
      TopicSection(
        heading: 'Kullanım',
        formula: 'If + past perfect, would have + V3',
        examples: [
          'If I had known about the meeting, I would have come.',
          'I wish I had studied harder for the exam.',
        ],
      ),
    ],
  ),
  GrammarTopic(
    id: 't41_wish',
    title: 'Wish',
    subtitle: 'Dilek cümleleri',
    icon: Icons.star_border_rounded,
    accent: _navy,
    sections: const [
      TopicSection(
        heading: 'Kullanım',
        examples: ['I wish I were taller.', 'I wish you would stop shouting.'],
      ),
    ],
  ),

  // ---------- 42-52: Passive, reported speech, questions ----------
  GrammarTopic(
    id: 't42_passive_1',
    title: 'Passive 1',
    subtitle: 'is done / was done',
    icon: Icons.compare_arrows_rounded,
    accent: _rust,
    sections: const [
      TopicSection(
        heading: 'Kullanım',
        formula: 'be + V3',
        examples: [
          'The letter is sent every Monday.',
          'The window was broken last night.',
        ],
      ),
    ],
  ),
  GrammarTopic(
    id: 't43_passive_2',
    title: 'Passive 2',
    subtitle: 'be done / been done / being done',
    icon: Icons.compare_arrows_rounded,
    accent: _mustard,
    sections: const [
      TopicSection(
        heading: 'Örnekler',
        examples: [
          'The house is being painted.',
          'The report has been finished.',
        ],
      ),
    ],
  ),
  GrammarTopic(
    id: 't44_passive_3',
    title: 'Passive 3',
    subtitle: 'İki nesneli fiillerde edilgen çatı',
    icon: Icons.compare_arrows_rounded,
    accent: _olive,
    sections: const [
      TopicSection(
        heading: 'Örnekler',
        examples: ['I was given a present.', 'She was offered a new job.'],
      ),
    ],
  ),
  GrammarTopic(
    id: 't45_said_supposed',
    title: 'It is said that … / He is supposed to …',
    subtitle: 'Genel kanı ve beklenti',
    icon: Icons.campaign_outlined,
    accent: _navy,
    sections: const [
      TopicSection(
        heading: 'Örnekler',
        examples: [
          'It is said that the company is losing money.',
          'He is supposed to arrive at 6.',
        ],
      ),
    ],
  ),
  GrammarTopic(
    id: 't46_have_something_done',
    title: 'Have something done',
    subtitle: 'Başkasına yaptırmak',
    icon: Icons.build_circle_outlined,
    accent: _rust,
    sections: const [
      TopicSection(
        heading: 'Kullanım',
        formula: 'have + nesne + V3',
        examples: [
          'I had my car repaired.',
          'She is having her hair cut today.',
        ],
      ),
    ],
  ),
  GrammarTopic(
    id: 't47_reported_1',
    title: 'Reported Speech 1',
    subtitle: 'He said that …',
    icon: Icons.record_voice_over_rounded,
    accent: _mustard,
    sections: const [
      TopicSection(
        heading: 'Kullanım',
        explanation:
            'Direkt konuşmadan dolaylıya geçerken zaman genelde bir kademe geriye kayar.',
        examples: ['"I am tired," she said. → She said she was tired.'],
      ),
    ],
  ),
  GrammarTopic(
    id: 't48_reported_2',
    title: 'Reported Speech 2',
    subtitle: 'Zamir ve zaman zarfı değişimi',
    icon: Icons.record_voice_over_rounded,
    accent: _olive,
    sections: const [
      TopicSection(
        heading: 'Örnekler',
        examples: [
          '"I will call you tomorrow," he said. → He said he would call me the next day.',
        ],
      ),
    ],
  ),
  GrammarTopic(
    id: 't49_questions_1',
    title: 'Questions 1',
    subtitle: 'Soru cümlesi yapısı',
    icon: Icons.quiz_outlined,
    accent: _navy,
    sections: const [
      TopicSection(
        heading: 'Örnekler',
        examples: ['Where do you live?', 'What time does the shop open?'],
      ),
    ],
  ),
  GrammarTopic(
    id: 't50_questions_2',
    title: 'Questions 2',
    subtitle: 'Dolaylı sorular',
    icon: Icons.quiz_outlined,
    accent: _rust,
    sections: const [
      TopicSection(
        heading: 'Örnekler',
        explanation: 'Dolaylı sorularda normal cümle sırası kullanılır.',
        examples: [
          'Do you know where he lives?',
          'He asked me where I worked.',
        ],
      ),
    ],
  ),
  GrammarTopic(
    id: 't51_aux_think_so',
    title: 'Auxiliary Verbs / I think so',
    subtitle: 'have/do/can vb. + so',
    icon: Icons.check_circle_outline_rounded,
    accent: _mustard,
    sections: const [
      TopicSection(
        heading: 'Örnekler',
        examples: [
          '"Are you coming?" "I think so."',
          '"Is it raining?" "I hope not."',
        ],
      ),
    ],
  ),
  GrammarTopic(
    id: 't52_question_tags',
    title: 'Question Tags',
    subtitle: "do you? isn't it? vb.",
    icon: Icons.help_center_outlined,
    accent: _olive,
    sections: const [
      TopicSection(
        heading: 'Örnekler',
        examples: ["You live here, don't you?", "She isn't coming, is she?"],
      ),
    ],
  ),

  // ---------- 53-59: Verb patterns ----------
  GrammarTopic(
    id: 't53_verb_ing',
    title: 'Verb + -ing',
    subtitle: 'enjoy doing / stop doing',
    icon: Icons.link_rounded,
    accent: _navy,
    sections: const [
      TopicSection(
        heading: 'Kullanım',
        explanation:
            'enjoy, avoid, finish, mind, suggest, admit, deny gibi fiillerden sonra -ing kullanılır.',
        examples: ['She enjoys dancing.', 'They finished cleaning the house.'],
      ),
    ],
  ),
  GrammarTopic(
    id: 't54_verb_to',
    title: 'Verb + to …',
    subtitle: 'decide to / forget to',
    icon: Icons.link_rounded,
    accent: _rust,
    sections: const [
      TopicSection(
        heading: 'Kullanım',
        explanation:
            'want, decide, plan, hope, promise, agree, refuse gibi fiillerden sonra to + V1 kullanılır.',
        examples: ['He decided to change jobs.', 'I forgot to lock the door.'],
      ),
    ],
  ),
  GrammarTopic(
    id: 't55_verb_object_to',
    title: 'Verb (+ object) + to …',
    subtitle: 'I want you to …',
    icon: Icons.link_rounded,
    accent: _mustard,
    sections: const [
      TopicSection(
        heading: 'Kullanım',
        examples: [
          'I want you to be happy.',
          'She asked him to close the door.',
        ],
      ),
    ],
  ),
  GrammarTopic(
    id: 't56_ing_to_1',
    title: 'Verb + -ing or to … 1',
    subtitle: 'remember, regret',
    icon: Icons.compare_arrows_rounded,
    accent: _olive,
    sections: const [
      TopicSection(
        heading: 'Anlam farkı',
        examples: [
          'I remembered locking the door. (kilitlediğimi hatırladım — geçmiş eylem)',
          'I remembered to lock the door. (kilitlemeyi hatırladım — yapılması gereken)',
        ],
      ),
    ],
  ),
  GrammarTopic(
    id: 't57_ing_to_2',
    title: 'Verb + -ing or to … 2',
    subtitle: 'try, need, help',
    icon: Icons.compare_arrows_rounded,
    accent: _navy,
    sections: const [
      TopicSection(
        heading: 'Örnekler',
        examples: [
          'He tried to open the jar. (çabaladı)',
          'He tried restarting the computer. (bir yöntem denedi)',
        ],
      ),
    ],
  ),
  GrammarTopic(
    id: 't58_ing_to_3',
    title: 'Verb + -ing or to … 3',
    subtitle: 'like / would like',
    icon: Icons.compare_arrows_rounded,
    accent: _rust,
    sections: const [
      TopicSection(
        heading: 'Örnekler',
        examples: [
          'I like swimming. (genel zevk)',
          "I'd like to swim now. (şu anki istek)",
        ],
      ),
    ],
  ),
  GrammarTopic(
    id: 't59_prefer_would_rather',
    title: 'Prefer and Would Rather',
    subtitle: 'Tercih bildirmek',
    icon: Icons.thumb_up_off_alt_rounded,
    accent: _mustard,
    sections: const [
      TopicSection(
        heading: 'Örnekler',
        examples: ['I prefer tea to coffee.', "I'd rather stay home tonight."],
      ),
    ],
  ),

  // ---------- 60-69: Gerunds and Infinitives (Detaylı) ----------
  GrammarTopic(
    id: 't60_preposition_ing',
    title: 'Preposition + -ing',
    subtitle: 'Bağlaçlardan sonra -ing',
    icon: Icons.link_rounded,
    accent: _olive,
    sections: const [
      TopicSection(
        heading: 'Kullanım',
        formula: 'preposition + V-ing',
        explanation: 'Bir bağlaçtan sonra fiil -ing alır.',
        examples: [
          'I\'m interested in learning Spanish.',
          'She left without saying goodbye.',
          'He is good at playing chess.',
        ],
      ),
    ],
  ),
  GrammarTopic(
    id: 't61_be_get_used_to',
    title: 'Be/Get Used to (doing)',
    subtitle: 'Alışmak',
    icon: Icons.autorenew_rounded,
    accent: _navy,
    sections: const [
      TopicSection(
        heading: 'Kullanım',
        formula: 'be/get used to + V-ing',
        explanation: 'Bir şeye alışık olmak veya alışmak anlamında kullanılır.',
        examples: [
          'I am used to waking up early.',
          'She is getting used to living in London.',
        ],
      ),
    ],
  ),
  GrammarTopic(
    id: 't62_verb_preposition_ing',
    title: 'Verb + Preposition + -ing',
    subtitle: 'Fiil + bağlaç + -ing',
    icon: Icons.link_rounded,
    accent: _rust,
    sections: const [
      TopicSection(
        heading: 'Kullanım',
        explanation:
            'Bazı fiillerden sonra gelen bağlaçlardan sonra -ing kullanılır.',
        examples: [
          'I apologize for being late.',
          'She succeeded in passing the exam.',
          'He insisted on paying the bill.',
        ],
      ),
    ],
  ),
  GrammarTopic(
    id: 't63_expressions_ing',
    title: 'Expressions + -ing',
    subtitle: 'İfadelerle -ing kullanımı',
    icon: Icons.link_rounded,
    accent: _mustard,
    sections: const [
      TopicSection(
        heading: 'Kullanım',
        explanation: 'Bazı kalıp ifadelerden sonra -ing kullanılır.',
        examples: [
          'It\'s no use crying over spilt milk.',
          'There is no point in waiting longer.',
          'I have difficulty understanding him.',
        ],
      ),
    ],
  ),
  GrammarTopic(
    id: 't64_to_for_purpose',
    title: 'To… / For… (Amaç)',
    subtitle: 'Amaç belirtirken kullanım',
    icon: Icons.flag_rounded,
    accent: _olive,
    sections: const [
      TopicSection(
        heading: 'To + V1 (amaç)',
        examples: [
          'I went to the store to buy milk.',
          'She called to say hello.',
        ],
      ),
      TopicSection(
        heading: 'For + V-ing (amaç)',
        examples: [
          'This machine is for cutting vegetables.',
          'This room is for studying.',
        ],
      ),
    ],
  ),
  GrammarTopic(
    id: 't65_adjective_to',
    title: 'Adjective + to…',
    subtitle: 'Sıfat + to + fiil',
    icon: Icons.brush_rounded,
    accent: _navy,
    sections: const [
      TopicSection(
        heading: 'Kullanım',
        formula: 'adjective + to + V1',
        explanation: 'Bazı sıfatlardan sonra to + fiil kullanılır.',
        examples: [
          'It is important to be honest.',
          'She is happy to help.',
          'He was surprised to see me.',
        ],
      ),
    ],
  ),
  GrammarTopic(
    id: 't66_too_enough_to',
    title: 'Too/Enough + to…',
    subtitle: 'Çok / yeterli... -mek için',
    icon: Icons.tune_rounded,
    accent: _rust,
    sections: const [
      TopicSection(
        heading: 'Too + adjective + to V1',
        examples: [
          'The coffee is too hot to drink.',
          'She is too young to drive.',
        ],
      ),
      TopicSection(
        heading: 'Enough + noun + to V1',
        examples: [
          'I have enough money to buy a car.',
          'He is old enough to understand.',
        ],
      ),
    ],
  ),
  GrammarTopic(
    id: 't67_its_adjective_to',
    title: "It's + Adjective + to…",
    subtitle: 'Bir şeyin ... olması',
    icon: Icons.person_rounded,
    accent: _mustard,
    sections: const [
      TopicSection(
        heading: 'Kullanım',
        formula: "It's + adjective + to + V1",
        examples: [
          'It is easy to learn Spanish.',
          'It is difficult to solve this problem.',
          'It is nice to meet you.',
        ],
      ),
    ],
  ),
  GrammarTopic(
    id: 't68_verb_that_clause',
    title: 'Verb + That Clause',
    subtitle: 'Fiil + that + cümle',
    icon: Icons.text_fields_rounded,
    accent: _olive,
    sections: const [
      TopicSection(
        heading: 'Kullanım',
        explanation:
            'Bazı fiillerden sonra "that" ile başlayan bir cümle gelir.',
        examples: [
          'I think that he is right.',
          'She said that she would come.',
          'He believes that we can do it.',
        ],
      ),
    ],
  ),
  GrammarTopic(
    id: 't69_adjective_that_clause',
    title: 'Adjective + That Clause',
    subtitle: 'Sıfat + that + cümle',
    icon: Icons.text_fields_rounded,
    accent: _navy,
    sections: const [
      TopicSection(
        heading: 'Kullanım',
        explanation:
            'Bazı sıfatlardan sonra "that" ile başlayan bir cümle gelir.',
        examples: [
          'I am sure that she will come.',
          'It is important that you be on time.',
          'She is happy that we are here.',
        ],
      ),
    ],
  ),

  // ---------- 70-79: Nouns, Articles, Quantifiers ----------
  GrammarTopic(
    id: 't70_countable_uncountable',
    title: 'Countable/Uncountable Nouns',
    subtitle: 'Sayılabilen ve sayılamayan isimler',
    icon: Icons.numbers_rounded,
    accent: _rust,
    sections: const [
      TopicSection(
        heading: 'Sayılabilen (Countable)',
        explanation: 'Sayılabilen isimler tekil ve çoğul olabilir.',
        examples: [
          'a book, two books',
          'a student, many students',
          'an apple, three apples',
        ],
      ),
      TopicSection(
        heading: 'Sayılamayan (Uncountable)',
        explanation:
            'Sayılamayan isimler tekil olarak kabul edilir, çoğul yapılamaz.',
        examples: [
          'water, music, information, advice',
          'some water, a piece of advice',
          'I need some information.',
        ],
      ),
    ],
  ),
  GrammarTopic(
    id: 't71_articles_1',
    title: 'A/An and The 1',
    subtitle: 'Belirli ve belirsiz artikeller',
    icon: Icons.title_rounded,
    accent: _mustard,
    sections: const [
      TopicSection(
        heading: 'A/An (Belirsiz)',
        explanation:
            'İlk kez bahsedilen, bilinmeyen bir isimden önce kullanılır.',
        examples: [
          'I saw a dog.',
          'She is an engineer.',
          'I need a new phone.',
        ],
      ),
      TopicSection(
        heading: 'The (Belirli)',
        explanation:
            'Daha önce bahsedilen, herkesin bildiği veya tekil olan şeylerden önce kullanılır.',
        examples: [
          'The dog was brown.',
          'The sun is hot.',
          'Please close the door.',
        ],
      ),
    ],
  ),
  GrammarTopic(
    id: 't72_articles_2',
    title: 'The (Detaylı)',
    subtitle: 'The kullanım kuralları',
    icon: Icons.title_rounded,
    accent: _olive,
    sections: const [
      TopicSection(
        heading: 'The kullanılan durumlar',
        examples: [
          'The Pacific Ocean, The Nile, The Alps (doğal oluşumlar)',
          'The President, The King (ünvanlar)',
          'The British Museum, The Hilton (kurumlar)',
        ],
      ),
      TopicSection(
        heading: 'The kullanılmayan durumlar',
        examples: [
          'English, French (diller)',
          'Breakfast, lunch, dinner (öğünler)',
          'By car, by train (ulaşım araçları)',
        ],
      ),
    ],
  ),
  GrammarTopic(
    id: 't73_articles_proper',
    title: 'The (Özel İsimlerle)',
    subtitle: 'Özel isimlerde artikel kullanımı',
    icon: Icons.title_rounded,
    accent: _navy,
    sections: const [
      TopicSection(
        heading: 'Özel isimlerde The',
        examples: [
          'The United States, The United Kingdom (ülkeler)',
          'The Beatles, The Rolling Stones (grup isimleri)',
          'The Times, The Guardian (gazeteler)',
        ],
      ),
    ],
  ),
  GrammarTopic(
    id: 't74_some_any_no',
    title: 'Some/Any/No',
    subtitle: 'Miktar belirleyiciler',
    icon: Icons.production_quantity_limits_rounded,
    accent: _rust,
    sections: const [
      TopicSection(
        heading: 'Some (olumlu)',
        examples: [
          'I have some money.',
          'There is some water.',
          'She bought some apples.',
        ],
      ),
      TopicSection(
        heading: 'Any (soru/olumsuz)',
        examples: [
          'Do you have any questions?',
          'I don\'t have any friends.',
          'Is there any milk?',
        ],
      ),
      TopicSection(
        heading: 'No (hiç)',
        examples: [
          'There is no time left.',
          'I have no idea.',
          'She has no money.',
        ],
      ),
    ],
  ),
  GrammarTopic(
    id: 't75_much_many_little_few',
    title: 'Much/Many/Little/Few',
    subtitle: 'Miktar belirten sıfatlar',
    icon: Icons.production_quantity_limits_rounded,
    accent: _mustard,
    sections: const [
      TopicSection(
        heading: 'Sayılabilenlerle',
        examples: ['many books, few people, a few apples'],
      ),
      TopicSection(
        heading: 'Sayılamayanlarla',
        examples: ['much time, little water, a little sugar'],
      ),
      TopicSection(
        heading: 'Farklar',
        examples: [
          'few (az, neredeyse yok)',
          'a few (biraz, yeterli miktarda)',
          'little (az, neredeyse yok)',
          'a little (biraz, yeterli)',
        ],
      ),
    ],
  ),
  GrammarTopic(
    id: 't76_all_every_whole',
    title: 'All/Every/Whole',
    subtitle: 'Tamam, her, bütün',
    icon: Icons.production_quantity_limits_rounded,
    accent: _olive,
    sections: const [
      TopicSection(
        heading: 'All',
        examples: [
          'All students were present.',
          'All the money is gone.',
          'All day = the whole day',
        ],
      ),
      TopicSection(
        heading: 'Every',
        examples: [
          'Every student has a book.',
          'I go to school every day.',
          'Every room is clean.',
        ],
      ),
      TopicSection(
        heading: 'Whole',
        examples: [
          'The whole world is watching.',
          'I ate the whole cake.',
          'The whole day was rainy.',
        ],
      ),
    ],
  ),
  GrammarTopic(
    id: 't77_each_every',
    title: 'Each/Every',
    subtitle: 'Her biri / her',
    icon: Icons.production_quantity_limits_rounded,
    accent: _navy,
    sections: const [
      TopicSection(
        heading: 'Each (her biri)',
        explanation: 'Tek tek vurgu yapar, iki veya daha fazla şey için.',
        examples: [
          'Each student received a certificate.',
          'We each have our own room.',
        ],
      ),
      TopicSection(
        heading: 'Every (her)',
        explanation: 'Tüm grubu vurgular, üç veya daha fazla şey için.',
        examples: ['Every student passed the exam.', 'I exercise every day.'],
      ),
    ],
  ),
  GrammarTopic(
    id: 't78_either_neither_both',
    title: 'Either/Neither/Both',
    subtitle: 'İkisinden biri / hiçbiri / her ikisi',
    icon: Icons.production_quantity_limits_rounded,
    accent: _rust,
    sections: const [
      TopicSection(
        heading: 'Either (ikisinden biri)',
        examples: ['You can have either tea or coffee.', 'Either way is fine.'],
      ),
      TopicSection(
        heading: 'Neither (hiçbiri)',
        examples: [
          'Neither answer was correct.',
          'She likes neither cats nor dogs.',
        ],
      ),
      TopicSection(
        heading: 'Both (her ikisi)',
        examples: [
          'Both of them are my friends.',
          'I like both coffee and tea.',
        ],
      ),
    ],
  ),
  GrammarTopic(
    id: 't79_no_none_any',
    title: 'No/None/Any',
    subtitle: 'Hiç / hiçbiri / herhangi',
    icon: Icons.production_quantity_limits_rounded,
    accent: _mustard,
    sections: const [
      TopicSection(
        heading: 'No (isimle birlikte)',
        examples: ['I have no money.', 'There are no seats.'],
      ),
      TopicSection(
        heading: 'None (tek başına)',
        examples: ['How many? None!', 'None of them are here.'],
      ),
      TopicSection(
        heading: 'Any (soru/olumsuz)',
        examples: ['I don\'t have any.', 'Do you have any?'],
      ),
    ],
  ),

  // ---------- 80-91: Pronouns, Determiners, Conjunctions ----------
  GrammarTopic(
    id: 't80_reflexive_pronouns',
    title: 'Reflexive Pronouns',
    subtitle: 'Dönüşlü zamirler',
    icon: Icons.person_pin_rounded,
    accent: _olive,
    sections: const [
      TopicSection(
        heading: 'Kullanım',
        explanation:
            'Özneyi vurgulamak veya eylemin döndüğü kişiyi belirtmek için kullanılır.',
        examples: [
          'I taught myself English.',
          'She hurt herself.',
          'They enjoyed themselves.',
        ],
      ),
    ],
  ),
  GrammarTopic(
    id: 't81_possessives',
    title: 'Possessives',
    subtitle: 'İyelik ifadeleri',
    icon: Icons.person_pin_rounded,
    accent: _navy,
    sections: const [
      TopicSection(
        heading: 'My/Mine, Your/Yours, etc.',
        examples: [
          'This is my book. → This book is mine.',
          'Is this your phone? → Is this phone yours?',
          'That is their house. → That house is theirs.',
        ],
      ),
    ],
  ),
  GrammarTopic(
    id: 't82_there_is_are',
    title: 'There is / There are',
    subtitle: 'Var / yok ifadeleri',
    icon: Icons.location_on_rounded,
    accent: _rust,
    sections: const [
      TopicSection(
        heading: 'Kullanım',
        examples: [
          'There is a book on the table.',
          'There are five students in the classroom.',
          'There isn\'t any milk in the fridge.',
        ],
      ),
    ],
  ),
  GrammarTopic(
    id: 't83_it_is_there_is',
    title: "It's... / There is...",
    subtitle: 'Farklı kullanımlar',
    icon: Icons.location_on_rounded,
    accent: _mustard,
    sections: const [
      TopicSection(
        heading: "It's (hava, zaman, mesafe)",
        examples: [
          'It is raining.',
          'It is five o\'clock.',
          'It is 10 km to the city center.',
        ],
      ),
      TopicSection(
        heading: 'There is (varlık/yokluk)',
        examples: ['There is a problem.', 'There are many options.'],
      ),
    ],
  ),
  GrammarTopic(
    id: 't84_this_that_these_those',
    title: 'This/That/These/Those',
    subtitle: 'İşaret zamirleri',
    icon: Icons.visibility_rounded,
    accent: _olive,
    sections: const [
      TopicSection(
        heading: 'Yakın (This/These)',
        examples: ['This book is mine.', 'These are my friends.'],
      ),
      TopicSection(
        heading: 'Uzak (That/Those)',
        examples: ['That house is beautiful.', 'Those are my shoes.'],
      ),
    ],
  ),
  GrammarTopic(
    id: 't85_so_such',
    title: 'So/Such',
    subtitle: 'O kadar / öyle',
    icon: Icons.compare_arrows_rounded,
    accent: _navy,
    sections: const [
      TopicSection(
        heading: 'So + adjective/adverb',
        examples: ['She is so beautiful.', 'He runs so fast.'],
      ),
      TopicSection(
        heading: 'Such + (adjective) + noun',
        examples: [
          'She is such a beautiful girl.',
          'They are such nice people.',
        ],
      ),
    ],
  ),
  GrammarTopic(
    id: 't86_enough_too',
    title: 'Enough/Too',
    subtitle: 'Yeterli / çok',
    icon: Icons.tune_rounded,
    accent: _rust,
    sections: const [
      TopicSection(
        heading: 'Enough (yeterli)',
        examples: ['I have enough money.', 'She is old enough to drive.'],
      ),
      TopicSection(
        heading: 'Too (çok)',
        examples: ['The coffee is too hot.', 'He is too young to understand.'],
      ),
    ],
  ),
  GrammarTopic(
    id: 't87_rather_quite',
    title: 'Rather/Quite',
    subtitle: 'Oldukça / epey',
    icon: Icons.auto_awesome_rounded,
    accent: _mustard,
    sections: const [
      TopicSection(
        heading: 'Rather',
        examples: ['It is rather cold today.', 'I am rather tired.'],
      ),
      TopicSection(
        heading: 'Quite',
        examples: ['She is quite intelligent.', 'It is quite interesting.'],
      ),
    ],
  ),
  GrammarTopic(
    id: 't88_although_though',
    title: 'Although/Though/Even though',
    subtitle: 'Rağmen / -e karşın',
    icon: Icons.compare_arrows_rounded,
    accent: _olive,
    sections: const [
      TopicSection(
        heading: 'Kullanım',
        explanation: 'Zıtlık belirten bağlaçlardır.',
        examples: [
          'Although it was raining, we went out.',
          'He passed the exam though he didn\'t study.',
          'Even though she was tired, she kept working.',
        ],
      ),
    ],
  ),
  GrammarTopic(
    id: 't89_in_case',
    title: 'In Case',
    subtitle: '... olması ihtimaline karşı',
    icon: Icons.warning_amber_rounded,
    accent: _navy,
    sections: const [
      TopicSection(
        heading: 'Kullanım',
        explanation: 'Bir şey olabilir diye önlem almak için kullanılır.',
        examples: [
          'I\'ll take an umbrella in case it rains.',
          'Save your work in case the computer crashes.',
        ],
      ),
    ],
  ),
  GrammarTopic(
    id: 't90_unless_provided',
    title: 'Unless/Provided/As long as',
    subtitle: 'Koşul bağlaçları',
    icon: Icons.compare_arrows_rounded,
    accent: _rust,
    sections: const [
      TopicSection(
        heading: 'Unless (... değilse)',
        examples: [
          'I won\'t go unless you come with me.',
          'Unless you study, you will fail.',
        ],
      ),
      TopicSection(
        heading: 'Provided/As long as (... olduğu sürece)',
        examples: [
          'You can go provided you are back by 10.',
          'I will stay as long as you need me.',
        ],
      ),
    ],
  ),
  GrammarTopic(
    id: 't91_as_because_since',
    title: 'As/Because/Since',
    subtitle: 'Sebep bağlaçları',
    icon: Icons.compare_arrows_rounded,
    accent: _mustard,
    sections: const [
      TopicSection(
        heading: 'Because (en sık kullanılan)',
        examples: ['I stayed home because I was sick.'],
      ),
      TopicSection(
        heading: 'As/Since (bilinen sebepler)',
        examples: [
          'As it was raining, we canceled the picnic.',
          'Since you are here, we can start.',
        ],
      ),
    ],
  ),

  // ---------- 92-97: Relative clauses ----------
  GrammarTopic(
    id: 't92_relative_1',
    title: 'Relative Clauses 1',
    subtitle: 'who / that / which',
    icon: Icons.account_tree_outlined,
    accent: _olive,
    sections: const [
      TopicSection(
        heading: 'Kullanım',
        examples: [
          'The woman who called you is my sister.',
          'The book that I read was great.',
        ],
      ),
    ],
  ),
  GrammarTopic(
    id: 't93_relative_2',
    title: 'Relative Clauses 2',
    subtitle: 'who/that/which ile ve onlarsız',
    icon: Icons.account_tree_outlined,
    accent: _navy,
    sections: const [
      TopicSection(
        heading: 'Kural',
        explanation: 'İlgi zamiri nesne konumundaysa çoğu zaman düşürülebilir.',
        examples: [
          'The film (that) we watched was boring.',
          'The man (who) I met yesterday is a doctor.',
        ],
      ),
    ],
  ),
  GrammarTopic(
    id: 't94_relative_3',
    title: 'Relative Clauses 3',
    subtitle: 'whose / whom / where',
    icon: Icons.account_tree_outlined,
    accent: _rust,
    sections: const [
      TopicSection(
        heading: 'Örnekler',
        examples: [
          "That's the man whose car was stolen.",
          'This is the town where I grew up.',
        ],
      ),
    ],
  ),
  GrammarTopic(
    id: 't95_relative_4',
    title: 'Relative Clauses 4',
    subtitle: 'Ekstra bilgi cümlecikleri (1)',
    icon: Icons.account_tree_outlined,
    accent: _mustard,
    sections: const [
      TopicSection(
        heading: 'Kullanım',
        explanation:
            'Virgülle ayrılan bu cümlecikler, zaten bilinen bir varlık hakkında ek bilgi verir.',
        examples: [
          'My brother, who lives in Ankara, is visiting us next week.',
        ],
      ),
    ],
  ),
  GrammarTopic(
    id: 't96_relative_5',
    title: 'Relative Clauses 5',
    subtitle: 'Ekstra bilgi cümlecikleri (2)',
    icon: Icons.account_tree_outlined,
    accent: _olive,
    sections: const [
      TopicSection(
        heading: 'Örnekler',
        examples: [
          'This restaurant, which opened last year, is already famous.',
        ],
      ),
    ],
  ),
  GrammarTopic(
    id: 't97_ing_ed_clauses',
    title: '-ing and -ed Clauses',
    subtitle: 'the woman talking to Tom / the boy injured in the accident',
    icon: Icons.short_text_rounded,
    accent: _navy,
    sections: const [
      TopicSection(
        heading: 'Örnekler',
        examples: [
          'The woman talking to Tom is my colleague.',
          'The boy injured in the accident is recovering well.',
        ],
      ),
    ],
  ),

  // ---------- 98-104: Prepositions and Phrasal Verbs ----------
  GrammarTopic(
    id: 't98_prepositions_time',
    title: 'Prepositions of Time',
    subtitle: 'Zaman bağlaçları',
    icon: Icons.timer_rounded,
    accent: _rust,
    sections: const [
      TopicSection(
        heading: 'AT',
        examples: [
          'at 5 o\'clock',
          'at midnight',
          'at the weekend',
          'at Christmas',
        ],
      ),
      TopicSection(
        heading: 'ON',
        examples: ['on Monday', 'on June 5th', 'on holiday', 'on my birthday'],
      ),
      TopicSection(
        heading: 'IN',
        examples: ['in July', 'in 2024', 'in the morning', 'in summer'],
      ),
    ],
  ),
  GrammarTopic(
    id: 't99_prepositions_place',
    title: 'Prepositions of Place',
    subtitle: 'Yer bağlaçları',
    icon: Icons.place_rounded,
    accent: _mustard,
    sections: const [
      TopicSection(
        heading: 'AT (belirli nokta)',
        examples: ['at the bus stop', 'at the door', 'at the top'],
      ),
      TopicSection(
        heading: 'IN (kapalı alan/şehir)',
        examples: ['in the room', 'in Istanbul', 'in the box'],
      ),
      TopicSection(
        heading: 'ON (yüzey)',
        examples: ['on the table', 'on the wall', 'on the page'],
      ),
    ],
  ),
  GrammarTopic(
    id: 't100_prepositions_movement',
    title: 'Prepositions of Movement',
    subtitle: 'Hareket bağlaçları',
    icon: Icons.directions_walk_rounded,
    accent: _olive,
    sections: const [
      TopicSection(
        heading: 'Örnekler',
        examples: [
          'to (go to school)',
          'into (walk into the room)',
          'out of (walk out of the building)',
          'onto (jump onto the table)',
          'towards (run towards the door)',
          'through (walk through the park)',
        ],
      ),
    ],
  ),
  GrammarTopic(
    id: 't101_adjective_preposition',
    title: 'Adjective + Preposition',
    subtitle: 'Sıfat + bağlaç',
    icon: Icons.link_rounded,
    accent: _navy,
    sections: const [
      TopicSection(
        heading: 'Örnekler',
        examples: [
          'afraid of (I am afraid of spiders)',
          'good at (She is good at math)',
          'interested in (He is interested in art)',
          'proud of (I am proud of you)',
          'similar to (This is similar to that)',
        ],
      ),
    ],
  ),
  GrammarTopic(
    id: 't102_verb_preposition',
    title: 'Verb + Preposition',
    subtitle: 'Fiil + bağlaç',
    icon: Icons.link_rounded,
    accent: _rust,
    sections: const [
      TopicSection(
        heading: 'Örnekler',
        examples: [
          'believe in (I believe in you)',
          'depend on (It depends on the weather)',
          'listen to (Listen to the teacher)',
          'look at (Look at the board)',
          'pay for (Who will pay for this?)',
          'wait for (Wait for me)',
        ],
      ),
    ],
  ),
  GrammarTopic(
    id: 't103_phrasal_verbs_1',
    title: 'Phrasal Verbs 1',
    subtitle: 'Ayrılabilen/Ayrılamayan',
    icon: Icons.local_offer_rounded,
    accent: _mustard,
    sections: const [
      TopicSection(
        heading: 'Ayrılabilen (Separable)',
        explanation: 'Nesne zamirle ifade edildiğinde ayrılır.',
        examples: [
          'Pick up the book. → Pick it up.',
          'Turn on the TV. → Turn it on.',
          'Put on your shoes. → Put them on.',
        ],
      ),
      TopicSection(
        heading: 'Ayrılamayan (Inseparable)',
        explanation: 'Hiçbir zaman ayrılmaz.',
        examples: [
          'Look after the children.',
          'Run into an old friend.',
          'Get over a problem.',
        ],
      ),
    ],
  ),
  GrammarTopic(
    id: 't104_phrasal_verbs_2',
    title: 'Phrasal Verbs 2',
    subtitle: 'Anlamlarına göre örnekler',
    icon: Icons.local_offer_rounded,
    accent: _olive,
    sections: const [
      TopicSection(
        heading: 'Hareket',
        examples: [
          'get on (binmek)',
          'get off (inmek)',
          'get in (girmek)',
          'get out (çıkmak)',
        ],
      ),
      TopicSection(
        heading: 'Devam etme',
        examples: [
          'carry on (devam etmek)',
          'keep on (sürdürmek)',
          'go on (olmak/devam etmek)',
        ],
      ),
      TopicSection(
        heading: 'Bulma/Keşfetme',
        examples: [
          'find out (öğrenmek)',
          'look up (araştırmak)',
          'work out (çözmek)',
        ],
      ),
    ],
  ),

  // ---------- 105-110: Comparatives, superlatives, word order ----------
  GrammarTopic(
    id: 't105_comparative_1',
    title: 'Comparative 1',
    subtitle: 'cheaper, more expensive',
    icon: Icons.trending_up_rounded,
    accent: _navy,
    sections: const [
      TopicSection(
        heading: 'Kısa sıfatlar',
        formula: 'adjective + -er + than',
        examples: [
          'This phone is cheaper than that one.',
          'She is taller than me.',
        ],
      ),
      TopicSection(
        heading: 'Uzun sıfatlar',
        formula: 'more + adjective + than',
        examples: [
          'This book is more interesting than the film.',
          'She is more beautiful than her sister.',
        ],
      ),
    ],
  ),
  GrammarTopic(
    id: 't106_comparative_2',
    title: 'Comparative 2',
    subtitle: 'much better / any better',
    icon: Icons.trending_up_rounded,
    accent: _rust,
    sections: const [
      TopicSection(
        heading: 'Vurgulama',
        examples: [
          'This road is much safer now.',
          'Is she feeling any better today?',
          'The weather is a little warmer today.',
        ],
      ),
    ],
  ),
  GrammarTopic(
    id: 't107_comparative_3',
    title: 'Comparative 3',
    subtitle: 'as … as / than',
    icon: Icons.trending_up_rounded,
    accent: _mustard,
    sections: const [
      TopicSection(
        heading: 'as ... as (eşitlik)',
        formula: 'as + adjective + as',
        examples: [
          "This isn't as expensive as I thought.",
          'She is as smart as her brother.',
        ],
      ),
      TopicSection(
        heading: 'than (karşılaştırma)',
        examples: [
          'He runs faster than his brother.',
          'This house is bigger than that one.',
        ],
      ),
    ],
  ),
  GrammarTopic(
    id: 't108_superlative',
    title: 'Superlative',
    subtitle: 'the longest, the most enjoyable',
    icon: Icons.emoji_events_outlined,
    accent: _olive,
    sections: const [
      TopicSection(
        heading: 'Kısa sıfatlar',
        formula: 'the + adjective + -est',
        examples: [
          'This is the longest river in the country.',
          'She is the tallest student.',
        ],
      ),
      TopicSection(
        heading: 'Uzun sıfatlar',
        formula: 'the most + adjective',
        examples: [
          'That was the most enjoyable trip we have had.',
          'This is the most expensive car.',
        ],
      ),
    ],
  ),
  GrammarTopic(
    id: 't109_word_order_1',
    title: 'Word Order 1',
    subtitle: 'verb + object; place and time',
    icon: Icons.reorder_rounded,
    accent: _navy,
    sections: const [
      TopicSection(
        heading: 'Kural 1: Fiil + Nesne',
        explanation: 'Fiil ile nesne arasına başka kelime girmez.',
        examples: [
          'I read the newspaper every morning. (NOT: I read every morning the newspaper)',
        ],
      ),
      TopicSection(
        heading: 'Kural 2: Yer + Zaman',
        explanation: 'Genellikle yer, zamandan önce gelir.',
        examples: [
          'She lived in Paris for two years.',
          'He went to school yesterday.',
        ],
      ),
    ],
  ),
  GrammarTopic(
    id: 't110_word_order_2',
    title: 'Word Order 2',
    subtitle: 'Zarfların fiille kullanımı',
    icon: Icons.reorder_rounded,
    accent: _rust,
    sections: const [
      TopicSection(
        heading: 'Sıklık zarfları',
        explanation:
            'always, often, usually, never, sometimes, rarely, frequently gibi zarflar genelde ana fiilden önce, be fiilinden sonra gelir.',
        examples: [
          'I always drink coffee in the morning.',
          'She is usually on time.',
          'He never eats meat.',
        ],
      ),
      TopicSection(
        heading: 'Diğer zarflar',
        examples: [
          'I slowly opened the door.',
          'She carefully painted the picture.',
        ],
      ),
    ],
  ),
];
