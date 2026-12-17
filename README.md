<div align="center">
  <img src="assets/icon/app_icon.png" width="108" alt="Remlingo’nun sarı kanarya maskotu">
  <h1>Remlingo</h1>
  <p>İngilizce kelimeleri dinle, cümle içinde gör ve zamanı geldiğinde tekrar et.</p>
  <p><strong>Flutter · Dart · Firebase</strong></p>
</div>

Remlingo, Türkçe konuşanların İngilizce kelime çalışması için geliştirilmiş bir mobil uygulamadır. Kendi kelime kartlarını oluşturabilir veya A1’den C2’ye uzanan **6 hazır destedeki 120 kelimeyle** başlayabilirsin. Uygulama, kart turunda verdiğin yanıtlara göre bir sonraki tekrar tarihini belirler.

## Uygulamada neler var?

| Sekme | Neler yapabilirsin? |
| --- | --- |
| **Kartlar** | Kişisel kartlarını oluştur, kelimeye veya anlama göre ara ve zamanı gelen kartları çalış. |
| **Pratik** | Hazır destelerle veya kendi kartlarınla çoktan seçmeli test çöz, İngilizce karşılıkları yaz ve yanlışlarını yeniden dene. |
| **Konular** | Düzenli fiillerden cümlede sözcük sırasına kadar 112 dil bilgisi başlığını incele. Genel notlar ve konuya özel notlar ekle. |
| **Gelişim** | Son 7 gündeki XP ve farklı kelime sayılarını grafiklerde gör. Başarı oranını, günlük serini ve 5 rozeti takip et. |

### İlk çalışma turu

1. **Pratik → B1 → Okul ve iş** destesinden *effort* kelimesini aç. Hoparlöre dokunarak telaffuzu dinle. Daha yavaş dinlemek için basılı tut.
2. *This project takes time and effort.* cümlesini incele. **Kartlarıma ekle** ile kelimeyi kişisel destene kaydet.
3. **Kartlar** sekmesinde turu başlat. Türkçe karşılığını hatırlamaya çalış, ardından **Anlamı göster** düğmesine dokun.
4. *Çaba* karşılığını hatırladıysan **Bildim**, zorlandıysan **Tekrar** seç. Tur sonunda zorlandığın kelimeleri hemen yeniden çalışabilirsin.

Hazır destelerdeki seviye etiketleri çalışma önerisidir. Her destede Türkçe anlamları ve İngilizce örnek cümleleriyle 20 kelime bulunur.

## Tekrar ve puanlama

- **Bildim** seçildikçe kartın tekrar aralığı sırasıyla 1, 3, 7, 14 ve 30 güne çıkar. Sonraki aralıklar 30 gün olarak kalır.
- **Tekrar** seçildiğinde kartın aşaması sıfırlanır ve kart 10 dakika sonra yeniden sıraya girer.
- **Günlük hedef** 10 farklı kelimedir. Aynı kelimeyi yeniden çalışmak hedef sayacını artırmaz. Günde en az bir yanıt vermek seriyi sürdürür.
- **Puanlama** doğru yanıt veya “Bildim” için 10 XP, yanlış yanıt veya “Tekrar” için 2 XP verir.

Başarı yüzdesi yalnızca test ve yazma sorularından hesaplanır. Bu alıştırmalar kişisel kartların tekrar tarihini değiştirmez.

## Geliştirme ortamı

### Gereksinimler

- [Flutter SDK](https://docs.flutter.dev/get-started/install) ve proje ile uyumlu Dart sürümü. SDK ve paket kısıtları [pubspec.yaml](pubspec.yaml) dosyasındadır.
- Android için Android SDK, iOS için macOS ve Xcode
- Bir Firebase projesi ve test için bir cihaz veya emülatör

### Kurulum

1. Depoyu klonla ve `pubspec.yaml` dosyasının bulunduğu proje dizinini aç.
2. Flutter ortamını kontrol et ve bağımlılıkları yükle.

   ```bash
   flutter doctor
   flutter pub get
   ```

3. [Firebase Console](https://console.firebase.google.com/) üzerinden kendi projen için Authentication’da e-posta ve şifre ile girişi etkinleştir. Cloud Firestore veritabanını oluştur.
4. [FlutterFire kurulum rehberini](https://firebase.google.com/docs/flutter/setup) izleyerek Firebase CLI ve FlutterFire CLI araçlarını hazırla. Projeyi kendi Firebase uygulamalarınla eşleştir.

   ```bash
   flutterfire configure
   ```

5. Firestore kurallarını her kullanıcının yalnızca kendi `users/{uid}` altındaki kart ve notlarına erişebileceği şekilde yapılandır. Uygulamayı başlat.

   ```bash
   flutter devices
   flutter run
   ```

### İsteğe bağlı Gemini entegrasyonu

Kart oluştururken veya düzenlerken **Yapay zekâ ile örnek üret** seçeneği kelimeyi, Türkçe anlamını ve seçilen seviyeyi Gemini’ye gönderir. Öneriyi dinleyebilir, düzenlemek üzere forma aktarabilir veya reddedebilirsin. İstek başarısız olursa uygulama, kelime hazır destelerde bulunuyorsa kayıtlı örneği sunar.

1. Firebase Console’da **AI Services → AI Logic** bölümünden Gemini Developer API kurulumunu tamamla.
2. Geliştirme için App Check hata ayıklama belirtecini Firebase Console’a kaydet. Belirteci depoya ekleme. Yayın sürümünde uygulama iOS için DeviceCheck, Android için Play Integrity kullanır.
3. Farklı bir model kullanacaksan aşağıdaki komutta `MODEL_ADI` yerine projenin desteklediği model kimliğini yaz.

   ```bash
   flutter run --dart-define=REMLINGO_MODEL=MODEL_ADI
   ```

Ayrıntılar için [Firebase AI Logic kurulum rehberine](https://firebase.google.com/docs/ai-logic/get-started?platform=flutter) bakabilirsin.

## Veriler nerede saklanır?

| Veri | Saklama yöntemi |
| --- | --- |
| Hesap ve oturum | Firebase Authentication |
| Kişisel kartlar ve tekrar tarihleri | Cloud Firestore · `users/{uid}/flashcards` |
| Genel notlar ve konu notları | Cloud Firestore · `users/{uid}/generalNotes` ve `users/{uid}/topicNotes` |
| XP, seri, rozet ilerlemesi ve günlük istatistikler | Cihazda, kullanıcı kimliğine göre ayrı tutulan `shared_preferences` kayıtları |
| Hazır desteler ve dil bilgisi içeriği | Uygulamayla birlikte gelen [yerel içerik](lib/data/) |

İstatistikler cihazlar arasında eşitlenmez. Uygulama verileri silindiğinde yerel ilerleme kaybolabilir.

## Kod ve testler

| Dosya | Sorumluluk |
| --- | --- |
| [review.dart](lib/models/review.dart) | Tekrar tarihleri ve çalışma sırası |
| [activity.dart](lib/models/activity.dart) | Test seçenekleri, puanlama ve seri hesabı |
| [practice.dart](lib/screens/practice.dart) | Deste seçimi, test ve yazma turları |
| [speak.dart](lib/widgets/speak.dart) | `flutter_tts` ile normal ve yavaş telaffuz |
| [examples.dart](lib/services/examples.dart) | Gemini isteği ve hazır örnek araması |

Statik analiz ve kart turunun arayüz testi için proje kökünde şu komutları çalıştır.

```bash
flutter analyze
flutter test
```

Tekrar tarihleri, deste içeriği, test seçenekleri, XP ve seri hesapları için bağımsız Dart kontrollerini de çalıştır.

```bash
dart --enable-asserts test/schedule_check.dart
dart --enable-asserts test/activity_check.dart
```
