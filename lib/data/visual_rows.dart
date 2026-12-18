// Adapted from Unicode CLDR 47. See UNICODE_LICENSE.txt.
const visualRows = r'''
Temel fiiller|🚶|gitmek|go|gehen|ir|aller|가다
Temel fiiller|👋|gelmek|come|kommen|venir|venir|오다
Temel fiiller|🍽️|yemek yemek|eat|essen|comer|manger|먹다
Temel fiiller|🥤|içmek|drink|trinken|beber|boire|마시다
Temel fiiller|👀|görmek|see|sehen|ver|voir|보다
Temel fiiller|👂|duymak|hear|hören|oír|entendre|듣다
Temel fiiller|🗣️|konuşmak|speak|sprechen|hablar|parler|말하다
Temel fiiller|✍️|yazmak|write|schreiben|escribir|écrire|쓰다
Temel fiiller|🎓|öğrenmek|learn|lernen|aprender|apprendre|배우다
Temel fiiller|🧑‍🏫|öğretmek|teach|lehren|enseñar|enseigner|가르치다
Temel fiiller|💼|çalışmak|work|arbeiten|trabajar|travailler|일하다
Temel fiiller|🪑|oturmak|sit down|sich setzen|sentarse|s’asseoir|앉다
Temel fiiller|🧍|ayağa kalkmak|stand up|aufstehen|levantarse|se lever|일어서다
Temel fiiller|🏃|koşmak|run|laufen|correr|courir|달리다
Temel fiiller|🏊|yüzmek|swim|schwimmen|nadar|nager|수영하다
Temel fiiller|💃|dans etmek|dance|tanzen|bailar|danser|춤추다
Temel fiiller|🎤|şarkı söylemek|sing|singen|cantar|chanter|노래하다
Temel fiiller|🖍️|çizmek|draw|zeichnen|dibujar|dessiner|그리다
Temel fiiller|🍳|yemek pişirmek|cook|kochen|cocinar|cuisiner|요리하다
Temel fiiller|🛍️|satın almak|buy|kaufen|comprar|acheter|사다
Temel fiiller|🏷️|satmak|sell|verkaufen|vender|vendre|팔다
Temel fiiller|💳|ödemek|pay|bezahlen|pagar|payer|지불하다
Temel fiiller|🔓|açmak|open|öffnen|abrir|ouvrir|열다
Temel fiiller|🔒|kapatmak|close|schließen|cerrar|fermer|닫다
Temel fiiller|🔍|aramak|search for|suchen|buscar|chercher|찾다
Temel fiiller|📞|telefon etmek|call|anrufen|llamar|téléphoner|전화하다
Temel fiiller|🏡|yaşamak|live|leben|vivir|vivre|살다
Temel fiiller|🤝|yardım etmek|help|helfen|ayudar|aider|돕다
Temel fiiller|🎁|vermek|give|geben|dar|donner|주다
Temel fiiller|📥|teslim almak|receive|erhalten|recibir|recevoir|받다
Temel fiiller|🚀|başlamak|begin|beginnen|empezar|commencer|시작하다
Temel fiiller|🏁|bitirmek|finish|beenden|terminar|finir|끝내다
Temel fiiller|💭|düşünmek|think|denken|pensar|penser|생각하다
Temel fiiller|💡|anlamak|understand|verstehen|entender|comprendre|이해하다
Temel fiiller|❓|sormak|ask|fragen|preguntar|demander|묻다
Temel fiiller|💬|cevap vermek|answer|antworten|responder|répondre|대답하다
Temel fiiller|🧠|hatırlamak|remember|sich erinnern|recordar|se souvenir|기억하다
Temel fiiller|🌫️|unutmak|forget|vergessen|olvidar|oublier|잊다
Temel fiiller|❤️|sevmek|love|lieben|amar|aimer|사랑하다
Temel fiiller|😄|gülmek|laugh|lachen|reír|rire|웃다
Temel fiiller|😭|ağlamak|cry|weinen|llorar|pleurer|울다
Temel fiiller|🚿|duş almak|take a shower|duschen|ducharse|se doucher|샤워하다
Temel fiiller|🧹|temizlik yapmak|clean|putzen|limpiar|nettoyer|청소하다
Temel fiiller|🧳|seyahat etmek|travel|reisen|viajar|voyager|여행하다
Temel fiiller|🚘|araç kullanmak|drive|fahren|conducir|conduire|운전하다
Temel fiiller|🎮|oynamak|play|spielen|jugar|jouer|놀다
Temel fiiller|💪|denemek|try|versuchen|intentar|essayer|시도하다
Temel fiiller|🧘|dinlenmek|rest|sich ausruhen|descansar|se reposer|쉬다
Temel fiiller|✈️|uçmak|fly|fliegen|volar|voler|날다
Temel fiiller|📤|göndermek|send|schicken|enviar|envoyer|보내다
Karşıtlar ve sıfatlar|🐘|büyük|big|groß|grande|grand|크다
Karşıtlar ve sıfatlar|🐜|küçük|small|klein|pequeño|petit|작다
Karşıtlar ve sıfatlar|🐇|hızlı|fast|schnell|rápido|rapide|빠르다
Karşıtlar ve sıfatlar|🐢|yavaş|slow|langsam|lento|lent|느리다
Karşıtlar ve sıfatlar|🔥|sıcak|hot|heiß|caliente|chaud|뜨겁다
Karşıtlar ve sıfatlar|🧊|soğuk|cold|kalt|frío|froid|차갑다
Karşıtlar ve sıfatlar|😊|mutlu|happy|glücklich|feliz|heureux|행복하다
Karşıtlar ve sıfatlar|😢|üzgün|sad|traurig|triste|triste|슬프다
Karşıtlar ve sıfatlar|🪶|hafif|light|leicht|ligero|léger|가볍다
Karşıtlar ve sıfatlar|🏋️|ağır|heavy|schwer|pesado|lourd|무겁다
Karşıtlar ve sıfatlar|💎|pahalı|expensive|teuer|caro|cher|비싸다
Karşıtlar ve sıfatlar|🏷️|ucuz|cheap|günstig|barato|bon marché|싸다
Karşıtlar ve sıfatlar|🆕|yeni|new|neu|nuevo|nouveau|새롭다
Karşıtlar ve sıfatlar|🏚️|eski|old|alt|viejo|vieux|오래되다
Karşıtlar ve sıfatlar|👍|iyi|good|gut|bueno|bon|좋다
Karşıtlar ve sıfatlar|👎|kötü|bad|schlecht|malo|mauvais|나쁘다
Karşıtlar ve sıfatlar|🧼|temiz|clean|sauber|limpio|propre|깨끗하다
Karşıtlar ve sıfatlar|🦠|kirli|dirty|schmutzig|sucio|sale|더럽다
Karşıtlar ve sıfatlar|🌞|aydınlık|bright|hell|luminoso|lumineux|밝다
Karşıtlar ve sıfatlar|🌑|karanlık|dark|dunkel|oscuro|sombre|어둡다
Karşıtlar ve sıfatlar|📏|uzun|long|lang|largo|long|길다
Karşıtlar ve sıfatlar|✂️|kısa|short|kurz|corto|court|짧다
Karşıtlar ve sıfatlar|🍬|tatlı|sweet|süß|dulce|sucré|달다
Karşıtlar ve sıfatlar|🍋|ekşi|sour|sauer|ácido|acide|시다
Karşıtlar ve sıfatlar|🧂|tuzlu|salty|salzig|salado|salé|짜다
Karşıtlar ve sıfatlar|😋|lezzetli|delicious|lecker|delicioso|délicieux|맛있다
Karşıtlar ve sıfatlar|😴|yorgun|tired|müde|cansado|fatigué|피곤하다
Karşıtlar ve sıfatlar|💪|güçlü|strong|stark|fuerte|fort|강하다
Karşıtlar ve sıfatlar|🤫|sessiz|quiet|ruhig|silencioso|silencieux|조용하다
Karşıtlar ve sıfatlar|📢|gürültülü|noisy|laut|ruidoso|bruyant|시끄럽다
Karşıtlar ve sıfatlar|🌹|güzel|beautiful|schön|hermoso|beau|아름답다
Karşıtlar ve sıfatlar|🧩|zor|difficult|schwierig|difícil|difficile|어렵다
Karşıtlar ve sıfatlar|✅|kolay|easy|einfach|fácil|facile|쉽다
Karşıtlar ve sıfatlar|💦|ıslak|wet|nass|mojado|mouillé|젖다
Karşıtlar ve sıfatlar|🏜️|kuru|dry|trocken|seco|sec|건조하다
Zaman ve sıklık|📍|şimdi|now|jetzt|ahora|maintenant|지금
Zaman ve sıklık|📅|bugün|today|heute|hoy|aujourd’hui|오늘
Zaman ve sıklık|⏪|dün|yesterday|gestern|ayer|hier|어제
Zaman ve sıklık|⏩|yarın|tomorrow|morgen|mañana|demain|내일
Zaman ve sıklık|🌃|gece|night|Nacht|noche|nuit|밤
Zaman ve sıklık|🌇|akşam|evening|Abend|tarde|soir|저녁
Zaman ve sıklık|🕛|öğle|noon|Mittag|mediodía|midi|정오
Zaman ve sıklık|📆|hafta|week|Woche|semana|semaine|주
Zaman ve sıklık|🗓️|yıl|year|Jahr|año|année|년
Zaman ve sıklık|☀️|yaz|summer|Sommer|verano|été|여름
Zaman ve sıklık|❄️|kış|winter|Winter|invierno|hiver|겨울
Zaman ve sıklık|🌸|ilkbahar|spring|Frühling|primavera|printemps|봄
Zaman ve sıklık|🍂|sonbahar|autumn|Herbst|otoño|automne|가을
Zaman ve sıklık|♾️|her zaman|always|immer|siempre|toujours|항상
Zaman ve sıklık|🔁|sık sık|often|oft|a menudo|souvent|자주
Zaman ve sıklık|🔀|bazen|sometimes|manchmal|a veces|parfois|가끔
Zaman ve sıklık|🚫|asla|never|nie|nunca|jamais|절대
Zaman ve sıklık|🌅|erken|early|früh|temprano|tôt|일찍
Zaman ve sıklık|🌙|geç|late|spät|tarde|tard|늦게
Zaman ve sıklık|⏳|yakında|soon|bald|pronto|bientôt|곧
İnsanlar ve ilişkiler|👩|anne|mother|Mutter|madre|mère|어머니
İnsanlar ve ilişkiler|👨|baba|father|Vater|padre|père|아버지
İnsanlar ve ilişkiler|👵|büyükanne|grandmother|Großmutter|abuela|grand-mère|할머니
İnsanlar ve ilişkiler|👴|büyükbaba|grandfather|Großvater|abuelo|grand-père|할아버지
İnsanlar ve ilişkiler|👧|kız evlat|daughter|Tochter|hija|fille|딸
İnsanlar ve ilişkiler|👦|oğul|son|Sohn|hijo|fils|아들
İnsanlar ve ilişkiler|🧑‍🎓|öğrenci|student|Student|estudiante|étudiant|학생
İnsanlar ve ilişkiler|🧑‍🏫|öğretmen|teacher|Lehrer|profesor|professeur|선생님
İnsanlar ve ilişkiler|🩺|doktor|doctor|Arzt|médico|médecin|의사
İnsanlar ve ilişkiler|🧑‍🍳|aşçı|cook|Koch|cocinero|cuisinier|요리사
İnsanlar ve ilişkiler|🛠️|mühendis|engineer|Ingenieur|ingeniero|ingénieur|엔지니어
İnsanlar ve ilişkiler|🧑‍🌾|çiftçi|farmer|Bauer|agricultor|agriculteur|농부
İnsanlar ve ilişkiler|✍️|yazar|writer|Schriftsteller|escritor|écrivain|작가
İnsanlar ve ilişkiler|🎤|şarkıcı|singer|Sänger|cantante|chanteur|가수
İnsanlar ve ilişkiler|🧑‍🎨|sanatçı|artist|Künstler|artista|artiste|예술가
İnsanlar ve ilişkiler|🧑‍✈️|pilot|pilot|Pilot|piloto|pilote|조종사
İnsanlar ve ilişkiler|👩‍🔬|bilim insanı|scientist|Wissenschaftler|científico|scientifique|과학자
İnsanlar ve ilişkiler|🎬|oyuncu|actor|Schauspieler|actor|acteur|배우
İnsanlar ve ilişkiler|🏡|komşu|neighbor|Nachbar|vecino|voisin|이웃
İnsanlar ve ilişkiler|🤝|arkadaşlık|friendship|Freundschaft|amistad|amitié|우정
Beden ve hareket|🤜|sağa bakan yumruk|right-facing fist|Faust nach rechts|puño hacia la derecha|poing à droite|오른쪽을 향하는 주먹
Beden ve hareket|👏|el çırpma|clapping hands|klatschende Hände|manos aplaudiendo|applaudissements|손뼉
Beden ve hareket|🙌|eller havaya|raising hands|zwei erhobene Handflächen|manos levantadas celebrando|mains levées|만세
Beden ve hareket|🫶|kalp oluşturan eller|heart hands|Hände, die Herz bilden|manos formando un corazón|mains qui forment un cœur|손 하트
Beden ve hareket|👐|eller açık|open hands|offene Hände|manos abiertas|mains ouvertes|양손을 모아서 벌린 모양
Beden ve hareket|🤝|el sıkışma|handshake|Handschlag|apretón de manos|poignée de main|악수
Beden ve hareket|🙏|birleşen eller|folded hands|zusammengelegte Handflächen|manos en oración|mains en prière|기도
Beden ve hareket|✍|yazı yazan el|writing hand|schreibende Hand|mano escribiendo|main qui écrit|글을 쓰고 있는 손
Beden ve hareket|💅|oje sürme|nail polish|Nagellack|pintarse las uñas|vernis à ongles|매니큐어
Beden ve hareket|🤳|selfie|selfie|Selfie|selfi|selfie|셀카
Beden ve hareket|💪|pazı|flexed biceps|angespannter Bizeps|bíceps flexionado|biceps contracté|알통
Beden ve hareket|🦾|mekanik kol|mechanical arm|Armprothese|brazo mecánico|bras mécanique|기계 팔
Beden ve hareket|🦿|mekanik bacak|mechanical leg|Beinprothese|pierna mecánica|jambe mécanique|인공 다리
Beden ve hareket|🦵|bacak|leg|Bein|pierna|jambe|한쪽 다리
Beden ve hareket|🦶|ayak|foot|Fuß|pie|pied|한쪽 발
Beden ve hareket|👂|kulak|ear|Ohr|oreja|oreille|귀
Beden ve hareket|🦻|işitme cihazı olan kulak|ear with hearing aid|Ohr mit Hörgerät|oreja con audífono|oreille appareillée|보청기를 낀 귀
Beden ve hareket|👃|burun|nose|Nase|nariz|nez|코
İnsanlar|🧠|beyin|brain|Gehirn|cerebro|cerveau|뇌
İnsanlar|🫁|akciğer|lungs|Lunge|pulmones|poumons|폐
İnsanlar|🦷|diş|tooth|Zahn|diente|dent|이빨
İnsanlar|🦴|kemik|bone|Knochen|hueso|os|뼈다귀
İnsanlar|👀|gözler|eyes|Augen|ojos|yeux|왕눈이 눈알
İnsanlar|👁|göz|eye|Auge|ojo|œil|눈
İnsanlar|👅|dil|tongue|Zunge|lengua|langue|혀
İnsanlar|👄|ağız|mouth|Mund|boca|bouche|입
İnsanlar|🫦|ısırılan dudak|biting lip|auf Lippe beißen|labio mordido|lèvres qui se mordent|입술을 깨물고 있는 입
İnsanlar|👶|bebek|baby|Baby|bebé|bébé|아기
İnsanlar|🧒|çocuk|child|Kind|infante|enfant|어린이
İnsanlar|👦|erkek çocuk|boy|Junge|niño|garçon|남자 아이
İnsanlar|👧|kız çocuk|girl|Mädchen|niña|fille|여자 아이
İnsanlar|🧑|yetişkin|person|Person|persona adulta|adulte|사람
İnsanlar|👱|sarışın kişi|person: blond hair|Person: blondes Haar|persona adulta rubia|personne blonde|금발인 사람
İnsanlar|👨|erkek|man|Mann|hombre|homme|남자
İnsanlar|🧔|sakallı kişi|person: beard|Person: Bart|persona con barba|personne barbue|수염 난 사람
İnsanlar|💂|muhafız|guard|Wache|guardia|garde|근위병
İnsanlar|🥷|ninja|ninja|Ninja|ninja|ninja|닌자
İnsanlar|🫅|taç takmış insan|person with crown|Person mit Krone|persona con corona|personne avec une couronne|왕관을 쓴 사람
İnsanlar|🤴|prens|prince|Prinz|príncipe|prince|왕자
İnsanlar|👸|prenses|princess|Prinzessin|princesa|princesse|공주
İnsanlar|👳|sarıklı kişi|person wearing turban|Person mit Turban|persona con turbante|personne en turban|터번을 쓰고 있는 사람
İnsanlar|👲|çin şapkalı erkek|person with skullcap|Mann mit chinesischem Hut|persona con gorro chino|homme avec casquette chinoise|중국 전통 모자를 쓰고 있는 남자
İnsanlar|🧕|başörtülü kadın|woman with headscarf|Frau mit Kopftuch|mujer con hiyab|femme avec foulard|머리에 스카프를 두른 여자
İnsanlar|🤵|smokinli kişi|person in tuxedo|Person im Smoking|persona con esmoquin|personne en smoking|턱시도를 입은 사람
İnsanlar|👰|duvaklı gelin|person with veil|Person mit Schleier|persona con velo|personne mariée avec voile|면사포를 쓴 사람
İnsanlar|🎅|Noel Baba|Santa Claus|Weihnachtsmann|Papá Noel|père Noël|산타클로스
İnsanlar|🤶|Noel Anne|Mrs. Claus|Weihnachtsfrau|Mamá Noel|mère Noël|산타할머니
İnsanlar|🦹|süper kötü|supervillain|Bösewicht|personaje de supervillano|super-vilain|슈퍼 악당
İnsanlar|🧚|peri|fairy|Märchenfee|hada|personnage féérique|요정
İnsanlar|🧛|vampir|vampire|Vampir|vampiro|vampire|뱀파이어
İnsanlar|🧜|balık insan|merperson|Wassermensch|persona sirena|créature aquatique|인어
İnsanlar|🧞|cin|genie|Flaschengeist|genio|génie|지니
İnsanlar|🧟|zombi|zombie|Zombie|zombi|zombie|좀비
İnsanlar|🧌|trol|troll|Troll|trol|troll|트롤
Etkinlikler|🧍|ayakta duran kişi|person standing|stehende Person|persona de pie|personne debout|서 있는 사람
Etkinlikler|🧎|diz çöken kişi|person kneeling|kniende Person|persona de rodillas|personne à genoux|무릎을 꿇은 사람
Etkinlikler|🏃|koşan kişi|person running|laufende Person|persona corriendo|personne qui court|뛰는 사람
Etkinlikler|💃|dans eden kadın|woman dancing|tanzende Frau|mujer bailando|danseuse|여자 댄서
Etkinlikler|🕺|dans eden adam|man dancing|tanzender Mann|hombre bailando|danseur|남자 댄서
Etkinlikler|🧖|buhar odasındaki kişi|person in steamy room|Person in Dampfsauna|persona en una sauna|personne au hammam|사우나 하는 사람
Etkinlikler|🏇|at yarışı|horse racing|Pferderennen|carrera de caballos|course hippique|승마
Etkinlikler|⛹|top sektiren kişi|person bouncing ball|Person mit Ball|persona botando un balón|personne avec ballon|공을 갖고 있는 사람
Etkinlikler|🛀|banyo yapan kişi|person taking bath|badende Person|persona en la bañera|personne prenant un bain|목욕하는 사람
Etkinlikler|🛌|yatakta yatan kişi|person in bed|im Bett liegende Person|persona en la cama|personne au lit|침대에 누운 사람
Etkinlikler|👪|aile|family|Familie|familia|famille|가족
Etkinlikler|👣|ayak izi|footprints|Fußabdrücke|huellas de pies|traces de pas|발자국
Etkinlikler|🫆|parmak izi|fingerprint|Fingerabdruck|huella dactilar|empreinte digitale|지문
Etkinlikler|🦰|kızıl saç|red hair|rotes Haar|pelo pelirrojo|cheveux roux|빨간 머리
Etkinlikler|🦱|kıvırcık saç|curly hair|lockiges Haar|pelo rizado|cheveux bouclés|곱슬머리
Etkinlikler|🦳|beyaz saç|white hair|weißes Haar|pelo blanco|cheveux blancs|백발
Etkinlikler|🦲|kel|bald|Glatze|sin pelo|chauve|대머리
Hayvanlar|🐵|maymun yüzü|monkey face|Affengesicht|cara de mono|tête de singe|원숭이 얼굴
Hayvanlar|🐒|maymun|monkey|Affe|mono|singe|원숭이
Hayvanlar|🦍|goril|gorilla|Gorilla|gorila|gorille|고릴라
Hayvanlar|🦧|orangutan|orangutan|Orang-Utan|orangután|orang-outan|오랑우탄
Hayvanlar|🐶|köpek yüzü|dog face|Hundegesicht|cara de perro|tête de chien|강아지 얼굴
Hayvanlar|🐕|köpek|dog|Hund|perro|chien|개
Hayvanlar|🦮|rehber köpek|guide dog|Blindenhund|perro guía|chien guide|안내견
Hayvanlar|🐩|kaniş|poodle|Pudel|caniche|caniche|푸들
Hayvanlar|🐺|kurt|wolf|Wolf|lobo|loup|늑대 얼굴
Hayvanlar|🦊|tilki|fox|Fuchs|zorro|renard|여우 얼굴
Hayvanlar|🦝|rakun|raccoon|Waschbär|mapache|raton laveur|너구리
Hayvanlar|🐱|kedi yüzü|cat face|Katzengesicht|cara de gato|tête de chat|고양이 얼굴
Hayvanlar|🐈|kedi|cat|Katze|gato|chat|고양이
Hayvanlar|🦁|aslan|lion|Löwe|león|tête de lion|사자 얼굴
Hayvanlar|🐯|kaplan yüzü|tiger face|Tigergesicht|cara de tigre|tête de tigre|호랑이 얼굴
Hayvanlar|🐅|kaplan|tiger|Tiger|tigre|tigre|호랑이
Hayvanlar|🐆|leopar|leopard|Leopard|leopardo|léopard|표범
Hayvanlar|🐴|at yüzü|horse face|Pferdegesicht|cara de caballo|tête de cheval|말 얼굴
Hayvanlar|🫎|sığın|moose|Elch|alce|élan|무스
Hayvanlar|🫏|eşek|donkey|Esel|burro|âne|당나귀
Hayvanlar|🐎|at|horse|Pferd|caballo|cheval|말
Hayvanlar|🦄|tek boynuzlu at|unicorn|Einhorn|unicornio|licorne|유니콘 얼굴
Hayvanlar|🦓|zebra|zebra|Zebra|cebra|zèbre|얼룩말
Hayvanlar|🦌|geyik|deer|Hirsch|ciervo|cerf|사슴
Hayvanlar|🦬|bizon|bison|Bison|bisonte|bison|들소
Hayvanlar|🐮|inek yüzü|cow face|Kuhgesicht|cara de vaca|tête de vache|소 얼굴
Hayvanlar|🐂|öküz|ox|Ochse|buey|bœuf|소
Hayvanlar|🐃|manda|water buffalo|Wasserbüffel|búfalo de agua|buffle|물소
Hayvanlar|🐄|inek|cow|Kuh|vaca|vache|젖소
Hayvanlar|🐷|domuz yüzü|pig face|Schweinegesicht|cara de cerdo|tête de cochon|돼지 얼굴
Hayvanlar|🐖|domuz|pig|Schwein|cerdo|cochon|돼지
Hayvanlar|🐗|yaban domuzu|boar|Wildschwein|jabalí|sanglier|멧돼지
Hayvanlar|🐽|domuz burnu|pig nose|Schweinerüssel|nariz de cerdo|groin|돼지코
Hayvanlar|🐏|koç|ram|Widder|carnero|bélier|숫양
Hayvanlar|🐑|koyun|ewe|Schaf|oveja|mouton|양
Hayvanlar|🐐|keçi|goat|Ziege|cabra|chèvre|염소
Hayvanlar|🐪|deve|camel|Dromedar|dromedario|dromadaire|낙타
Hayvanlar|🐫|iki hörgüçlü deve|two-hump camel|Kamel|camello|chameau|쌍봉 낙타
Hayvanlar|🦙|lama|llama|Lama|llama|lama|라마
Hayvanlar|🦒|zürafa|giraffe|Giraffe|jirafa|girafe|기린
Hayvanlar|🐘|fil|elephant|Elefant|elefante|éléphant|코끼리
Hayvanlar|🦣|mamut|mammoth|Mammut|mamut|mammouth|매머드
Hayvanlar|🦏|gergedan|rhinoceros|Nashorn|rinoceronte|rhinocéros|코뿔소
Hayvanlar|🦛|hipopotam|hippopotamus|Nilpferd|hipopótamo|hippopotame|하마
Hayvanlar|🐭|fare yüzü|mouse face|Mäusegesicht|cara de ratón|tête de souris|쥐 얼굴
Hayvanlar|🐁|fare|mouse|Maus|ratón|souris|생쥐
Hayvanlar|🐀|sıçan|rat|Ratte|rata|rat|쥐
Hayvanlar|🐹|hamster|hamster|Hamster|hámster|hamster|햄스터 얼굴
Hayvanlar|🐰|tavşan yüzü|rabbit face|Hasengesicht|cara de conejo|tête de lapin|토끼 얼굴
Hayvanlar|🐇|tavşan|rabbit|Hase|conejo|lapin|토끼
Hayvanlar|🐿|sincap|chipmunk|Streifenhörnchen|ardilla|écureuil|얼룩다람쥐
Hayvanlar|🦫|kunduz|beaver|Biber|castor|castor|비버
Hayvanlar|🦔|kirpi|hedgehog|Igel|erizo|hérisson|고슴도치
Hayvanlar|🦇|yarasa|bat|Fledermaus|murciélago|chauve-souris|박쥐
Hayvanlar|🐻|ayı|bear|Bär|oso|ours|곰 얼굴
Hayvanlar|🐨|koala|koala|Koala|koala|koala|코알라
Hayvanlar|🐼|panda|panda|Panda|panda|panda|판다 얼굴
Hayvanlar|🦥|tembel hayvan|sloth|Faultier|perezoso|paresseux|나무늘보
Hayvanlar|🦦|su samuru|otter|Otter|nutria|loutre|수달
Hayvanlar|🦨|kokarca|skunk|Stinktier|mofeta|mouffette|스컹크
Hayvanlar|🦘|kanguru|kangaroo|Känguru|canguro|kangourou|캥거루
Hayvanlar|🦡|porsuk|badger|Dachs|tejón|blaireau|오소리
Hayvanlar|🐾|pençe izi|paw prints|Tatzenabdrücke|huellas de pezuñas|empreintes d’animaux|곰발바닥
Hayvanlar|🦃|hindi|turkey|Truthahn|pavo|dindon|칠면조
Hayvanlar|🐔|tavuk|chicken|Huhn|gallina|poule|닭
Hayvanlar|🐓|horoz|rooster|Hahn|gallo|coq|수탉
Hayvanlar|🐣|yumurtadan çıkan civciv|hatching chick|schlüpfendes Küken|pollito rompiendo el cascarón|poussin qui éclôt|알에서 깬 병아리
Hayvanlar|🐤|civciv|baby chick|Küken|pollito|poussin|병아리
Hayvanlar|🐥|önden civciv|front-facing baby chick|Küken von vorne|pollito de frente|poussin de face|정면을 향해 날개를 편 병아리
Hayvanlar|🐦|kuş|bird|Vogel|pájaro|oiseau|새
Hayvanlar|🐧|penguen|penguin|Pinguin|pingüino|pingouin|펭귄
Hayvanlar|🕊|güvercin|dove|Taube|paloma|colombe|비둘기
Hayvanlar|🦅|kartal|eagle|Adler|águila|aigle|독수리
Hayvanlar|🦆|ördek|duck|Ente|pato|canard|오리
Hayvanlar|🦢|kuğu|swan|Schwan|cisne|cygne|백조
Hayvanlar|🦉|baykuş|owl|Eule|búho|chouette|부엉이
Hayvanlar|🦤|dodo kuşu|dodo|Dodo|dodo|dodo|도도새
Hayvanlar|🪶|kuş tüyü|feather|Feder|pluma|plume|깃털
Hayvanlar|🦩|flamingo|flamingo|Flamingo|flamenco|flamant|홍학
Hayvanlar|🦚|tavus kuşu|peacock|Pfau|pavo real|paon|공작
Hayvanlar|🦜|papağan|parrot|Papagei|loro|perroquet|앵무새
Hayvanlar|🪽|kanat|wing|Flügel|ala|aile|날개
Hayvanlar|🪿|kaz|goose|Gans|oca|oie|거위
Hayvanlar|🐸|kurbağa|frog|Frosch|rana|grenouille|개구리 얼굴
Hayvanlar|🐊|timsah|crocodile|Krokodil|cocodrilo|crocodile|악어
Hayvanlar|🐢|kaplumbağa|turtle|Schildkröte|tortuga|tortue|거북이
Hayvanlar|🦎|kertenkele|lizard|Eidechse|lagarto|lézard|도마뱀
Hayvanlar|🐍|yılan|snake|Schlange|serpiente|serpent|뱀
Hayvanlar|🐲|ejderha yüzü|dragon face|Drachengesicht|cara de dragón|tête de dragon|용 얼굴
Hayvanlar|🐉|ejderha|dragon|Drache|dragón|dragon|용
Hayvanlar|🦕|soropod|sauropod|Sauropode|saurópodo|sauropode|초식 공룡
Hayvanlar|🦖|T-Rex|T-Rex|T-Rex|t-rex|T-Rex|티라노사우루스
Hayvanlar|🐋|balina|whale|Wal|ballena|baleine|고래
Hayvanlar|🐬|yunus|dolphin|Delfin|delfín|dauphin|돌고래
Hayvanlar|🦭|fok|seal|Seehund|foca|phoque|물개
Hayvanlar|🐟|balık|fish|Fisch|pez|poisson|물고기
Hayvanlar|🐠|tropikal balık|tropical fish|Tropenfisch|pez tropical|poisson tropical|열대어
Hayvanlar|🐡|balon balığı|blowfish|Kugelfisch|pez globo|poisson-lune|복어
Hayvanlar|🦈|köpek balığı|shark|Hai|tiburón|requin|상어
Hayvanlar|🐙|ahtapot|octopus|Oktopus|pulpo|pieuvre|문어
Hayvanlar|🐚|deniz kabuğu|spiral shell|Schneckenhaus|caracola|coquille en spirale|달팽이집
Hayvanlar|🪸|mercan|coral|Koralle|coral|corail|산호초
Hayvanlar|🪼|denizanası|jellyfish|Qualle|medusa|méduse|해파리
Hayvanlar|🦀|yengeç|crab|Krebs|cangrejo|crabe|꽃게
Hayvanlar|🦞|ıstakoz|lobster|Hummer|bogavante|homard|바닷가재
Hayvanlar|🦐|karides|shrimp|Garnele|gamba|crevette|새우
Hayvanlar|🦑|mürekkep balığı|squid|Tintenfisch|calamar|calamar|오징어
Hayvanlar|🦪|istiridye|oyster|Auster|ostra|huître|굴
Hayvanlar|🐌|salyangoz|snail|Schnecke|caracol|escargot|달팽이
Hayvanlar|🦋|kelebek|butterfly|Schmetterling|mariposa|papillon|나비
Hayvanlar|🐛|tırtıl|bug|Raupe|bicho|chenille|송충이
Hayvanlar|🐜|karınca|ant|Ameise|hormiga|fourmi|개미
Hayvanlar|🐝|bal arısı|honeybee|Biene|abeja|abeille|꿀벌
Hayvanlar|🪲|böcek|beetle|Käfer|escarabajo|scarabée|딱정벌레
Hayvanlar|🐞|uğur böceği|lady beetle|Marienkäfer|mariquita|coccinelle|무당벌레
Hayvanlar|🦗|cırcır böceği|cricket|Grille|grillo|criquet|귀뚜라미
Hayvanlar|🪳|hamam böceği|cockroach|Kakerlake|cucaracha|cafard|바퀴벌레
Hayvanlar|🕷|örümcek|spider|Spinne|araña|araignée|거미
Hayvanlar|🕸|örümcek ağı|spider web|Spinnennetz|tela de araña|toile d’araignée|거미줄
Hayvanlar|🦂|akrep|scorpion|Skorpion|escorpión|scorpion|전갈
Hayvanlar|🦟|sivrisinek|mosquito|Mücke|mosquito|moustique|모기
Hayvanlar|🪰|karasinek|fly|Fliege|mosca|mouche|파리
Hayvanlar|🪱|solucan|worm|Wurm|gusano|lombric|지렁이
Hayvanlar|🦠|mikrop|microbe|Mikrobe|microbio|microbe|미생물
Bitkiler|💐|buket|bouquet|Blumenstrauß|ramo de flores|bouquet|꽃다발
Bitkiler|🌸|kiraz çiçeği|cherry blossom|Kirschblüte|flor de cerezo|fleur de cerisier|벚꽃
Bitkiler|💮|beyaz çiçek|white flower|Blumenstempel|flor blanca|fleur blanche|흰 꽃
Bitkiler|🪷|nilüfer|lotus|Lotusblüte|loto|lotus|연꽃
Bitkiler|🏵|çiçek rozet|rosette|Rosette|roseta|rosette|장미
Bitkiler|🌹|gül|rose|Rose|rosa|rose|장미꽃
Bitkiler|🥀|solmuş çiçek|wilted flower|welke Blume|flor marchita|fleur fanée|시든 꽃
Bitkiler|🌺|çingülü|hibiscus|Hibiskus|flor de hibisco|hibiscus|무궁화
Bitkiler|🌻|ayçiçeği|sunflower|Sonnenblume|girasol|tournesol|해바라기
Bitkiler|🌼|çiçek açma|blossom|gelbe Blüte|flor|bourgeon|꽃송이
Bitkiler|🌷|lale|tulip|Tulpe|tulipán|tulipe|튤립
Bitkiler|🪻|sümbül|hyacinth|Hyazinthe|campanilla|jacinthe|히아신스
Bitkiler|🌱|filizlenme|seedling|Spross|planta joven|jeune pousse|새싹
Bitkiler|🪴|saksı bitkisi|potted plant|Topfpflanze|planta de maceta|plante en pot|분재
Bitkiler|🌲|yaprak dökmeyen ağaç|evergreen tree|Nadelbaum|árbol de hoja perenne|conifère|소나무
Bitkiler|🌳|yaprak döken ağaç|deciduous tree|Laubbaum|árbol de hoja caduca|arbre à feuilles caduques|나무
Bitkiler|🌴|palmiye ağacı|palm tree|Palme|palmera|palmier|야자수
Bitkiler|🌵|kaktüs|cactus|Kaktus|cactus|cactus|선인장
Bitkiler|🌾|pirinç bitkisi|sheaf of rice|Reisähre|espiga de arroz|plant de riz|벼
Bitkiler|🌿|ot|herb|Kräuter|hierba|feuille|풀
Bitkiler|☘|yonca|shamrock|Kleeblatt|trébol|trèfle|토끼풀
Bitkiler|🍀|dört yapraklı yonca|four leaf clover|Glücksklee|trébol de cuatro hojas|trèfle à quatre feuilles|네잎클로버
Bitkiler|🍁|akçaağaç yaprağı|maple leaf|Ahornblatt|hoja de arce|feuille d’érable|단풍잎
Bitkiler|🍂|düşen yapraklar|fallen leaf|Laub|hojas caídas|feuille morte|낙엽
Bitkiler|🍃|rüzgardaki yaprak|leaf fluttering in wind|Blätter im Wind|hojas revoloteando al viento|feuille virevoltante|바람에 흔들리는 나뭇잎
Bitkiler|🪹|boş yuva|empty nest|leeres Nest|nido vacío|nid vide|빈 둥지
Bitkiler|🪺|yumurta bulunan yuva|nest with eggs|Nest mit Eiern|nido con huevos|nid avec œufs|알이 들어 있는 둥지
Bitkiler|🍄|mantar|mushroom|Fliegenpilz|champiñón|champignon|버섯
Bitkiler|🪾|yapraksız ağaç|leafless tree|kahler Baum|árbol sin hojas|arbre sans feuille|잎이 없는 나무
Meyve ve sebze|🍇|üzüm|grapes|Trauben|uvas|raisin|포도
Meyve ve sebze|🍈|kavun|melon|Honigmelone|melón|melon|멜론
Meyve ve sebze|🍉|karpuz|watermelon|Wassermelone|sandía|pastèque|수박
Meyve ve sebze|🍊|mandalina|tangerine|Mandarine|mandarina|mandarine|귤
Meyve ve sebze|🍋|limon|lemon|Zitrone|limón|citron|레몬
Meyve ve sebze|🍌|muz|banana|Banane|plátano|banane|바나나
Meyve ve sebze|🍍|ananas|pineapple|Ananas|piña|ananas|파인애플
Meyve ve sebze|🥭|mango|mango|Mango|mango|mangue|망고
Meyve ve sebze|🍎|kırmızı elma|red apple|roter Apfel|manzana roja|pomme rouge|빨간 사과
Meyve ve sebze|🍏|yeşil elma|green apple|grüner Apfel|manzana verde|pomme verte|초록 사과
Meyve ve sebze|🍐|armut|pear|Birne|pera|poire|배
Meyve ve sebze|🍑|şeftali|peach|Pfirsich|melocotón|pêche|복숭아
Meyve ve sebze|🍒|kiraz|cherries|Kirschen|cerezas|cerises|체리
Meyve ve sebze|🍓|çilek|strawberry|Erdbeere|fresa|fraise|딸기
Meyve ve sebze|🫐|yaban mersini|blueberries|Blaubeeren|arándanos|myrtilles|블루베리
Meyve ve sebze|🥝|kivi|kiwi fruit|Kiwi|kiwi|kiwi|키위
Meyve ve sebze|🍅|domates|tomato|Tomate|tomate|tomate|토마토
Meyve ve sebze|🫒|zeytin|olive|Olive|aceituna|olive|올리브
Meyve ve sebze|🥥|Hindistan cevizi|coconut|Kokosnuss|coco|noix de coco|코코넛
Meyve ve sebze|🥑|avokado|avocado|Avocado|aguacate|avocat|아보카도
Meyve ve sebze|🍆|patlıcan|eggplant|Aubergine|berenjena|aubergine|가지
Meyve ve sebze|🥔|patates|potato|Kartoffel|patata|pomme de terre|감자
Meyve ve sebze|🥕|havuç|carrot|Karotte|zanahoria|carotte|당근
Meyve ve sebze|🌽|mısır koçanı|ear of corn|Maiskolben|espiga de maíz|épi de maïs|옥수수
Meyve ve sebze|🌶|acı biber|hot pepper|Peperoni|chile picante|piment rouge|홍고추
Meyve ve sebze|🫑|dolma biber|bell pepper|Paprika|pimiento|poivron|피망
Meyve ve sebze|🥒|salatalık|cucumber|Gurke|pepino|concombre|오이
Meyve ve sebze|🥬|yeşil yapraklı sebze|leafy green|Blattgemüse|verdura de hoja verde|légume à feuilles vertes|녹색 채소
Meyve ve sebze|🥦|brokoli|broccoli|Brokkoli|brócoli|brocoli|브로콜리
Meyve ve sebze|🧄|sarımsak|garlic|Knoblauch|ajo|ail|마늘
Meyve ve sebze|🧅|soğan|onion|Zwiebel|cebolla|oignon|양파
Meyve ve sebze|🥜|yer fıstığı|peanuts|Erdnuss|cacahuetes|cacahuètes|땅콩
Meyve ve sebze|🫘|fasulye|beans|Bohnen|alubias|haricots|콩
Meyve ve sebze|🌰|kestane|chestnut|Kastanie|castaña|châtaigne|밤
Meyve ve sebze|🫚|kök zencefil|ginger root|Ingwer|raíz de jengibre|racine de gingembre|생강 뿌리
Meyve ve sebze|🫛|kabuklu bezelye|pea pod|Erbsenschote|vaina|cosse de petits pois|완두콩 꼬투리
Meyve ve sebze|🫜|kök sebze|root vegetable|Wurzelgemüse|túberculo comestible|légume-racine|뿌리채소
Yemek|🍞|ekmek|bread|Brot|pan de molde|pain|빵
Yemek|🥐|kruvasan|croissant|Croissant|cruasán|croissant|크루아상
Yemek|🥖|baget ekmek|baguette bread|Baguette|baguete|baguette|바게트
Yemek|🫓|yassı ekmek|flatbread|Fladenbrot|pan sin levadura|galette|플랫브레드
Yemek|🥨|pretzel|pretzel|Brezel|bretzel|bretzel|프레첼
Yemek|🥯|simit|bagel|Bagel|bagel|bagel|베이글
Yemek|🥞|krep|pancakes|Pfannkuchen|tortitas|pancakes|팬케이크
Yemek|🧇|waffle|waffle|Waffel|gofre|gaufre|와플
Yemek|🧀|peynir dilimi|cheese wedge|Käsestück|cuña de queso|part de fromage|치즈 조각
Yemek|🍖|kemikli et|meat on bone|Fleischhachse|carne con hueso|viande sur un os|고기
Yemek|🍗|tavuk butu|poultry leg|Hähnchenschenkel|muslo de pollo|cuisse de poulet|닭다리
Yemek|🥩|parça et|cut of meat|Fleischstück|corte de carne|morceau de viande|고깃덩이
Yemek|🥓|domuz pastırması|bacon|Bacon|beicon|lard|베이컨
Yemek|🍔|hamburger|hamburger|Hamburger|hamburguesa|hamburger|햄버거
Yemek|🍟|patates kızartması|french fries|Pommes frites|patatas fritas|frites|감자튀김
Yemek|🍕|pizza dilimi|pizza|Pizza|pizza|pizza|피자
Yemek|🌭|sosisli sandviç|hot dog|Hotdog|perrito caliente|hot dog|핫도그
Yemek|🥪|sandviç|sandwich|Sandwich|sándwich|sandwich|샌드위치
Yemek|🌮|tako|taco|Taco|taco|taco|타코
Yemek|🌯|burito|burrito|Burrito|burrito|burrito|부리또
Yemek|🫔|tamale|tamale|Tamale|tamal|tamal|타말레
Yemek|🥙|dürüm|stuffed flatbread|Döner|pan relleno|kebab|밀전병에 싼 요리
Yemek|🧆|falafel|falafel|Falafel|falafel|falafels|팔라펠
Yemek|🥚|yumurta|egg|Ei|huevo|œuf|달걀
Yemek|🍳|yemek pişirme|cooking|Spiegelei in Bratpfanne|cocinar|œuf au plat|프라이팬
Yemek|🥘|sahanda yemek|shallow pan of food|Pfannengericht|paella|plat mitonné|납작한 냄비
Yemek|🍲|yemek tenceresi|pot of food|Topf mit Essen|olla de comida|marmite|국
Yemek|🫕|fondü|fondue|Fondue|fondue|fondue|퐁듀
Yemek|🥣|kaşıklı kase|bowl with spoon|Schüssel mit Löffel|cuenco con cuchara|bol avec cuillère|스푼과 사발
Yemek|🥗|yeşil salata|green salad|Salat|ensalada|salade verte|야채샐러드
Yemek|🍿|patlamış mısır|popcorn|Popcorn|palomitas|pop-corn|팝콘
Yemek|🧈|tereyağı|butter|Butter|mantequilla|beurre|버터
Yemek|🧂|tuz|salt|Salz|sal|sel|소금
Yemek|🥫|konserve gıda|canned food|Konserve|comida enlatada|aliments en conserve|통조림
Yemek|🍱|bento|bento box|Bento-Box|caja de bento|boîte déjeuner|도시락
Yemek|🍘|pirinç gevreği|rice cracker|Reiscracker|galleta de arroz|galette de riz|주먹밥
Yemek|🍙|pirinç topu|rice ball|Reisbällchen|bola de arroz|boulette de riz|삼각 김밥
Yemek|🍚|pilav|cooked rice|Reis in Schüssel|arroz cocido|bol de riz|밥
Yemek|🍛|körili pilav|curry rice|Reis mit Curry|arroz con curry|riz au curry|카레라이스
Yemek|🍜|erişte|steaming bowl|Schüssel und Essstäbchen|tazón de fideos|bol fumant|국수
Yemek|🍝|spagetti|spaghetti|Spaghetti|espagueti|spaghetti|스파게티
Yemek|🍠|fırınlanmış patates|roasted sweet potato|geröstete Süßkartoffel|patata asada|patate douce|고구마
Yemek|🍢|oden|oden|Oden|brocheta|brochette de poisson|오뎅
Yemek|🍣|suşi|sushi|Sushi|sushi|sushi|초밥
Yemek|🍤|kızarmış karides|fried shrimp|frittierte Garnele|gamba frita|beignet de crevette|새우튀김
Yemek|🍥|balık köftesi|fish cake with swirl|Fischfrikadelle|pastel de pescado japonés|croquette de poisson|어묵
Yemek|🥮|ay pastası|moon cake|Mondkuchen|pastel de luna|gâteau de lune|월병
Yemek|🍡|pirinç tatlısı|dango|Dango|dango|brochette de bonbons|떡꼬치
Yemek|🥟|mantı|dumpling|Teigtasche|dumpling|boulette de pâte|만두
Yemek|🥠|fal kurabiyesi|fortune cookie|Glückskeks|galleta de la fortuna|biscuit chinois|포츈 쿠키
Yemek|🥡|yiyecek paketi|takeout box|Takeaway-Schachtel|caja para llevar|boîte à emporter|테이크아웃 상자
Yemek|🍦|yumuşak dondurma|soft ice cream|Softeis|cucurucho de helado|glace italienne|소프트 아이스크림
Yemek|🍧|meyveli buz|shaved ice|Wassereis|granizado hawaiano|granité|샤베트 아이스크림
Yemek|🍨|dondurma|ice cream|Eiscreme|helado|glace|아이스크림
Yemek|🍩|donut|doughnut|Donut|dónut|doughnut|도넛
Yemek|🍪|kurabiye|cookie|Keks|galleta|cookie|쿠키
Yemek|🎂|doğum günü pastası|birthday cake|Geburtstagskuchen|tarta de cumpleaños|gâteau d’anniversaire|생일 케이크
Yemek|🍰|pasta dilimi|shortcake|Torte|trozo de tarta|gâteau sablé|조각 케익
Yemek|🧁|cupcake|cupcake|Cupcake|magdalena|cupcake|컵케이크
Yemek|🥧|tart|pie|Kuchen|pastel|tarte|파이
Yemek|🍫|çikolata|chocolate bar|Schokoladentafel|tableta de chocolate|barre chocolatée|초콜렛
Yemek|🍬|şekerleme|candy|Bonbon|caramelo|bonbon|사탕
Yemek|🍭|lolipop|lollipop|Lutscher|piruleta|sucette|롤리팝
Yemek|🍮|krem karamel|custard|Pudding|flan|crème renversée|커스타드 푸딩
Yemek|🍯|bal kabı|honey pot|Honigtopf|tarro de miel|pot de miel|꿀
Mutfak|🍼|biberon|baby bottle|Babyflasche|biberón|biberon|젖병
Mutfak|🥛|süt bardağı|glass of milk|Glas Milch|vaso de leche|verre de lait|우유 한잔
Mutfak|☕|sıcak içecek|hot beverage|Heißgetränk|bebida caliente|boisson chaude|뜨거운 음료
Mutfak|🫖|demlik|teapot|Teekanne|tetera|théière|찻주전자
Mutfak|🍵|çay fincanı|teacup without handle|Teetasse ohne Henkel|tazón de té|tasse|차
Mutfak|🍶|sake|sake|Sake-Flasche mit Tasse|sake|saké|사케
Mutfak|🍾|patlayan mantarlı şişe|bottle with popping cork|Flasche mit knallendem Korken|botella descorchada|bouteille de champagne|코르크가 튀어나오고 있는 병
Mutfak|🍷|şarap kadehi|wine glass|Weinglas|copa de vino|verre de vin|와인잔
Mutfak|🍸|kokteyl kadehi|cocktail glass|Cocktailglas|copa de cóctel|cocktail|칵테일
Mutfak|🍹|tropik içecek|tropical drink|Cocktail|bebida tropical|cocktail tropical|음료수
Mutfak|🍺|bira kupası|beer mug|Bierkrug|jarra de cerveza|chope|맥주잔
Mutfak|🍻|bira kupaları tokuşturma|clinking beer mugs|Bierkrüge|jarras de cerveza brindando|chopes de bière|맥주
Mutfak|🥂|kadeh tokuşturma|clinking glasses|Sektgläser|copas brindando|trinquer|건배하는 샴페인 잔
Mutfak|🥃|kısa ve geniş bardak|tumbler glass|Trinkglas|vaso de whisky|verre tumbler|양주잔
Mutfak|🫗|dökülen sıvı|pouring liquid|Flüssigkeit ausgießen|líquido derramándose|verser un liquide|쏟아져 나오는 액체
Mutfak|🥤|pipetli bardak|cup with straw|Becher mit Strohhalm|vaso con pajita|gobelet avec paille|빨대와 컵
Mutfak|🧋|bubble tea|bubble tea|Bubble Tea|té de burbujas|thé aux perles|버블티
Mutfak|🧃|içecek kutusu|beverage box|Trinkpäckchen|tetrabrik|briquette de jus|음료 팩
Mutfak|🧉|mate çayı|mate|Mate-Tee|mate|maté|마테차
Mutfak|🧊|buz küpü|ice|Eiswürfel|cubito de hielo|glaçon|얼음
Mutfak|🥢|yemek çubukları|chopsticks|Essstäbchen|palillos|baguettes|젓가락
Mutfak|🍴|çatal ve bıçak|fork and knife|Messer und Gabel|tenedor y cuchillo|fourchette et couteau|포크와 나이프
Mutfak|🥄|kaşık|spoon|Löffel|cuchara|cuillère|숟가락
Mutfak|🔪|mutfak bıçağı|kitchen knife|Küchenmesser|cuchillo de cocina|couteau de cuisine|식칼
Mutfak|🫙|kavanoz|jar|Einmachglas|tarro|bocal|작은 병
Mutfak|🏺|amfora|amphora|Amphore|ánfora|amphore|암포라
Şehir ve doğa|🗺|dünya haritası|world map|Weltkarte|mapa mundial|carte du monde|세계 지도
Şehir ve doğa|🗾|Japonya haritası|map of Japan|Umriss von Japan|mapa de Japón|carte du Japon|일본 지도
Şehir ve doğa|🧭|pusula|compass|Kompass|brújula|boussole|나침반
Şehir ve doğa|🏔|karla kaplı dağ|snow-capped mountain|schneebedeckter Berg|montaña con nieve|montagne enneigée|눈 덮인 산
Şehir ve doğa|⛰|dağ|mountain|Berg|montaña|montagne|산
Şehir ve doğa|🌋|yanardağ|volcano|Vulkan|volcán|volcan|화산
Şehir ve doğa|🗻|Fuji Dağı|mount fuji|Fuji|monte Fuji|mont Fuji|후지산
Şehir ve doğa|🏕|kamp|camping|Camping|camping|camping|캠핑
Şehir ve doğa|🏖|plaj ve şemsiye|beach with umbrella|Strand mit Sonnenschirm|playa y sombrilla|plage avec parasol|파라솔이 있는 해변
Şehir ve doğa|🏜|çöl|desert|Wüste|desierto|désert|사막
Şehir ve doğa|🏝|ıssız ada|desert island|einsame Insel|isla desierta|île déserte|사막 섬
Şehir ve doğa|🏞|milli park|national park|Nationalpark|parque nacional|parc national|국립공원
Şehir ve doğa|🏟|stadyum|stadium|Stadion|estadio|stade|경기장
Şehir ve doğa|🏛|tarihi yapı|classical building|antikes Gebäude|edificio clásico|monument classique|고전 양식의 건축물
Şehir ve doğa|🏗|bina inşaatı|building construction|Kran|construcción|construction d’un bâtiment|건물 공사
Şehir ve doğa|🧱|tuğla|brick|Ziegelstein|ladrillo|brique|벽돌
Şehir ve doğa|🪨|kaya|rock|Felsen|piedra|rocher|바위
Şehir ve doğa|🪵|kütük|wood|Holz|madera|bois|목재
Şehir ve doğa|🛖|kulübe|hut|Hütte|cabaña|hutte|오두막
Şehir ve doğa|🏘|evler|houses|Wohnhäuser|casas|maisons|주택 건물
Şehir ve doğa|🏚|terkedilmiş ev|derelict house|verfallenes Haus|casa abandonada|maison abandonnée|낡은 주택 건물
Şehir ve doğa|🏠|ev|house|Haus|casa|maison|집
Şehir ve doğa|🏡|bahçeli ev|house with garden|Haus mit Garten|casa con jardín|maison avec jardin|정원이 있는 집
Şehir ve doğa|🏢|ofis binası|office building|Bürogebäude|edificio de oficinas|immeuble de bureaux|빌딩
Şehir ve doğa|🏣|Japon postanesi|Japanese post office|japanisches Postgebäude|oficina de correos japonesa|bureau de poste japonais|일본 우체국
Şehir ve doğa|🏤|postane|post office|Postgebäude|oficina de correos europea|bureau de poste|우체국
Şehir ve doğa|🏥|hastane|hospital|Krankenhaus|hospital|hôpital|병원
Şehir ve doğa|🏦|banka|bank|Bank|banco|banque|은행
Şehir ve doğa|🏨|otel|hotel|Hotel|hotel|hôtel|호텔
Şehir ve doğa|🏩|aşk oteli|love hotel|Stundenhotel|hotel del amor|love hotel|모텔
Şehir ve doğa|🏪|sürekli açık market|convenience store|Minimarkt|tienda 24 horas|supérette|편의점
Şehir ve doğa|🏫|okul|school|Schule|colegio|école|학교
Şehir ve doğa|🏬|çok katlı mağaza|department store|Kaufhaus|grandes almacenes|grand magasin|백화점
Şehir ve doğa|🏭|fabrika|factory|Fabrik|fábrica|usine|공장
Şehir ve doğa|🏯|Japon şatosu|Japanese castle|japanisches Schloss|castillo japonés|château japonais|일본 성
Şehir ve doğa|🏰|şato|castle|Schloss|castillo europeo|château|유럽 성
Şehir ve doğa|💒|düğün|wedding|Hochzeit|iglesia celebrando boda|mariage|결혼식
Şehir ve doğa|🗼|Tokyo kulesi|Tokyo tower|Tokyo Tower|Torre de Tokio|tour de Tokyo|도쿄 타워
Şehir ve doğa|🗽|Özgürlük Heykeli|Statue of Liberty|Freiheitsstatue|Estatua de la Libertad|statue de la Liberté|자유의 여신상
Şehir ve doğa|⛪|kilise|church|Kirche|iglesia|église|교회
Şehir ve doğa|🕌|cami|mosque|Moschee|mezquita|mosquée|모스크
Şehir ve doğa|🛕|Hindu tapınağı|hindu temple|Hindutempel|templo hindú|temple hindou|힌두교 사원
Şehir ve doğa|🕍|sinagog|synagogue|Synagoge|sinagoga|synagogue|시나고그
Şehir ve doğa|⛩|Şinto tapınağı|shinto shrine|Shinto-Schrein|santuario sintoísta|sanctuaire shinto|신토 신사
Şehir ve doğa|🕋|Kâbe|kaaba|Kaaba|Kaaba|kaaba|카바
Şehir ve doğa|⛲|fıskiye|fountain|Springbrunnen|fuente|fontaine|분수
Şehir ve doğa|⛺|çadır|tent|Zelt|tienda de campaña|tente|텐트
Şehir ve doğa|🌁|sisli|foggy|neblig|bruma|brume|자욱한 안개
Şehir ve doğa|🌃|yıldızlı gece|night with stars|Sternenhimmel|noche estrellada|nuit étoilée|밤하늘 별
Şehir ve doğa|🏙|şehir manzarası|cityscape|Skyline|paisaje urbano|ville|도시 전경
Şehir ve doğa|🌅|güneşin doğuşu|sunrise|Sonnenaufgang über dem Meer|amanecer|soleil levant|일출
Şehir ve doğa|🌆|şehirde alacakaranlık|cityscape at dusk|Abendstimmung in der Stadt|ciudad al atardecer|ville au crépuscule|도시 야경
Şehir ve doğa|🌇|gün batımı|sunset|Sonnenuntergang in der Stadt|puesta del sol|coucher de soleil|일몰
Şehir ve doğa|🌉|gece vakti köprü|bridge at night|Brücke vor Nachthimmel|puente de noche|pont de nuit|밤하늘을 배경으로 하는 다리
Şehir ve doğa|♨|kaplıca|hot springs|heiße Quellen|aguas termales|sources chaudes|온천
Şehir ve doğa|🎠|atlıkarınca|carousel horse|Karussellpferd|caballo de tiovivo|cheval de manège|회전 목마
Şehir ve doğa|🛝|kaydırak|playground slide|Spielplatzrutsche|tobogán|toboggan|미끄럼틀
Şehir ve doğa|🎡|dönme dolap|ferris wheel|Riesenrad|noria de feria|grande roue|관람차
Şehir ve doğa|🎢|hız treni|roller coaster|Achterbahn|montaña rusa|montagnes russes|롤러코스터
Şehir ve doğa|💈|berber dükkanı|barber pole|Barbershop-Säule|poste de barbero|enseigne de barbier|이발소
Şehir ve doğa|🎪|sirk çadırı|circus tent|Zirkuszelt|carpa de circo|chapiteau|서커스
Ulaşım|🚂|buharlı lokomotif|locomotive|Dampflokomotive|locomotora de vapor|locomotive|기관차
Ulaşım|🚃|vagon|railway car|Eisenbahnwagen|vagón|wagon|전철
Ulaşım|🚆|tren|train|Zug|tren|train|기차
Ulaşım|🚇|metro|metro|U-Bahn|metro|métro|지하철
Ulaşım|🚈|hafif raylı|light rail|S-Bahn|tren ligero|métro léger|경전철
Ulaşım|🚉|tren istasyonu|station|Bahnhof|estación de tren|gare|기차역
Ulaşım|🚊|tramvay|tram|Straßenbahn|tranvía|tramway|트램
Ulaşım|🚝|monoray|monorail|Einschienenbahn|monorraíl|monorail|모노레일
Ulaşım|🚞|dağ demiryolu|mountain railway|Bergbahn|ferrocarril de montaña|train de montagne|기차 터널
Ulaşım|🚋|tramvay vagonu|tram car|Straßenbahnwagen|vagón de tranvía|wagon de tramway|트램 차량
Ulaşım|🚌|otobüs|bus|Bus|autobús|bus|버스
Ulaşım|🚍|yaklaşan otobüs|oncoming bus|Bus von vorne|autobús próximo|bus de face|오고 있는 버스
Ulaşım|🚎|troleybüs|trolleybus|Oberleitungsbus|trolebús|trolleybus|트롤리 버스
Ulaşım|🚐|minibüs|minibus|Kleinbus|minibús|minibus|미니버스
Ulaşım|🚑|ambulans|ambulance|Krankenwagen|ambulancia|ambulance|구급차
Ulaşım|🚒|itfaiye arabası|fire engine|Feuerwehrauto|coche de bomberos|camion de pompier|소방차
Ulaşım|🚓|polis arabası|police car|Polizeiwagen|coche de policía|voiture de police|경찰차
Ulaşım|🚔|yaklaşan polis arabası|oncoming police car|Polizeiwagen von vorne|coche de policía próximo|voiture de police de face|오고 있는 경찰차
Ulaşım|🚕|taksi|taxi|Taxi|taxi|taxi|택시
Ulaşım|🚖|yaklaşan taksi|oncoming taxi|Taxi von vorne|taxi próximo|taxi de face|오고 있는 택시
Ulaşım|🚗|araba|automobile|Auto|coche|voiture|자동차
Ulaşım|🚘|yaklaşan araba|oncoming automobile|Auto von vorne|coche próximo|voiture de face|오고 있는 자동차
Ulaşım|🚙|cip|sport utility vehicle|Wohnmobil|vehículo deportivo utilitario|véhicule utilitaire sport|지프
Ulaşım|🛻|pikap|pickup truck|Pick-up|camioneta|pick-up|픽업트럭
Ulaşım|🚚|nakliye kamyonu|delivery truck|Lieferwagen|camión de reparto|camion de livraison|운송 트럭
Ulaşım|🚛|tır|articulated lorry|Sattelzug|camión articulado|semi-remorque|트레일러 트럭
Ulaşım|🚜|traktör|tractor|Traktor|tractor|tracteur|트랙터
Ulaşım|🏎|yarış arabası|racing car|Rennauto|coche de carreras|voiture de course|경주용 자동차
Ulaşım|🏍|motosiklet|motorcycle|Motorrad|moto|moto|오토바이
Ulaşım|🛵|motorlu skuter|motor scooter|Motorroller|scooter|scooter|스쿠터
Ulaşım|🦽|tekerlekli sandalye|manual wheelchair|manueller Rollstuhl|silla de ruedas manual|fauteuil roulant manuel|수동 휠체어
Ulaşım|🛺|elektrikli çekçek|auto rickshaw|Autorikscha|mototaxi|tuk tuk|경삼륜차
Ulaşım|🚲|bisiklet|bicycle|Fahrrad|bicicleta|vélo|자전거
Ulaşım|🛴|ayakla sürülen skuter|kick scooter|Tretroller|patinete|trottinette|킥보드
Ulaşım|🛹|kaykay|skateboard|Skateboard|monopatín|planche à roulettes|스케이트보드
Ulaşım|🛼|paten|roller skate|Rollschuh|patines|patin à roulettes|롤러스케이트
Ulaşım|🚏|otobüs durağı|bus stop|Bushaltestelle|parada de autobús|arrêt de bus|버스 정류장
Ulaşım|🛣|otoban|motorway|Autobahn|autopista|autoroute|고속도로
Ulaşım|🛤|tren yolu|railway track|Bahngleis|vía de tren|voie ferrée|철도 선로
Ulaşım|🛢|petrol varili|oil drum|Ölfass|barril de petróleo|baril de pétrole|기름통
Ulaşım|⛽|akaryakıt istasyonu|fuel pump|Tanksäule|surtidor de gasolina|pompe à essence|주유소
Ulaşım|🛞|tekerlek|wheel|Autorad|rueda|roue|휠
Ulaşım|🚨|polis lambası|police car light|Polizeilicht|luces de policía|gyrophare|사이렌
Ulaşım|🚥|yatay trafik ışıkları|horizontal traffic light|horizontale Verkehrsampel|semáforo horizontal|feu tricolore horizontal|가로 신호등
Ulaşım|🚦|dikey trafik ışıkları|vertical traffic light|vertikale Verkehrsampel|semáforo|feu tricolore vertical|세로 신호등
Ulaşım|🛑|dur işareti|stop sign|Stoppschild|señal de stop|stop|멈춤 표시
Ulaşım|🚧|inşaat|construction|Baustellenabsperrung|obras|travaux|공사 중
Ulaşım|⚓|çıpa|anchor|Anker|ancla|ancre|닻
Ulaşım|🛟|cankurtaran simidi|ring buoy|Rettungsring|salvavidas|bouée de sauvetage|구명부환
Ulaşım|⛵|yelkenli tekne|sailboat|Segelboot|velero|voilier|돛단배
Ulaşım|🛶|kano|canoe|Kanu|canoa|canoë|카누
Ulaşım|🚤|sürat teknesi|speedboat|Schnellboot|lancha motora|hors-bord|쾌속정
Ulaşım|🛳|yolcu gemisi|passenger ship|Passagierschiff|barco de pasajeros|paquebot|여객선
Ulaşım|⛴|feribot|ferry|Fähre|ferri|ferry|페리
Ulaşım|🛥|motorlu tekne|motor boat|Motorboot|barco a motor|bateau à moteur|모터보트
Ulaşım|🚢|gemi|ship|Schiff|barco|navire|선박
Ulaşım|✈|uçak|airplane|Flugzeug|avión|avion|비행기
Ulaşım|🛩|küçük uçak|small airplane|kleines Flugzeug|avioneta|petit avion|경비행기
Ulaşım|🛫|kalkan uçak|airplane departure|Abflug|avión despegando|avion au décollage|비행기 이륙
Ulaşım|🛬|inen uçak|airplane arrival|Landung eines Flugzeugs|avión aterrizando|avion à l’atterrissage|비행기 착륙
Ulaşım|🪂|paraşüt|parachute|Fallschirm|paracaídas|parachute|낙하산
Ulaşım|💺|koltuk|seat|Sitzplatz|asiento de transporte|siège|좌석
Ulaşım|🚁|helikopter|helicopter|Hubschrauber|helicóptero|hélicoptère|헬리콥터
Ulaşım|🚟|asma demiryolu|suspension railway|Schwebebahn|ferrocarril de suspensión|train suspendu|매달린 케이블카
Ulaşım|🚠|dağ teleferik hattı|mountain cableway|Bergschwebebahn|teleférico de montaña|téléphérique|산악 케이블카
Ulaşım|🚡|teleferik|aerial tramway|Bergseilbahn|teleférico|tramway aérien|케이블카
Ulaşım|🛰|uydu|satellite|Satellit|satélite|satellite|인공위성
Ulaşım|🚀|roket|rocket|Rakete|cohete|fusée|로켓
Ulaşım|🛸|uçan daire|flying saucer|fliegende Untertasse|platillo volante|soucoupe volante|비행접시
Ulaşım|🛎|resepsiyon zili|bellhop bell|Rezeptionsklingel|timbre de hotel|cloche de comptoir|호출 벨
Ulaşım|🧳|bavul|luggage|Gepäck|equipaje|bagage|여행용 가방
Zaman ve hava|⌛|kum saati|hourglass done|Sanduhr|reloj de arena sin tiempo|sablier|시간이 다 된 모래시계
Zaman ve hava|⏳|akan kum saati|hourglass not done|laufende Sanduhr|reloj de arena con tiempo|sablier avec sable qui coule|시간이 남은 모래시계
Zaman ve hava|⌚|kol saati|watch|Armbanduhr|reloj|montre|시계
Zaman ve hava|⏰|çalar saat|alarm clock|Wecker|reloj despertador|réveil|알람 시계
Zaman ve hava|⏱|kronometre|stopwatch|Stoppuhr|cronómetro|chronomètre|스톱워치
Zaman ve hava|⏲|alarm|timer clock|Zeitschaltuhr|temporizador|horloge|타이머 시계
Zaman ve hava|🕰|raf saati|mantelpiece clock|Kaminuhr|reloj de sobremesa|pendule|벽난로 선반 시계
Zaman ve hava|🌑|yeni ay|new moon|Neumond|luna nueva|nouvelle lune|삭
Zaman ve hava|🌒|büyüyen ay|waxing crescent moon|erstes Mondviertel|luna creciente|lune croissante|초승달 상현
Zaman ve hava|🌓|ilk dördün|first quarter moon|zunehmender Halbmond|luna en cuarto creciente|premier quartier de lune|오른쪽 반달
Zaman ve hava|🌔|geniş ay|waxing gibbous moon|zweites Mondviertel|luna gibosa creciente|lune gibbeuse croissante|상현달
Zaman ve hava|🌕|dolunay|full moon|Vollmond|luna llena|pleine lune|보름달
Zaman ve hava|🌖|küçülen ay|waning gibbous moon|drittes Mondviertel|luna gibosa menguante|lune gibbeuse décroissante|하현달
Zaman ve hava|🌗|son dördün|last quarter moon|abnehmender Halbmond|luna en cuarto menguante|dernier quartier de lune|왼쪽 반달
Zaman ve hava|🌘|ince ay|waning crescent moon|letztes Mondviertel|luna menguante|lune décroissante|그믐달 하현
Zaman ve hava|🌙|hilal|crescent moon|Mondsichel|luna|croissant de lune|초승달
Zaman ve hava|🌚|yeni ay yüzü|new moon face|Neumond mit Gesicht|luna nueva con cara|nouvelle lune avec visage|얼굴이 있는 삭
Zaman ve hava|🌡|termometre|thermometer|Thermometer|termómetro|thermomètre|온도계
Zaman ve hava|☀|güneş|sun|Sonne|sol|soleil|태양
Zaman ve hava|🌝|dolunay yüzü|full moon face|Vollmond mit Gesicht|luna llena con cara|pleine lune avec visage|얼굴이 있는 보름달
Zaman ve hava|🌞|güneş yüz|sun with face|Sonne mit Gesicht|sol con cara|soleil avec visage|얼굴이 있는 해
Zaman ve hava|🪐|halkalı gezegen|ringed planet|Ringplanet|planeta con anillos|planète à anneaux|고리가 있는 행성
Zaman ve hava|⭐|yıldız|star|weißer mittelgroßer Stern|estrella|étoile|별
Zaman ve hava|🌟|parıldayan yıldız|glowing star|funkelnder Stern|estrella brillante|étoile brillante|반짝이는 별
Zaman ve hava|🌠|yıldız kayması|shooting star|Sternschnuppe|estrella fugaz|étoile filante|별똥별
Zaman ve hava|🌌|samanyolu|milky way|Milchstraße|Vía Láctea|voie lactée|은하수
Zaman ve hava|☁|bulut|cloud|Wolke|nube|nuage|구름
Zaman ve hava|⛅|bulutlar ardındaki güneş|sun behind cloud|Sonne hinter Wolke|sol detrás de una nube|soleil derrière les nuages|구름 뒤의 해
Zaman ve hava|⛈|şimşek ve yağmurlu bulut|cloud with lightning and rain|Wolke mit Blitz und Regen|nube con rayo y lluvia|nuage avec éclair et pluie|번개가 치는 비구름
Zaman ve hava|🌥|bulutta kaybolan güneş|sun behind large cloud|Sonne hinter großer Wolke|sol detrás de una nube grande|soleil derrière un gros nuage|큰 구름 뒤의 태양
Zaman ve hava|🌧|yağmur bulutu|cloud with rain|Wolke mit Regen|nube con lluvia|nuage avec pluie|비구름
Zaman ve hava|🌨|kar bulutu|cloud with snow|Wolke mit Schnee|nube con nieve|nuage avec neige|눈구름
Zaman ve hava|🌩|şimşek bulutu|cloud with lightning|Wolke mit Blitz|nube con rayo|nuage avec éclair|번개구름
Zaman ve hava|🌪|hortum|tornado|Wirbelsturm|tornado|tornade|토네이도
Zaman ve hava|🌫|sis|fog|Nebel|niebla|brouillard|안개
Zaman ve hava|🌬|rüzgar|wind face|Wind|cara de viento|vent avec visage|얼굴이 있는 바람
Zaman ve hava|🌀|siklon|cyclone|Wirbel|ciclón|cyclone|태풍
Zaman ve hava|🌈|gökkuşağı|rainbow|Regenbogen|arcoíris|arc-en-ciel|무지개
Zaman ve hava|🌂|kapalı şemsiye|closed umbrella|geschlossener Regenschirm|paraguas cerrado|parapluie fermé|접힌 우산
Zaman ve hava|☂|şemsiye|umbrella|Regenschirm|paraguas|parapluie ouvert|우산
Zaman ve hava|⛱|sabit şemsiye|umbrella on ground|aufgestellter Sonnenschirm|sombrilla en la arena|parasol sur le sol|땅에 꽂힌 파라솔
Zaman ve hava|⚡|yüksek voltaj|high voltage|Hochspannung|alto voltaje|haute tension|고압 주의
Zaman ve hava|❄|kar tanesi|snowflake|Schneeflocke|copo de nieve|flocon|눈송이
Zaman ve hava|☃|kardan adam|snowman|Schneemann im Schnee|muñeco de nieve con nieve|bonhomme de neige|눈사람
Zaman ve hava|⛄|kar yağmadan kardan adam|snowman without snow|Schneemann ohne Schneeflocken|muñeco de nieve|bonhomme de neige sans neige|스노우맨
Zaman ve hava|☄|kuyruklu yıldız|comet|Komet|meteorito|comète|혜성
Zaman ve hava|🔥|ateş|fire|Feuer|fuego|feu|불
Zaman ve hava|💧|damlacık|droplet|Tropfen|gota|goutte d’eau|물방울
Zaman ve hava|🌊|dalga|water wave|Welle|ola de mar|vague|파도
Kutlamalar|🎃|kabak fener|jack-o-lantern|Halloweenkürbis|calabaza de Halloween|citrouille|할로윈
Kutlamalar|🎄|Noel ağacı|Christmas tree|Weihnachtsbaum|árbol de Navidad|sapin de Noël|크리스마스 트리
Kutlamalar|🎆|havai fişek|fireworks|Feuerwerk|fuegos artificiales|feu d’artifice|불꽃놀이
Kutlamalar|🎇|fişek|sparkler|Wunderkerze|bengala|cierge magique|불꽃
Kutlamalar|🧨|maytap|firecracker|Feuerwerkskörper|petardo|pétard|폭죽
Kutlamalar|✨|parıltılar|sparkles|funkelnde Sterne|chispas|étincelles|블링블링
Kutlamalar|🎈|balon|balloon|Luftballon|globo|ballon gonflable|풍선
Kutlamalar|🎉|parti konfetisi|party popper|Konfettibombe|cañón de confeti|cotillons|파티
Kutlamalar|🎊|konfeti|confetti ball|Konfettiball|bola de confeti|confettis|박 터트리기
Kutlamalar|🎋|tanabata ağacı|tanabata tree|Tanabata-Baum|árbol de tanabata|arbre à vœux|소원을 건 나무
Kutlamalar|🎍|çam süsleme|pine decoration|Piniendekoration|decoración de pino|bambou décoratif|일본 장식
Kutlamalar|🎎|Japon oyuncak bebekleri|Japanese dolls|japanische Puppen|muñecas japonesas|poupées japonaises|일본 인형
Kutlamalar|🎐|rüzgar çanı|wind chime|japanisches Windspiel|campanilla de viento|carillon éolien|풍경
Kutlamalar|🧧|kırmızı zarf|red envelope|roter Umschlag|sobre rojo|enveloppe rouge|세뱃돈
Kutlamalar|🎀|kurdele|ribbon|pinke Schleife|lazo|ruban|리본
Kutlamalar|🎁|paketlenmiş hediye|wrapped gift|Geschenk|regalo|cadeau|선물
Kutlamalar|🎗|anma kurdelesi|reminder ribbon|Gedenkschleife|lazo conmemorativo|ruban de mémoire|추모 리본
Kutlamalar|🎟|giriş bileti|admission tickets|Eintrittskarten|entradas|billet d’entrée|입장 티켓
Kutlamalar|🎫|bilet|ticket|Ticket|tique|billet|티켓
Kutlamalar|🎖|askeri madalya|military medal|Militärorden|medalla militar|médaille militaire|무공 훈장
Kutlamalar|🏆|zafer kupası|trophy|Pokal|trofeo|trophée|트로피
Kutlamalar|🏅|spor madalyası|sports medal|Sportmedaille|medalla deportiva|médaille sportive|스포츠 메달
Kutlamalar|🥇|birincilik madalyası|1st place medal|Goldmedaille|medalla de oro|médaille d’or|금메달
Kutlamalar|🥈|ikincilik madalyası|2nd place medal|Silbermedaille|medalla de plata|médaille d’argent|은메달
Kutlamalar|🥉|üçüncülük madalyası|3rd place medal|Bronzemedaille|medalla de bronce|médaille de bronze|동메달
Spor ve hobiler|⚽|futbol topu|soccer ball|Fußball|balón de fútbol|ballon de football|축구공
Spor ve hobiler|⚾|beyzbol|baseball|Baseball|béisbol|baseball|야구공
Spor ve hobiler|🥎|softball|softball|Softball|pelota de softball|softball|소프트볼
Spor ve hobiler|🏀|basketbol|basketball|Basketball|balón de baloncesto|basket|농구
Spor ve hobiler|🏐|voleybol|volleyball|Volleyball|pelota de voleibol|volley-ball|배구공
Spor ve hobiler|🏈|amerikan futbolu|american football|Football|balón de fútbol americano|football américain|미식축구공
Spor ve hobiler|🏉|ragbi|rugby football|Rugbyball|balón de rugby|rugby|럭비공
Spor ve hobiler|🎾|tenis|tennis|Tennisball|pelota de tenis|tennis|테니스
Spor ve hobiler|🥏|frizbi|flying disc|Frisbee|disco volador|disque volant|원반
Spor ve hobiler|🎳|bovling|bowling|Bowling|bolos|bowling|볼링
Spor ve hobiler|🏏|kriket|cricket game|Kricket|críquet|cricket|크리켓
Spor ve hobiler|🏑|çim hokeyi|field hockey|Feldhockey|hockey sobre hierba|hockey sur gazon|필드 하키
Spor ve hobiler|🏒|buz hokeyi|ice hockey|Eishockey|hockey sobre hielo|hockey sur glace|아이스 하키와 퍽
Spor ve hobiler|🥍|lakros|lacrosse|Lacrosse|lacrosse|crosse|라크로스
Spor ve hobiler|🏓|masa tenisi|ping pong|Tischtennis|tenis de mesa|ping-pong|탁구
Spor ve hobiler|🏸|badminton|badminton|Badminton|bádminton|badminton|배드민턴
Spor ve hobiler|🥊|boks eldiveni|boxing glove|Boxhandschuh|guante de boxeo|gant de boxe|권투 글러브
Spor ve hobiler|🥋|dövüş sporu forması|martial arts uniform|Kampfsportanzug|uniforme de artes marciales|tenue d’arts martiaux|도복
Spor ve hobiler|🥅|kale ağı|goal net|Tor|portería|cage|골대
Spor ve hobiler|⛳|delikteki bayrak|flag in hole|Golffahne|banderín en hoyo|drapeau de golf|골프
Spor ve hobiler|⛸|buz pateni|ice skate|Schlittschuh|patín de hielo|patin à glace|아이스 스케이트
Spor ve hobiler|🎣|olta|fishing pole|Angel mit Fisch|caña de pescar|pêche à la ligne|낚싯대
Spor ve hobiler|🤿|dalgıç maskesi|diving mask|Tauchmaske|máscara de buceo|masque de plongée|다이빙 마스크
Spor ve hobiler|🎽|koşu tişörtü|running shirt|Laufshirt|camiseta sin mangas|maillot de course|러닝 셔츠
Spor ve hobiler|🎿|kayak|skis|Ski|esquís|ski|스키
Spor ve hobiler|🛷|kızak|sled|Schlitten|trineo|luge|썰매
Spor ve hobiler|🥌|curling taşı|curling stone|Curlingstein|piedra de curling|pierre de curling|컬링 스톤
Spor ve hobiler|🎯|tam isabet|bullseye|Darts|diana|dans le mille|과녁 명중
Spor ve hobiler|🪀|yoyo|yo-yo|Jo-Jo|yoyó|yoyo|요요
Spor ve hobiler|🪁|uçurtma|kite|Drachen|cometa|cerf-volant|연
Spor ve hobiler|🔫|su tabancası|water pistol|Wasserpistole|pistola de agua|pistolet à eau|물총
Spor ve hobiler|🎱|bilardo|pool 8 ball|Billardkugel|bola negra de billar|boule de billard|당구
Spor ve hobiler|🔮|kristal küre|crystal ball|Kristallkugel|bola de cristal|boule de cristal|수정 구슬
Spor ve hobiler|🪄|sihirli asa|magic wand|Zauberstab|varita mágica|baguette magique|마술 지팡이
Spor ve hobiler|🎮|video oyunu|video game|Gamepad|mando de videoconsola|jeu vidéo|비디오 게임
Spor ve hobiler|🕹|oyun çubuğu|joystick|Joystick|joystick|manette de jeu|조이스틱
Spor ve hobiler|🎰|kumar makinesi|slot machine|Spielautomat|máquina tragaperras|machine à sous|슬롯 머신
Spor ve hobiler|🎲|oyun zarı|game die|Spielwürfel|dado|dés|주사위
Spor ve hobiler|🧩|yapboz parçası|puzzle piece|Puzzleteil|pieza de puzle|pièce de puzzle|퍼즐
Spor ve hobiler|🧸|oyuncak ayı|teddy bear|Teddybär|osito de peluche|ours en peluche|테디 베어
Spor ve hobiler|🪅|pinyata|piñata|Piñata|piñata|piñata|피냐타
Spor ve hobiler|🪩|aynalı küre|mirror ball|Discokugel|bola de espejos|boule à facettes|미러볼
Spor ve hobiler|🪆|matruşka|nesting dolls|Matroschka|muñeca rusa|poupées russes|네스팅 인형
Spor ve hobiler|♠|maça|spade suit|Pik|palo de picas|pique|스페이드
Spor ve hobiler|♥|kupa|heart suit|Herz|palo de corazones|cœur cartes|하트
Spor ve hobiler|♦|karo|diamond suit|Karo|palo de diamantes|carreau|다이아몬드
Spor ve hobiler|♣|sinek|club suit|Kreuz|palo de tréboles|trèfle cartes|클럽
Spor ve hobiler|♟|piyon|chess pawn|Bauer Schach|peón de ajedrez|pion d’échec|체스 폰
Spor ve hobiler|🃏|joker|joker|Jokerkarte|comodín|carte Joker|조커
Spor ve hobiler|🀄|kızıl ejder mahjong taşı|mahjong red dragon|Mahjong-Stein|dragón rojo de mahjong|dragon rouge mahjong|마작
Spor ve hobiler|🎴|çiçekli oyun kağıtları|flower playing cards|japanische Blumenkarte|cartas de flores|jeu des fleurs|화투
Spor ve hobiler|🎭|sahne sanatları|performing arts|Masken|máscaras de teatro|spectacle vivant|가면
Spor ve hobiler|🖼|resimli çerçeve|framed picture|gerahmtes Bild|cuadro enmarcado|cadre avec image|그림 액자
Spor ve hobiler|🎨|boya paleti|artist palette|Mischpalette|paleta de pintor|palette de peinture|팔레트
Spor ve hobiler|🧵|iplik|thread|Faden|hilo|bobine de fil|실타래
Spor ve hobiler|🪡|dikiş iğnesi|sewing needle|Nähnadel|aguja de coser|aiguille à coudre|바늘
Spor ve hobiler|🧶|iplik yumağı|yarn|Wollknäuel|ovillo|fil|실뭉치
Spor ve hobiler|🪢|denizci düğümü|knot|Knoten|nudo|nœud|매듭
Giyim|👓|gözlük|glasses|Brille|gafas|lunettes de vue|안경
Giyim|🕶|güneş gözlüğü|sunglasses|Sonnenbrille|gafas de sol|lunettes de soleil|선글라스
Giyim|🥽|koruyucu gözlük|goggles|Schutzbrille|gafas de protección|lunettes|고글
Giyim|🥼|laboratuvar önlüğü|lab coat|Laborkittel|bata de laboratorio|blouse blanche|실험실 가운
Giyim|🦺|güvenlik yeleği|safety vest|Sicherheitsweste|chaleco de seguridad|gilet de sécurité|구명조끼
Giyim|👔|kravat|necktie|Hemd mit Krawatte|corbata|cravate|넥타이
Giyim|👕|tişört|t-shirt|T-Shirt|camiseta|T-shirt|티셔츠
Giyim|👖|kot|jeans|Jeans|vaqueros|jean|바지
Giyim|🧣|atkı|scarf|Schal|bufanda|foulard|스카프
Giyim|🧤|eldiven|gloves|Handschuhe|guantes|gants|장갑
Giyim|🧥|kaban|coat|Mantel|abrigo|manteau|코트
Giyim|🧦|çorap|socks|Socken|calcetines|chaussettes|양말
Giyim|👗|elbise|dress|Kleid|vestido|robe|원피스
Giyim|👘|kimono|kimono|Kimono|kimono|kimono|기모노
Giyim|🥻|sari|sari|Sari|sari|sari|사리
Giyim|🩱|tek parça mayo|one-piece swimsuit|einteiliger Badeanzug|traje de baño de una pieza|maillot de bain une pièce|원피스 수영복
Giyim|🩲|slip mayo|briefs|Slip|ropa interior|slip|삼각 수영복
Giyim|🩳|şort|shorts|Shorts|pantalones cortos|short|반바지
Giyim|👙|bikini|bikini|Bikini|bikini|bikini|비키니
Giyim|👚|kadın giysisi|woman’s clothes|Bluse|ropa de mujer|vêtements de femme|여성복
Giyim|🪭|yelpaze|folding hand fan|Faltfächer|abanico abierto|éventail|접이식 손 부채
Giyim|👛|cüzdan|purse|Geldbörse|monedero|porte-monnaie|지갑
Giyim|👜|el çantası|handbag|Handtasche|bolso|sac à main|핸드백
Giyim|👝|para kesesi|clutch bag|Clutch|bolso de mano|pochette|파우치
Giyim|🛍|alışveriş çantası|shopping bags|Einkaufstüten|bolsas de compras|sacs de shopping|쇼핑백
Giyim|🎒|okul çantası|backpack|Schulranzen|mochila escolar|cartable|학교 가방
Giyim|🩴|parmak arası terlik|thong sandal|Zehensandale|chancla|tong|가락신
Giyim|👞|erkek ayakkabısı|man’s shoe|Herrenschuh|zapato de hombre|chaussure d’homme|남성용 구두
Giyim|👟|koşu ayakkabısı|running shoe|Sportschuh|zapatilla deportiva|chaussure de sport|운동화
Giyim|🥾|yürüyüş botu|hiking boot|Wanderstiefel|bota de senderismo|chaussure de randonnée|등산화
Giyim|🥿|düz ayakkabı|flat shoe|flacher Schuh|bailarina|chaussure plate|플랫 슈즈
Giyim|👠|yüksek topuklu ayakkabı|high-heeled shoe|Stöckelschuh|zapato de tacón|chaussure à talon haut|하이힐
Giyim|👡|kadın sandaleti|woman’s sandal|Damensandale|sandalia de mujer|sandale de femme|샌들
Giyim|🩰|bale ayakkabıları|ballet shoes|Ballettschuhe|zapatillas de ballet|chaussons de danse|발레 슈즈
Giyim|👢|kadın botu|woman’s boot|Damenstiefel|bota de mujer|botte de femme|부츠
Giyim|🪮|perma tarağı|hair pick|Haarkamm|peineta|peigne afro|머리 빗
Giyim|👑|taç|crown|Krone|corona|couronne|왕관
Giyim|👒|kadın şapkası|woman’s hat|Damenhut|sombrero de mujer|chapeau de femme|여성용 모자
Giyim|🎩|silindir şapka|top hat|Zylinder|sombrero de copa|haut de forme|마술사 모자
Giyim|🎓|mezuniyet kepi|graduation cap|Doktorhut|birrete|toque universitaire|졸업 모자
Giyim|🧢|siperli şapka|billed cap|Baseballmütze|gorra con visera|casquette américaine|야구모자
Giyim|🪖|asker kaskı|military helmet|Militärhelm|casco militar|casque militaire|군용 헬멧
Giyim|⛑|yardım ekibi kaskı|rescue worker’s helmet|Rettungshelm|casco con una cruz blanca|casque de secouriste|흰 십자가가 있는 헬멧
Giyim|📿|tespih|prayer beads|Gebetskette|rosario|chapelet|묵주
Giyim|💄|ruj|lipstick|Lippenstift|pintalabios|rouge à lèvres|립스틱
Giyim|💍|yüzük|ring|Ring|anillo|bague|반지
Giyim|💎|mücevher|gem stone|Edelstein|piedra preciosa|pierre précieuse|원석
Ses ve müzik|📢|hoparlör|loudspeaker|Lautsprecher|altavoz de mano|haut-parleur|확성기
Ses ve müzik|📣|megafon|megaphone|Megafon|megáfono|porte-voix|메가폰
Ses ve müzik|📯|posta klaksonu|postal horn|Posthorn|corneta de posta|cor postal|호른
Ses ve müzik|🔔|zil|bell|Glocke|campana|cloche|종
Ses ve müzik|🎼|sol anahtarı|musical score|Notenschlüssel|pentagrama|partition|높은음자리표
Ses ve müzik|🎵|müzik notası|musical note|Musiknote|nota musical|note de musique|음표
Ses ve müzik|🎶|müzik notaları|musical notes|Musiknoten|notas musicales|notes de musique|노래 음표
Ses ve müzik|🎙|stüdyo mikrofonu|studio microphone|Studiomikrofon|micrófono de estudio|micro de studio|스튜디오 마이크
Ses ve müzik|🎚|ayarlama çubuğu|level slider|Schieberegler|control de volumen|curseur de niveau|레벨 슬라이더
Ses ve müzik|🎛|kontrol düğmeleri|control knobs|Drehregler|ruedas de control|boutons de réglage|컨트롤 레버
Ses ve müzik|🎤|mikrofon|microphone|Mikrofon|micrófono|micro|마이크
Ses ve müzik|🎧|kulaklık|headphone|Kopfhörer|auricular|casque|헤드폰
Ses ve müzik|📻|radyo|radio|Radio|radio|radio|라디오
Ses ve müzik|🎷|saksafon|saxophone|Saxofon|saxofón|saxophone|색소폰
Ses ve müzik|🪗|akordiyon|accordion|Akkordeon|acordeón|accordéon|아코디언
Ses ve müzik|🎸|gitar|guitar|Gitarre|guitarra|guitare|기타
Ses ve müzik|🎹|müzik klavyesi|musical keyboard|Klaviatur|teclado musical|piano|피아노
Ses ve müzik|🎺|trompet|trumpet|Trompete|trompeta|trompette|트럼펫
Ses ve müzik|🎻|keman|violin|Geige|violín|violon|바이올린
Ses ve müzik|🪕|banjo|banjo|Banjo|banjo|banjo|밴조
Ses ve müzik|🥁|davul|drum|Trommel|tambor|batterie|드럼
Ses ve müzik|🪘|uzun davul|long drum|afrikanische Trommel|tamboril|djembé|긴 북
Ses ve müzik|🪇|marakas|maracas|Maracas|maracas|maracas|마라카스
Ses ve müzik|🪈|flüt|flute|Flöte|flauta|flûte|플루트
Ses ve müzik|🪉|arp|harp|Harfe|arpa|harpe|하프
Teknoloji|📱|cep telefonu|mobile phone|Mobiltelefon|teléfono móvil|téléphone portable|휴대전화
Teknoloji|📲|ok işaretli cep telefonu|mobile phone with arrow|Mobiltelefon mit Pfeil|móvil con una flecha|appel entrant|왼쪽에 화살표가 있는 휴대전화
Teknoloji|☎|telefon|telephone|Telefon|teléfono|téléphone|전화기
Teknoloji|📞|ahize|telephone receiver|Telefonhörer|auricular de teléfono|combiné téléphonique|수화기
Teknoloji|📟|çağrı cihazı|pager|Pager|busca|bipeur|삐삐
Teknoloji|📠|faks makinesi|fax machine|Faxgerät|máquina de fax|fax|팩스
Teknoloji|🔋|pil|battery|Batterie|pila|pile|배터리
Teknoloji|🪫|düşük pil|low battery|schwache Batterie|batería baja|pile faible|배터리 부족
Teknoloji|🔌|elektrik fişi|electric plug|Netzstecker|enchufe eléctrico|câble avec fiche électrique|전기 플러그
Teknoloji|💻|dizüstü bilgisayar|laptop|Laptop|ordenador portátil|ordinateur portable|노트북
Teknoloji|🖥|masaüstü bilgisayar|desktop computer|Desktopcomputer|ordenador de sobremesa|ordinateur de bureau|데스크톱 컴퓨터
Teknoloji|🖨|yazıcı|printer|Drucker|impresora|imprimante|프린터
Teknoloji|⌨|klavye|keyboard|Tastatur|teclado|clavier|키보드
Teknoloji|🖱|bilgisayar faresi|computer mouse|Computermaus|ratón de ordenador|souris d’ordinateur|컴퓨터 마우스
Teknoloji|🖲|iz topu|trackball|Trackball|bola de desplazamiento|boule de commande|트랙볼
Teknoloji|💽|mini disk|computer disk|Minidisc|minidisc|disque d’ordinateur|엠디
Teknoloji|💾|disket|floppy disk|Diskette|disquete|disquette|플로피 디스크
Teknoloji|💿|optik disk|optical disk|CD|disco óptico|CD|씨디
Teknoloji|📀|dvd|dvd|DVD|disco DVD|DVD|디비디
Teknoloji|🧮|abaküs|abacus|Abakus|ábaco|abaque|주판
Teknoloji|🎥|film kamerası|movie camera|Filmkamera|cámara de cine|caméra|영화 카메라
Teknoloji|🎞|film kareleri|film frames|Filmstreifen|fotograma de película|pellicule|영화 프레임
Teknoloji|📽|film projektörü|film projector|Filmprojektor|proyector de cine|projecteur cinématographique|영화 프로젝터
Teknoloji|🎬|film tahtası|clapper board|Filmklappe|claqueta|clap|슬레이트
Teknoloji|📺|televizyon|television|Fernseher|televisión|téléviseur|텔레비전
Teknoloji|📷|fotoğraf makinesi|camera|Fotoapparat|cámara de fotos|appareil photo|카메라
Teknoloji|📸|flaşlı fotoğraf makinesi|camera with flash|Fotoapparat mit Blitz|cámara con flash|appareil photo avec flash|플래시를 터트리고 있는 카메라
Teknoloji|📹|video kamera|video camera|Videokamera|videocámara|caméscope|캠코더
Teknoloji|📼|videokaset|videocassette|Videokassette|cinta de vídeo|cassette vidéo|비디오테이프
Teknoloji|🕯|mum|candle|Kerze|vela|bougie|양초
Teknoloji|💡|ampul|light bulb|Glühbirne|bombilla|ampoule|전구
Teknoloji|🔦|el feneri|flashlight|Taschenlampe|linterna|torche|손전등
Teknoloji|🏮|kırmızı kağıt fener|red paper lantern|rote Papierlaterne|lámpara japonesa|lampion rouge|일본식 등
Teknoloji|🪔|diya lamba|diya lamp|Öllampe|lámpara de aceite|diya|기름 램프
Kitap ve para|📕|kapalı kitap|closed book|geschlossenes Buch|libro cerrado|livre fermé|펼치지 않은 책
Kitap ve para|📖|açık kitap|open book|offenes Buch|libro abierto|livre ouvert|펼쳐진 책
Kitap ve para|📗|yeşil kitap|green book|grünes Buch|libro verde|livre vert|초록색 책
Kitap ve para|📘|mavi kitap|blue book|blaues Buch|libro azul|livre bleu|파란색 책
Kitap ve para|📙|turuncu kitap|orange book|orangefarbenes Buch|libro naranja|livre orange|주황색 책
Kitap ve para|📚|kitaplar|books|Bücherstapel|libros|livres|책 여러 권
Kitap ve para|📓|not defteri|notebook|Notizbuch|cuaderno|carnet|공책
Kitap ve para|📒|resmi defter|ledger|Spiralblock|libro de contabilidad|carnet de compte|노트
Kitap ve para|📃|kıvrık sayfa|page with curl|teilweise eingerolltes Blatt|página doblada|page enroulée|안으로 말린 문서
Kitap ve para|📜|parşömen|scroll|Schriftrolle|pergamino|parchemin|문서
Kitap ve para|📄|yüzü yukarıda sayfa|page facing up|Vorderseite eines Blattes|página hacia arriba|page|오른쪽 모서리가 접힌 문서
Kitap ve para|📰|gazete|newspaper|Zeitung|periódico|journal|신문
Kitap ve para|🗞|rulo gazete|rolled-up newspaper|zusammengerollte Zeitung|periódico enrollado|journal roulé|돌돌 말린 신문
Kitap ve para|📑|sayfa ayraçları|bookmark tabs|Pagemarker|marcadores|signets|북마크 탭
Kitap ve para|🔖|yer işareti|bookmark|Lesezeichen|marcapáginas|marque-page|북마크
Kitap ve para|🏷|etiket|label|Etikett|etiqueta|étiquette|라벨
Kitap ve para|💰|para torbası|money bag|Geldsack|bolsa de dinero|sac plein d’argent|돈주머니
Kitap ve para|🪙|bozuk para|coin|Münze|moneda|pièce|동전
Kitap ve para|💴|yen banknot|yen banknote|Yen-Banknote|billete de yen|billet en yens|엔
Kitap ve para|💵|dolar banknot|dollar banknote|Dollar-Banknote|billete de dólar|billet en dollars|달러
Kitap ve para|💶|euro banknot|euro banknote|Euro-Banknote|billete de euro|billet en euros|유로
Kitap ve para|💷|sterlin banknot|pound banknote|Pfund-Banknote|billete de libra|billet en livres|파운드
Kitap ve para|💸|kanatlı para|money with wings|Geldschein mit Flügeln|billete con alas|billet avec des ailes|날개 달린 돈
Kitap ve para|💳|kredi kartı|credit card|Kreditkarte|tarjeta de crédito|carte bancaire|신용카드
Kitap ve para|🧾|makbuz|receipt|Beleg|recibo|reçu|영수증
Ofis|✉|zarf|envelope|Briefumschlag|sobre|enveloppe|봉투
Ofis|📧|e-posta|e-mail|E-Mail|correo electrónico|e-mail|이메일
Ofis|📨|gelen zarf|incoming envelope|eingehender Briefumschlag|sobre entrante|message reçu|받은 편지
Ofis|📩|oklu zarf|envelope with arrow|Umschlag mit Pfeil|sobre con flecha|enveloppe avec flèche|보낸 편지
Ofis|📤|giden kutusu|outbox tray|Postausgang|bandeja de salida|boîte d’envoi|보낸 편지함
Ofis|📥|gelen kutusu|inbox tray|Posteingang|bandeja de entrada|boîte de réception|받은 편지함
Ofis|📦|paket|package|Paket|paquete|colis|소포
Ofis|📮|posta kutusu|postbox|Briefkasten|buzón|boîte aux lettres|우편함
Ofis|🗳|oy sandığı|ballot box with ballot|Urne mit Wahlzettel|urna con papeleta|urne électorale|투표 용지가 있는 투표 상자
Ofis|✏|kurşun kalem|pencil|Bleistift|lápiz|crayon|연필
Ofis|✒|siyah uç|black nib|schwarzer Federhalter|pluma negra|stylo plume noir|검은색 펜촉
Ofis|🖋|dolma kalem|fountain pen|Füllhalter|estilográfica|stylo plume|만년필
Ofis|🖊|kalem|pen|Kugelschreiber|bolígrafo|stylo|펜
Ofis|🖌|boya fırçası|paintbrush|Pinsel|pincel|pinceau|붓
Ofis|🖍|pastel boya|crayon|Wachsmalstift|lápiz de cera|crayon pastel|크레용
Ofis|📝|not|memo|Papier und Bleistift|cuaderno de notas|mémo|메모
Ofis|💼|evrak çantası|briefcase|Aktentasche|maletín|porte-documents|서류 가방
Ofis|📁|dosya klasörü|file folder|Ordner|carpeta de archivos|dossier|폴더
Ofis|📂|açık dosya klasörü|open file folder|geöffneter Ordner|carpeta de archivos abierta|dossier ouvert|폴더 열기
Ofis|🗂|dosya ayırıcı|card index dividers|Karteireiter|separador de fichas|intercalaires|카드 색인 파일
Ofis|📅|takvim|calendar|Kalender|calendario|calendrier|달력
Ofis|📆|koparmalı takvim|tear-off calendar|Abreißkalender|calendario recortable|éphéméride|뜯어진 달력
Ofis|🗒|spiral not defteri|spiral notepad|Notizblock|bloc de notas de espiral|bloc-notes à spirale|스프링 노트
Ofis|🗓|spiral takvim|spiral calendar|Spiralkalender|calendario de espiral|calendrier à spirale|스프링 달력
Ofis|📇|kart dizini|card index|Rotationskartei|organizador de fichas|carnet d’adresses|카드 인덱스
Ofis|📊|çubuk grafiği|bar chart|Balkendiagramm|gráfico de barras|graphiques à barres|막대 그래프
Ofis|📋|pano|clipboard|Klemmbrett|portapapeles|porte-bloc|클립보드
Ofis|📌|raptiye|pushpin|Reißzwecke|chincheta|punaise|압정
Ofis|📍|yuvarlak raptiye|round pushpin|Stecknadel|chincheta redonda|épingle|둥근 머리 핀
Ofis|📎|ataş|paperclip|Büroklammer|clip|trombone|클립
Ofis|🖇|iç içe geçmiş ataşlar|linked paperclips|verhakte Büroklammern|clips unidos|trombones|이어져 있는 클립
Ofis|📏|düz cetvel|straight ruler|Lineal|regla|règle|자
Ofis|📐|gönye|triangular ruler|dreieckiges Lineal|escuadra|équerre|삼각자
Ofis|✂|makas|scissors|Schere|tijeras|ciseaux|가위
Ofis|🗃|dosya kutusu|card file box|Karteikasten|archivador de tarjetas|boîte à dossiers|카드 파일 상자
Ofis|🗄|dosya dolabı|file cabinet|Aktenschrank|archivador|meuble à dossiers|파일 보관 서랍장
Ofis|🗑|çöp sepeti|wastebasket|Papierkorb|papelera|corbeille à papiers|쓰레기통
Aletler|🔒|kilit|locked|geschlossenes Schloss|candado cerrado|cadenas fermé|자물쇠
Aletler|🔓|açık kilit|unlocked|offenes Schloss|candado abierto|cadenas ouvert|열린 자물쇠
Aletler|🔐|anahtarlı kapalı kilit|locked with key|Schloss mit Schlüssel|candado cerrado y llave|cadenas fermé avec clé|자물쇠와 열쇠
Aletler|🔑|anahtar|key|Schlüssel|llave|clé|열쇠
Aletler|🗝|eski anahtar|old key|alter Schlüssel|llave antigua|clé ancienne|오래된 열쇠
Aletler|🔨|çekiç|hammer|Hammer|martillo|marteau|망치
Aletler|🪓|balta|axe|Axt|hacha|hache|도끼
Aletler|⛏|kazma|pick|Pickel|pico|pioche|곡괭이
Aletler|⚒|çekiç ve kazma|hammer and pick|Hammer und Pickel|martillo y pico|marteau et pioche|망치와 곡괭이
Aletler|🛠|çekiç ve somun anahtarı|hammer and wrench|Hammer und Schraubenschlüssel|martillo y llave inglesa|marteau et clé à molette|망치와 렌치
Aletler|🗡|hançer|dagger|Dolch|puñal|dague|단검
Aletler|⚔|çapraz kılıçlar|crossed swords|gekreuzte Schwerter|espadas cruzadas|épées croisées|쌍검
Aletler|💣|bomba|bomb|Bombe|bomba|bombe|폭탄
Aletler|🪃|bumerang|boomerang|Bumerang|bumerán|boomerang|부메랑
Aletler|🏹|ok ve yay|bow and arrow|Pfeil und Bogen|arco y flecha|arc et flèche|활과 화살
Aletler|🛡|kalkan|shield|Schutzschild|escudo|bouclier|방패
Aletler|🪚|testere|carpentry saw|Handsäge|sierra de carpintería|scie|목공 톱
Aletler|🔧|somun anahtarı|wrench|Schraubenschlüssel|llave inglesa|clé à molette|렌치
Aletler|🪛|tornavida|screwdriver|Schraubenzieher|destornillador|tournevis|드라이버
Aletler|🔩|somun ve vida|nut and bolt|Mutter und Schraube|tornillo y tuerca|vis et écrou|볼트와 너트
Aletler|⚙|dişli|gear|Zahnrad|engranaje|roue dentée|톱니바퀴
Aletler|🗜|mengene|clamp|Schraubzwinge|tornillo de banco|serre-joint|압축기
Aletler|⚖|terazi|balance scale|Waage|balanza|balance à poids|접시저울
Aletler|🦯|görme engelli bastonu|white cane|Blindenstock|bastón|canne blanche|시각장애인 지팡이
Aletler|🔗|bağlantı işareti|link|Linksymbol|eslabón|chaînons|링크
Aletler|⛓|zincir|chains|Ketten|cadenas|chaînes|쇠사슬
Aletler|🪝|çengel|hook|Haken|gancho|crochet|갈고리
Aletler|🧰|alet çantası|toolbox|Werkzeugkasten|caja de herramientas|boîte à outils|공구통
Aletler|🧲|mıknatıs|magnet|Magnet|imán|aimant|자석
Aletler|🪜|merdiven|ladder|Leiter|escalera|échelle|사다리
Bilim ve sağlık|🪏|kürek|shovel|Schaufel|pala|pelle|삽
Bilim ve sağlık|⚗|imbik|alembic|Destillierapparat|alambique|alambic|증류기
Bilim ve sağlık|🧪|deney tüpü|test tube|Reagenzglas|tubo de ensayo|tube à essai|시험관
Bilim ve sağlık|🧫|petri kabı|petri dish|Petrischale|placa de petri|boîte de pétri|페트리 접시
Bilim ve sağlık|🧬|dna|dna|DNA|adn|adn|DNA
Bilim ve sağlık|🔬|mikroskop|microscope|Mikroskop|microscopio|microscope|현미경
Bilim ve sağlık|🔭|teleskop|telescope|Teleskop|telescopio|télescope|망원경
Bilim ve sağlık|📡|uydu anteni|satellite antenna|Satellitenschüssel|antena de satélite|antenne satellite|위성 안테나
Bilim ve sağlık|💉|şırınga|syringe|Spritze|jeringuilla|seringue|주사기
Bilim ve sağlık|🩸|kan damlası|drop of blood|Blutstropfen|gota de sangre|goutte de sang|핏방울
Bilim ve sağlık|💊|hap|pill|Kapsel|píldora|pilule|알약
Bilim ve sağlık|🩹|yara bandı|adhesive bandage|Heftpflaster|tirita|sparadrap|반창고
Bilim ve sağlık|🩼|koltuk değneği|crutch|Krücke|muleta|béquille|목발
Bilim ve sağlık|🩺|stetoskop|stethoscope|Stethoskop|estetoscopio|stéthoscope|청진기
Günlük eşyalar|🩻|x ışını|x-ray|Röntgenbild|radiografía|radiographie|엑스레이
Günlük eşyalar|🚪|kapı|door|Tür|puerta|porte|문
Günlük eşyalar|🛗|asansör|elevator|Fahrstuhl|ascensor|ascenseur|엘리베이터
Günlük eşyalar|🪞|ayna|mirror|Spiegel|espejo|miroir|거울
Günlük eşyalar|🪟|pencere|window|Fenster|ventana|fenêtre|창문
Günlük eşyalar|🛏|yatak|bed|Bett|cama|lit|침대
Günlük eşyalar|🛋|kanepe ve lamba|couch and lamp|Sofa und Lampe|sofá y lámpara|canapé et lampe|소파와 전등
Günlük eşyalar|🪑|sandalye|chair|Stuhl|silla|chaise|의자
Günlük eşyalar|🚽|klozet|toilet|Toilette|inodoro|toilettes|변기
Günlük eşyalar|🪠|lavabo pompası|plunger|Saugglocke|desatascador|ventouse|뚫어뻥
Günlük eşyalar|🚿|duş|shower|Dusche|ducha|douche|샤워
Günlük eşyalar|🛁|banyo küveti|bathtub|Badewanne|bañera|baignoire|욕조
Günlük eşyalar|🪤|fare kapanı|mouse trap|Mausefalle|trampa de ratones|tapette à souris|쥐덫
Günlük eşyalar|🪒|ustura|razor|Rasierer|cuchilla de afeitar|rasoir|면도칼
Günlük eşyalar|🧴|losyon şişesi|lotion bottle|Creme|bote de crema|bouteille de lotion|로션
Günlük eşyalar|🧷|çengelli iğne|safety pin|Sicherheitsnadel|imperdible|épingle de sûreté|옷핀
Günlük eşyalar|🧹|süpürge|broom|Besen|escoba|balai|빗자루
Günlük eşyalar|🧺|sepet|basket|Korb|cesta|panier|바구니
Günlük eşyalar|🧻|kağıt rulosu|roll of paper|Küchenrolle|rollo de papel|rouleau de papier|두루마리
Günlük eşyalar|🪣|kova|bucket|Eimer|cubo|seau|양동이
Günlük eşyalar|🧼|sabun|soap|Seife|jabón|savon|비누
Günlük eşyalar|🫧|baloncuk|bubbles|Blasen|burbujas|bulles|거품
Günlük eşyalar|🪥|diş fırçası|toothbrush|Zahnbürste|cepillo de dientes|brosse à dents|칫솔
Günlük eşyalar|🧽|sünger|sponge|Schwamm|esponja|éponge|스펀지
Günlük eşyalar|🧯|yangın söndürücü|fire extinguisher|Feuerlöscher|extintor|extincteur|소화기
Günlük eşyalar|🛒|alışveriş arabası|shopping cart|Einkaufswagen|carrito de la compra|chariot|쇼핑카트
Günlük eşyalar|🚬|sigara|cigarette|Zigarette|cigarrillo|cigarette|흡연 구역 신호
Günlük eşyalar|⚰|tabut|coffin|Sarg|ataúd|cercueil|관
Günlük eşyalar|🪦|mezar taşı|headstone|Grabstein|lápida|pierre tombale|묘비
Günlük eşyalar|⚱|kül kavanozu|funeral urn|Urne|urna funeraria|urne funéraire|납골 단지
Günlük eşyalar|🧿|nazarlık|nazar amulet|Nazar-Amulett|ojo turco|mauvais œil|악마의 눈
Günlük eşyalar|🪬|Fatıma’nın Eli|hamsa|Hamsa|hamsa|main de Fatma|함사
Günlük eşyalar|🗿|moyai heykeli|moai|Statue|estatua moái|moai|모아이
Günlük eşyalar|🪧|tabela|placard|Protestschild|letrero|pancarte|플래카드
Günlük eşyalar|🪪|kimlik kartı|identification card|Ausweis|carné de identidad|carte d’identité|신분증
İşaretler|🏧|ATM işareti|ATM sign|Symbol „Geldautomat“|señal de cajero automático|distributeur de billets|ATM
İşaretler|🚮|çöp kutusu işareti|litter in bin sign|Symbol „Papierkorb“|señal de usar papelera|icône Poubelle|쓰레기는 쓰레기통에
İşaretler|🚰|içilebilir su|potable water|Trinkwasser|agua potable|eau potable|음수대
İşaretler|♿|tekerlekli sandalye sembolü|wheelchair symbol|Symbol „Rollstuhl“|símbolo de silla de ruedas|symbole Accès handicapés|휠체어
İşaretler|🚹|erkekler tuvaleti|men’s room|Herren|aseo para hombres|symbole Toilettes hommes|남자 화장실
İşaretler|🚺|kadınlar tuvaleti|women’s room|Damen|señal de aseo para mujeres|symbole Toilettes femmes|여자 화장실
İşaretler|🚻|tuvalet|restroom|Toiletten|señal de aseos|panneau Toilettes|화장실
İşaretler|🚼|bebek işareti|baby symbol|Symbol „Baby“|señal de bebé|symbole Bébé|수유실
İşaretler|🚾|wc|water closet|WC|aseos|WC|더블유씨
İşaretler|🛂|pasaport kontrolü|passport control|Passkontrolle|control de pasaportes|contrôle des passeports|출입국 심사
İşaretler|🛃|gümrük|customs|Zollkontrolle|aduana|douane|세관
İşaretler|🛄|bagaj teslim|baggage claim|Gepäckausgabe|recogida de equipajes|retrait des bagages|짐 찾는 곳
İşaretler|🛅|eşya emanet|left luggage|Gepäckaufbewahrung|consigna|consigne|화물 서비스
İşaretler|⚠|uyarı işareti|warning|Warnung|advertencia|symbole d’avertissement|주의
İşaretler|🚸|karşıya geçen çocuklar|children crossing|Kinder überqueren die Straße|niños cruzando|traversée d’enfants|어린이 보호 구역
İşaretler|⛔|girilmez|no entry|Zutritt verboten|dirección prohibida|sens interdit|진입 금지
İşaretler|🚫|girmek yasak|prohibited|Verboten|prohibido|symbole d’interdiction|금지
İşaretler|🚳|bisiklet yasak|no bicycles|Fahrräder verboten|bicicletas prohibidas|vélos interdits|자전거 금지
İşaretler|🚭|sigara içilmez|no smoking|Rauchverbot|prohibido fumar|interdiction de fumer|금연 신호
İşaretler|🚯|çöp atılmaz|no littering|Abfall verboten|prohibido tirar basura|dépôt d’ordures interdit|쓰레기 투기 금지
İşaretler|🚱|içilmeyen su|non-potable water|Kein Trinkwasser|agua no potable|eau non potable|마실 수 없는 물
İşaretler|🚷|yayalara yasak|no pedestrians|Fußgänger verboten|prohibido el paso de peatones|interdit aux piétons|보행자 금지
İşaretler|☢|radyoaktif|radioactive|Radioaktiv|radiactivo|radioactif|방사능
İşaretler|☣|biyolojik tehlike|biohazard|Biogefährdung|riesgo biológico|danger biologique|생물학적 위험
İşaretler|⬆|yukarı ok|up arrow|Pfeil nach oben|flecha hacia arriba|flèche haut|위쪽 화살표
Ülkeler|🇩🇪|Almanya|Germany|Deutschland|Alemania|Allemagne|독일
Ülkeler|🇪🇸|İspanya|Spain|Spanien|España|Espagne|스페인
Ülkeler|🇫🇷|Fransa|France|Frankreich|Francia|France|프랑스
Ülkeler|🇰🇷|Güney Kore|South Korea|Südkorea|Corea del Sur|Corée du Sud|대한민국
Ülkeler|🇹🇷|Türkiye|Türkiye|Türkei|Turquía|Turquie|튀르키예
Ülkeler|🇮🇹|İtalya|Italy|Italien|Italia|Italie|이탈리아
Ülkeler|🇵🇹|Portekiz|Portugal|Portugal|Portugal|Portugal|포르투갈
Ülkeler|🇬🇧|Birleşik Krallık|United Kingdom|Vereinigtes Königreich|Reino Unido|Royaume-Uni|영국
Ülkeler|🇺🇸|Amerika Birleşik Devletleri|United States|Vereinigte Staaten|Estados Unidos|États-Unis|미국
Ülkeler|🇨🇦|Kanada|Canada|Kanada|Canadá|Canada|캐나다
Ülkeler|🇯🇵|Japonya|Japan|Japan|Japón|Japon|일본
Ülkeler|🇨🇳|Çin|China|China|China|Chine|중국
Ülkeler|🇬🇷|Yunanistan|Greece|Griechenland|Grecia|Grèce|그리스
Ülkeler|🇦🇿|Azerbaycan|Azerbaijan|Aserbaidschan|Azerbaiyán|Azerbaïdjan|아제르바이잔
Ülkeler|🇬🇪|Gürcistan|Georgia|Georgien|Georgia|Géorgie|조지아
Ülkeler|🇧🇬|Bulgaristan|Bulgaria|Bulgarien|Bulgaria|Bulgarie|불가리아
Ülkeler|🇷🇺|Rusya|Russia|Russland|Rusia|Russie|러시아
Ülkeler|🇺🇦|Ukrayna|Ukraine|Ukraine|Ucrania|Ukraine|우크라이나
Ülkeler|🇳🇱|Hollanda|Netherlands|Niederlande|Países Bajos|Pays-Bas|네덜란드
Ülkeler|🇧🇪|Belçika|Belgium|Belgien|Bélgica|Belgique|벨기에
Ülkeler|🇦🇹|Avusturya|Austria|Österreich|Austria|Autriche|오스트리아
Ülkeler|🇨🇭|İsviçre|Switzerland|Schweiz|Suiza|Suisse|스위스
Ülkeler|🇵🇱|Polonya|Poland|Polen|Polonia|Pologne|폴란드
Ülkeler|🇩🇰|Danimarka|Denmark|Dänemark|Dinamarca|Danemark|덴마크
Ülkeler|🇳🇴|Norveç|Norway|Norwegen|Noruega|Norvège|노르웨이
Ülkeler|🇸🇪|İsveç|Sweden|Schweden|Suecia|Suède|스웨덴
Ülkeler|🇫🇮|Finlandiya|Finland|Finnland|Finlandia|Finlande|핀란드
Ülkeler|🇮🇪|İrlanda|Ireland|Irland|Irlanda|Irlande|아일랜드
Ülkeler|🇮🇸|İzlanda|Iceland|Island|Islandia|Islande|아이슬란드
Ülkeler|🇷🇴|Romanya|Romania|Rumänien|Rumanía|Roumanie|루마니아
Ülkeler|🇭🇺|Macaristan|Hungary|Ungarn|Hungría|Hongrie|헝가리
Ülkeler|🇭🇷|Hırvatistan|Croatia|Kroatien|Croacia|Croatie|크로아티아
Ülkeler|🇷🇸|Sırbistan|Serbia|Serbien|Serbia|Serbie|세르비아
Ülkeler|🇧🇦|Bosna-Hersek|Bosnia & Herzegovina|Bosnien und Herzegowina|Bosnia y Herzegovina|Bosnie-Herzégovine|보스니아 헤르체고비나
Ülkeler|🇦🇱|Arnavutluk|Albania|Albanien|Albania|Albanie|알바니아
Ülkeler|🇲🇰|Kuzey Makedonya|North Macedonia|Nordmazedonien|Macedonia del Norte|Macédoine du Nord|북마케도니아
Ülkeler|🇲🇪|Karadağ|Montenegro|Montenegro|Montenegro|Monténégro|몬테네그로
Ülkeler|🇸🇮|Slovenya|Slovenia|Slowenien|Eslovenia|Slovénie|슬로베니아
Ülkeler|🇸🇰|Slovakya|Slovakia|Slowakei|Eslovaquia|Slovaquie|슬로바키아
Ülkeler|🇨🇿|Çekya|Czechia|Tschechien|Chequia|Tchéquie|체코
Ülkeler|🇪🇪|Estonya|Estonia|Estland|Estonia|Estonie|에스토니아
Ülkeler|🇱🇻|Letonya|Latvia|Lettland|Letonia|Lettonie|라트비아
Ülkeler|🇱🇹|Litvanya|Lithuania|Litauen|Lituania|Lituanie|리투아니아
Ülkeler|🇦🇺|Avustralya|Australia|Australien|Australia|Australie|오스트레일리아
Ülkeler|🇳🇿|Yeni Zelanda|New Zealand|Neuseeland|Nueva Zelanda|Nouvelle-Zélande|뉴질랜드
Ülkeler|🇧🇷|Brezilya|Brazil|Brasilien|Brasil|Brésil|브라질
Ülkeler|🇦🇷|Arjantin|Argentina|Argentinien|Argentina|Argentine|아르헨티나
Ülkeler|🇨🇱|Şili|Chile|Chile|Chile|Chili|칠레
Ülkeler|🇲🇽|Meksika|Mexico|Mexiko|México|Mexique|멕시코
Ülkeler|🇵🇪|Peru|Peru|Peru|Perú|Pérou|페루
Ülkeler|🇨🇴|Kolombiya|Colombia|Kolumbien|Colombia|Colombie|콜롬비아
Ülkeler|🇨🇺|Küba|Cuba|Kuba|Cuba|Cuba|쿠바
Ülkeler|🇮🇳|Hindistan|India|Indien|India|Inde|인도
Ülkeler|🇵🇰|Pakistan|Pakistan|Pakistan|Pakistán|Pakistan|파키스탄
Ülkeler|🇮🇩|Endonezya|Indonesia|Indonesien|Indonesia|Indonésie|인도네시아
Ülkeler|🇹🇭|Tayland|Thailand|Thailand|Tailandia|Thaïlande|태국
Ülkeler|🇻🇳|Vietnam|Vietnam|Vietnam|Vietnam|Viêt Nam|베트남
Ülkeler|🇲🇾|Malezya|Malaysia|Malaysia|Malasia|Malaisie|말레이시아
Ülkeler|🇸🇬|Singapur|Singapore|Singapur|Singapur|Singapour|싱가포르
Ülkeler|🇵🇭|Filipinler|Philippines|Philippinen|Filipinas|Philippines|필리핀
Ülkeler|🇪🇬|Mısır|Egypt|Ägypten|Egipto|Égypte|이집트
Ülkeler|🇿🇦|Güney Afrika|South Africa|Südafrika|Sudáfrica|Afrique du Sud|남아프리카
Ülkeler|🇲🇦|Fas|Morocco|Marokko|Marruecos|Maroc|모로코
Ülkeler|🇹🇳|Tunus|Tunisia|Tunesien|Túnez|Tunisie|튀니지
Ülkeler|🇳🇬|Nijerya|Nigeria|Nigeria|Nigeria|Nigeria|나이지리아
Ülkeler|🇰🇪|Kenya|Kenya|Kenia|Kenia|Kenya|케냐
Ülkeler|🇬🇭|Gana|Ghana|Ghana|Ghana|Ghana|가나
Ülkeler|🇪🇹|Etiyopya|Ethiopia|Äthiopien|Etiopía|Éthiopie|에티오피아
Ülkeler|🇰🇿|Kazakistan|Kazakhstan|Kasachstan|Kazajistán|Kazakhstan|카자흐스탄
Ülkeler|🇺🇿|Özbekistan|Uzbekistan|Usbekistan|Uzbekistán|Ouzbékistan|우즈베키스탄
Ülkeler|🇲🇳|Moğolistan|Mongolia|Mongolei|Mongolia|Mongolie|몽골
Ülkeler|🇮🇷|İran|Iran|Iran|Irán|Iran|이란
Ülkeler|🇮🇶|Irak|Iraq|Irak|Irak|Irak|이라크
Ülkeler|🇯🇴|Ürdün|Jordan|Jordanien|Jordania|Jordanie|요르단
Ülkeler|🇱🇧|Lübnan|Lebanon|Libanon|Líbano|Liban|레바논
Ülkeler|🇸🇦|Suudi Arabistan|Saudi Arabia|Saudi-Arabien|Arabia Saudí|Arabie saoudite|사우디아라비아
Ülkeler|🇦🇪|Birleşik Arap Emirlikleri|United Arab Emirates|Vereinigte Arabische Emirate|Emiratos Árabes Unidos|Émirats arabes unis|아랍에미리트
Ülkeler|🇶🇦|Katar|Qatar|Katar|Catar|Qatar|카타르
Ülkeler|🇰🇼|Kuveyt|Kuwait|Kuwait|Kuwait|Koweït|쿠웨이트
Ülkeler|🇳🇵|Nepal|Nepal|Nepal|Nepal|Népal|네팔
Ülkeler|🇧🇩|Bangladeş|Bangladesh|Bangladesch|Bangladés|Bangladesh|방글라데시
Ülkeler|🇱🇰|Sri Lanka|Sri Lanka|Sri Lanka|Sri Lanka|Sri Lanka|스리랑카
Ülkeler|🇦🇫|Afganistan|Afghanistan|Afghanistan|Afganistán|Afghanistan|아프가니스탄
Ülkeler|🇦🇲|Ermenistan|Armenia|Armenien|Armenia|Arménie|아르메니아
Ülkeler|🇲🇩|Moldova|Moldova|Republik Moldau|Moldavia|Moldavie|몰도바
Ülkeler|🇲🇹|Malta|Malta|Malta|Malta|Malte|몰타
Ülkeler|🇱🇺|Lüksemburg|Luxembourg|Luxemburg|Luxemburgo|Luxembourg|룩셈부르크
Ülkeler|🇨🇾|Kıbrıs|Cyprus|Zypern|Chipre|Chypre|키프로스
Ülkeler|🇩🇴|Dominik Cumhuriyeti|Dominican Republic|Dominikanische Republik|República Dominicana|République dominicaine|도미니카 공화국
Ülkeler|🇺🇾|Uruguay|Uruguay|Uruguay|Uruguay|Uruguay|우루과이
Ülkeler|🇪🇨|Ekvador|Ecuador|Ecuador|Ecuador|Équateur|에콰도르
Ülkeler|🇧🇴|Bolivya|Bolivia|Bolivien|Bolivia|Bolivie|볼리비아
Ülkeler|🇨🇷|Kosta Rika|Costa Rica|Costa Rica|Costa Rica|Costa Rica|코스타리카
Ülkeler|🇵🇦|Panama|Panama|Panama|Panamá|Panama|파나마
Ülkeler|🇯🇲|Jamaika|Jamaica|Jamaika|Jamaica|Jamaïque|자메이카
Ülkeler|🇵🇾|Paraguay|Paraguay|Paraguay|Paraguay|Paraguay|파라과이
Ülkeler|🇻🇪|Venezuela|Venezuela|Venezuela|Venezuela|Venezuela|베네수엘라
Ülkeler|🇹🇼|Tayvan|Taiwan|Taiwan|Taiwán|Taïwan|대만
Ülkeler|🇳🇿|Yeni Zelanda|New Zealand|Neuseeland|Nueva Zelanda|Nouvelle-Zélande|뉴질랜드
''';
const unicodeNotice = r'''UNICODE LICENSE V3

COPYRIGHT AND PERMISSION NOTICE

Copyright © 2004-2025 Unicode, Inc.

NOTICE TO USER: Carefully read the following legal agreement. BY
DOWNLOADING, INSTALLING, COPYING OR OTHERWISE USING DATA FILES, AND/OR
SOFTWARE, YOU UNEQUIVOCALLY ACCEPT, AND AGREE TO BE BOUND BY, ALL OF THE
TERMS AND CONDITIONS OF THIS AGREEMENT. IF YOU DO NOT AGREE, DO NOT
DOWNLOAD, INSTALL, COPY, DISTRIBUTE OR USE THE DATA FILES OR SOFTWARE.

Permission is hereby granted, free of charge, to any person obtaining a
copy of data files and any associated documentation (the "Data Files") or
software and any associated documentation (the "Software") to deal in the
Data Files or Software without restriction, including without limitation
the rights to use, copy, modify, merge, publish, distribute, and/or sell
copies of the Data Files or Software, and to permit persons to whom the
Data Files or Software are furnished to do so, provided that either (a)
this copyright and permission notice appear with all copies of the Data
Files or Software, or (b) this copyright and permission notice appear in
associated Documentation.

THE DATA FILES AND SOFTWARE ARE PROVIDED "AS IS", WITHOUT WARRANTY OF ANY
KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF
MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT OF
THIRD PARTY RIGHTS.

IN NO EVENT SHALL THE COPYRIGHT HOLDER OR HOLDERS INCLUDED IN THIS NOTICE
BE LIABLE FOR ANY CLAIM, OR ANY SPECIAL INDIRECT OR CONSEQUENTIAL DAMAGES,
OR ANY DAMAGES WHATSOEVER RESULTING FROM LOSS OF USE, DATA OR PROFITS,
WHETHER IN AN ACTION OF CONTRACT, NEGLIGENCE OR OTHER TORTIOUS ACTION,
ARISING OUT OF OR IN CONNECTION WITH THE USE OR PERFORMANCE OF THE DATA
FILES OR SOFTWARE.

Except as contained in this notice, the name of a copyright holder shall
not be used in advertising or otherwise to promote the sale, use or other
dealings in these Data Files or Software without prior written
authorization of the copyright holder.

SPDX-License-Identifier: Unicode-3.0
''';
