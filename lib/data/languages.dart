import '../models/flashcard.dart';
import '../models/tongue.dart';
import 'decks.dart';

Map<String, List<Flashcard>> packs(Tongue language) {
  if (language == Tongue.en) return decks;
  return _cache.putIfAbsent(language, () {
    final result = {for (final level in levelNames.keys) level: <Flashcard>[]};
    for (final row in _content.trim().split('\n')) {
      final parts = row.split('|');
      final pair = parts[language.index + 1].split('~');
      final cards = result[parts.first]!;
      cards.add(
        Flashcard(
          id: 'pack_${language.name}_${parts.first}_${cards.length}',
          language: language,
          word: pair.first,
          meaning: parts[1],
          example: pair.last,
        ),
      );
    }
    return result;
  });
}

final _cache = <Tongue, Map<String, List<Flashcard>>>{};
const _content = '''
A1|su|das Wasser~Das Wasser ist kalt.|agua~Quiero un vaso de agua.|eau~Je bois de l’eau.|물~물을 마셔요.
A1|ekmek|das Brot~Das Brot ist frisch.|pan~Compro pan cada día.|pain~J’achète du pain.|빵~아침에 빵을 먹어요.
A1|elma|der Apfel~Der Apfel ist rot.|manzana~Como una manzana.|pomme~La pomme est verte.|사과~사과가 맛있어요.
A1|ev|das Haus~Das Haus ist groß.|casa~Mi casa es pequeña.|maison~Voici ma maison.|집~집에 가요.
A1|kitap|das Buch~Das Buch ist neu.|libro~Leo un libro.|livre~Je lis un livre.|책~책을 읽어요.
A1|sabah|der Morgen~Der Morgen ist schön.|mañana~Trabajo por la mañana.|matin~Je cours le matin.|아침~아침에 운동해요.
A1|okumak|lesen~Wir lesen zusammen.|leer~Me gusta leer.|lire~J’aime lire.|읽다~매일 조금씩 읽어요.
A1|uyumak|schlafen~Ich will schlafen.|dormir~Voy a dormir.|dormir~Je vais dormir.|자다~일찍 자요.
A1|kedi|die Katze~Die Katze schläft.|gato~Mi gato duerme.|chat~Le chat dort.|고양이~고양이가 자요.
A1|aile|die Familie~Die Familie ist hier.|familia~Mi familia vive aquí.|famille~Ma famille est ici.|가족~가족과 함께 살아요.
A2|tren|der Zug~Der Zug kommt gleich.|tren~El tren llega tarde.|train~Je prends le train.|기차~기차를 타요.
A2|bilet|die Fahrkarte~Die Fahrkarte ist teuer.|billete~Necesito un billete.|billet~Je cherche mon billet.|표~표를 두 장 샀어요.
A2|havalimanı|der Flughafen~Der Flughafen ist weit weg.|aeropuerto~Voy al aeropuerto.|aéroport~Je vais à l’aéroport.|공항~공항에 도착했어요.
A2|köprü|die Brücke~Die Brücke ist alt.|puente~Cruzamos el puente.|pont~Nous traversons le pont.|다리~다리를 건너요.
A2|yolculuk|die Reise~Die Reise dauert lange.|viaje~El viaje fue corto.|voyage~Bon voyage !|여행~여행을 떠나요.
A2|valiz|der Koffer~Der Koffer ist schwer.|maleta~Preparo la maleta.|valise~Ma valise est lourde.|여행 가방~여행 가방을 싸요.
A2|beklemek|warten~Wir müssen warten.|esperar~Puedo esperar aquí.|attendre~Je peux attendre.|기다리다~버스를 기다려요.
A2|rezervasyon yapmak|reservieren~Ich möchte einen Tisch reservieren.|reservar~Quiero reservar una habitación.|réserver~Je voudrais réserver une table.|예약하다~호텔을 예약했어요.
A2|harita|die Karte~Die Karte zeigt die Stadt.|mapa~Miro el mapa.|carte~Je regarde la carte.|지도~지도를 보세요.
A2|sokak|die Straße~Die Straße ist ruhig.|calle~La calle es larga.|rue~Cette rue est calme.|거리~거리가 조용해요.
B1|deneyim|die Erfahrung~Die Erfahrung hilft mir.|experiencia~Tengo experiencia en ventas.|expérience~J’ai de l’expérience.|경험~좋은 경험이었어요.
B1|toplantı|die Besprechung~Die Besprechung beginnt um neun.|reunión~La reunión empieza pronto.|réunion~La réunion commence à neuf heures.|회의~회의가 곧 시작돼요.
B1|görev|die Aufgabe~Die Aufgabe ist klar.|tarea~Terminé la tarea.|tâche~Cette tâche demande du temps.|과제~과제를 마쳤어요.
B1|başarı|der Erfolg~Der Erfolg motiviert uns.|éxito~El proyecto fue un éxito.|succès~Le projet est un succès.|성공~성공을 축하해요.
B1|hazırlamak|vorbereiten~Ich muss den Vortrag vorbereiten.|preparar~Voy a preparar el informe.|préparer~Il faut préparer le dossier.|준비하다~발표를 준비하고 있어요.
B1|geliştirmek|verbessern~Ich möchte mein Deutsch verbessern.|mejorar~Quiero mejorar mi español.|améliorer~Je veux améliorer mon français.|향상시키다~실력을 향상시키고 싶어요.
B2|karar|die Entscheidung~Die Entscheidung fällt morgen.|decisión~Tomé una decisión difícil.|décision~La décision est difficile.|결정~어려운 결정을 내렸어요.
B2|bakış açısı|der Standpunkt~Der Standpunkt ist verständlich.|punto de vista~Entiendo tu punto de vista.|point de vue~Je comprends ton point de vue.|관점~다른 관점에서 생각해 봐요.
B2|dezavantaj|der Nachteil~Der Nachteil ist der Preis.|desventaja~El precio es una desventaja.|inconvénient~Le coût est un inconvénient.|단점~비용이 높은 게 단점이에요.
B2|ikna etmek|überzeugen~Das könnte ihn überzeugen.|convencer~Intenté convencer al equipo.|convaincre~Je dois convaincre mon équipe.|설득하다~친구를 설득했어요.
B2|reddetmek|ablehnen~Wir müssen das Angebot ablehnen.|rechazar~Decidí rechazar la oferta.|refuser~Je préfère refuser cette offre.|거절하다~제안을 거절했어요.
B2|karşılaştırmak|vergleichen~Wir sollten die Preise vergleichen.|comparar~Podemos comparar los resultados.|comparer~Il faut comparer les résultats.|비교하다~두 결과를 비교했어요.
C1|varsayım|die Annahme~Die Annahme war falsch.|suposición~Es solo una suposición.|supposition~Ce n’est qu’une supposition.|가정~이 가정은 틀렸어요.
C1|kanıt|der Beweis~Der Beweis fehlt noch.|prueba~No hay ninguna prueba.|preuve~Il manque une preuve.|증거~확실한 증거가 필요해요.
C1|çelişki|der Widerspruch~Der Widerspruch bleibt bestehen.|contradicción~Veo una contradicción aquí.|contradiction~Je relève une contradiction.|모순~논리에 모순이 있어요.
C1|bulgu|der Befund~Der Befund bestätigt die These.|hallazgo~El hallazgo cambia nuestra teoría.|constat~Ce constat confirme notre hypothèse.|연구 결과~연구 결과가 발표됐어요.
C1|gerekçelendirmek|begründen~Bitte begründen Sie Ihre Wahl.|justificar~Hay que justificar la decisión.|justifier~Il faut justifier ce choix.|정당화하다~그 행동을 정당화하기 어려워요.
C1|değerlendirmek|bewerten~Wir müssen die Daten bewerten.|evaluar~Falta evaluar el impacto.|évaluer~Nous devons évaluer les risques.|평가하다~성과를 평가했어요.
C2|ince anlam farkı|die Nuance~Die Nuance ist kaum hörbar.|matiz~Ese matiz cambia el sentido.|nuance~Cette nuance est subtile.|뉘앙스~두 표현의 뉘앙스가 달라요.
C2|üstü kapalı|unterschwellig~Die Kritik war unterschwellig.|velado~Fue un reproche velado.|voilé~C’était un reproche voilé.|암시적인~암시적인 표현을 썼어요.
C2|ikircikli|zwiespältig~Seine Haltung war zwiespältig.|ambivalente~Su actitud es ambivalente.|ambivalent~Son discours reste ambivalent.|양가적인~양가적인 감정을 느꼈어요.
C2|çürütmek|widerlegen~Diese Daten widerlegen die These.|refutar~Logró refutar la hipótesis.|réfuter~On peut réfuter cet argument.|반박하다~그 주장을 반박했어요.
C2|abartı|die Übertreibung~Die Übertreibung wirkt komisch.|exageración~Eso me parece una exageración.|exagération~C’est une exagération manifeste.|과장~과장이 심한 표현이에요.
C2|yanlış yorumlamak|missdeuten~Man kann sein Schweigen missdeuten.|malinterpretar~Es fácil malinterpretar ese gesto.|mal interpréter~On peut mal interpréter ce geste.|곡해하다~제 의도를 곡해하지 마세요.
''';
