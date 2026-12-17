import '../models/flashcard.dart';

const levelNames = {
  'A1': 'Günlük hayat',
  'A2': 'Şehir ve seyahat',
  'B1': 'Okul ve iş',
  'B2': 'Fikirler ve kararlar',
  'C1': 'Akademik İngilizce',
  'C2': 'İnce anlamlar',
};

final decks = {
  for (final entry in _rows.entries)
    entry.key: entry.value
        .trim()
        .split('\n')
        .map((row) {
          final p = row.split('|');
          return Flashcard(
            id: 'pack_${entry.key}_${p.first}',
            word: p[0],
            meaning: p[1],
            example: p[2],
          );
        })
        .toList(growable: false),
};

const _rows = {
  'A1': '''
apple|elma|I eat an apple every day.
bread|ekmek|We need some bread.
water|su|Can I have some water?
breakfast|kahvaltı|I have breakfast at eight.
friend|arkadaş|My friend lives next door.
family|aile|My family is here.
window|pencere|Please open the window.
kitchen|mutfak|Dad is in the kitchen.
chair|sandalye|Take a chair and sit down.
garden|bahçe|The cat is in the garden.
morning|sabah|I read every morning.
happy|mutlu|I am happy to see you.
small|küçük|Our house is small.
cold|soğuk|The milk is cold.
read|okumak|I read a book at night.
write|yazmak|Please write your name here.
sleep|uyumak|I sleep for eight hours.
walk|yürümek|We walk to school.
buy|satın almak|I want to buy a bag.
listen|dinlemek|I listen to music at home.
''',
  'A2': '''
airport|havalimanı|We took a bus to the airport.
ticket|bilet|Keep your ticket until you arrive.
journey|yolculuk|The journey took two hours.
luggage|bagaj|Where can I leave my luggage?
bridge|köprü|Cross the bridge and turn left.
corner|köşe|The bank is on the corner.
station|istasyon|Meet me outside the station.
crowded|kalabalık|The train was crowded today.
quiet|sessiz|Our hotel is on a quiet street.
expensive|pahalı|This restaurant is too expensive.
cheap|ucuz|I found a cheap flight.
arrive|varmak|We arrive in London at six.
leave|ayrılmak|We leave the hotel tomorrow.
borrow|ödünç almak|Can I borrow your map?
carry|taşımak|I can carry your bag.
choose|seçmek|You can choose a seat.
return|geri dönmek|We return home on Sunday.
miss|kaçırmak|Hurry or we will miss the train.
nearby|yakınlarda|Is there a café nearby?
straight|dümdüz|Go straight past the park.
''',
  'B1': '''
achieve|başarmak|You can achieve your goal with practice.
improve|geliştirmek|I want to improve my speaking skills.
effort|çaba|This project takes time and effort.
experience|deneyim|The internship gave me useful experience.
skill|beceri|Writing clearly is a useful skill.
apply|başvurmak|I plan to apply for the job.
prepare|hazırlanmak|How do you prepare for exams?
explain|açıklamak|Could you explain this rule?
suggest|önermek|I suggest taking a short break.
solve|çözmek|We need to solve this problem today.
attend|katılmak|Can you attend the meeting?
deadline|son teslim tarihi|The deadline is next Friday.
support|desteklemek|My friends support my decision.
purpose|amaç|What is the purpose of this tool?
result|sonuç|The result surprised us.
decision|karar|We made a decision together.
manage|yönetmek|She can manage a small team.
depend|bağlı olmak|Our plans depend on the weather.
successful|başarılı|The first test was successful.
opportunity|fırsat|This is a great opportunity to learn.
''',
  'B2': '''
reliable|güvenilir|We need a reliable source of information.
approach|yaklaşım|We tried a different approach to testing.
evidence|kanıt|The evidence supports her argument.
benefit|fayda|The main benefit is lower cost.
drawback|dezavantaj|The only drawback is the long commute.
consider|göz önünde bulundurmak|We should consider the risks first.
predict|tahmin etmek|It is hard to predict the outcome.
assume|varsaymak|Do not assume everyone agrees.
convince|ikna etmek|Can you convince them to stay?
maintain|sürdürmek|Regular breaks help me maintain focus.
require|gerektirmek|Some tasks require more time.
prevent|önlemek|Tests help prevent common errors.
avoid|kaçınmak|We avoid making changes on Fridays.
efficient|verimli|The new process is more efficient.
accurate|doğru ve kesin|The report contains accurate figures.
aware|farkında|We are aware of the delay.
impact|etki|The change had a positive impact.
challenge|zorluk|Finding time was our biggest challenge.
alternative|alternatif|We need an alternative to driving.
evaluate|değerlendirmek|We evaluate each option carefully.
''',
  'C1': '''
allocate|tahsis etmek|We must allocate more time to testing.
ambiguity|belirsizlik|The revised wording removes any ambiguity.
coherent|tutarlı|Her report presents a coherent argument.
constraint|kısıt|Time was the main constraint on the study.
derive|elde etmek|We derive estimates from historical data.
empirical|deneysel verilere dayalı|The claim lacks empirical support.
feasible|uygulanabilir|A smaller trial seems feasible.
hypothesis|hipotez|The results contradict our initial hypothesis.
infer|çıkarım yapmak|We cannot infer intent from silence alone.
inherent|doğasında bulunan|Every method has inherent limitations.
insight|kavrayış|The interviews offer insight into user behaviour.
justify|gerekçelendirmek|The results justify further investment.
mitigate|etkisini azaltmak|Frequent backups mitigate the risk of data loss.
negligible|ihmal edilebilir|The difference was negligible.
precise|kesin ve net|The experiment requires precise measurements.
robust|sağlam|The model remains robust under pressure.
scope|kapsam|We narrowed the scope of our research.
substantial|kayda değer|The change led to substantial savings.
underlying|temelinde yatan|We identified the underlying cause.
validity|geçerlilik|The team questioned the validity of the survey.
''',
  'C2': '''
equivocal|birden fazla yoruma açık|Her equivocal response left both sides guessing.
meticulous|çok titiz|His meticulous notes helped us reconstruct the event.
perfunctory|öylesine yapılan|She gave the report a perfunctory glance.
ostensibly|görünüşte|The meeting was ostensibly about parking.
inadvertently|istemeden|I inadvertently left her name off the list.
ubiquitous|her yerde bulunan|Smartphones have become ubiquitous.
conundrum|çetrefilli sorun|The unexpected result posed a conundrum.
elusive|ulaşılması güç|A permanent solution remains elusive.
resilient|çabuk toparlanan|The local economy proved surprisingly resilient.
tenuous|zayıf ve dayanıksız|The link between the two events is tenuous.
scrutinize|etraflıca incelemek|The panel will scrutinize every claim.
corroborate|ek kanıtla doğrulamak|Two witnesses could corroborate her account.
exacerbate|daha kötü hâle getirmek|Further delays could exacerbate the shortage.
juxtapose|karşılaştırmak için yan yana koymak|The editors juxtapose two opposing views.
ambivalent|çelişkili duygular taşıyan|I feel ambivalent about moving abroad.
pragmatic|uygulamaya dönük|They adopted a pragmatic compromise.
plausible|akla yatkın|She offered a plausible explanation.
discrepancy|uyuşmazlık|We found a discrepancy between the two totals.
succinct|kısa ve öz|His summary was remarkably succinct.
unprecedented|eşi görülmemiş|The team faced unprecedented demand.
''',
};
