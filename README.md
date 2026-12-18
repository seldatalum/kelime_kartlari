<div align="center">
  <img src="assets/icon/app_icon.png" width="112" alt="Remlingo kanaryası">
  <h1>Remlingo · v2.0</h1>
  <p><strong>Beş dilde kelime öğren, dinle ve hatırlamakta zorlandıklarını tekrar et.</strong></p>
  <p>Flutter · Dart · Firebase · Türkçe arayüz</p>
</div>

Remlingo, her gün farklı kelimeler çalışmak isteyenler için geliştirilmiş bir mobil uygulamadır. Günlük turda önce görmediğin kelimeler gelir. İlk denemede hatırlayamadığın kelimeleri ayrı bir listede bulabilir, sık karıştırdıklarını eşleştirme ve yazma alıştırmalarıyla çalışabilirsin.

## v2.0 ile gelenler

Üst çubuktan dili değiştirince kartların, çalışma seviyen, günlük hedefin ve ilerlemen de seçtiğin dile geçer. Profil adın ve dokuz kanarya arasından seçtiğin avatar tüm dillerde ortaktır.

| Dil | A1–C2 desteleri | Görsel sözlük | Toplam |
| --- | ---: | ---: | ---: |
| 🇬🇧 İngilizce | 120 | 1.093 | 1.213 |
| 🇩🇪 Almanca | 44 | 1.111 | 1.155 |
| 🇪🇸 İspanyolca | 44 | 1.104 | 1.148 |
| 🇫🇷 Fransızca | 44 | 1.104 | 1.148 |
| 🇰🇷 Korece | 44 | 1.105 | 1.149 |
| **Toplam** | **296** | **5.517** | **5.813** |

Her dilde aynı yazılan kelimeler bir kez sayılır. **27 konuluk görsel sözlük** emoji ve bayraklarla desteklenen kelimeler, kısa ifadeler ve ülke adları içerir. A1–C2 grupları çalışma önerisidir. Görsel sözlük konulara göre düzenlenmiştir.

## İlk çalışma turu

1. **Profil** sekmesinde seviyeni ve günlük kelime hedefini seç.
2. **Kartlar → Günün turu** ile başla. Önce anlamı hatırlamaya çalış. Hoparlöre dokunarak telaffuzu dinle, yavaş dinlemek için basılı tut.
3. **Anlamı göster** düğmesine bas. Yanıtına göre **Bildim** veya **Bilemedim** seç.
4. **Tekrar gerekenler** listesini aç. Kelimeye dokunarak anlamına bakabilir veya yeni bir tekrar turu başlatabilirsin.

### Hangi kelime ne zaman karşıma çıkar?

| Bölüm | Seçim kuralı |
| --- | --- |
| Günün turu | Bugün ve dün yanıtladığın kelimeleri atlar. Hedefe kalan sayı kadar, tur başına en fazla 10 kart gösterir. |
| Tekrar gerekenler | Günlük turda ilk seferde bilemediğin kelimeleri tutar. Bu listeden başlattığın turda **Bildim** dediğinde kelime çıkar. |
| Zorlandığım kelimeler | Son altı denemede en az iki hata yaptığın kelimeleri toplar. Peş peşe iki doğruyla kelime listeden çıkar. |
| Planlı tekrar | Kişisel kartlarda doğru yanıtlar tekrar aralığını 1, 3, 7, 14 ve 30 güne taşır. Yanlış yanıt aralığı 10 dakikaya indirir. |

Günlük hedef aynı kelimeyi bir günde bir kez sayar. iPhone’da **Kartlar → Tekrar hatırlatıcısı** üzerinden saat seçip bildirim izni verebilirsin. Uygulama bekleyen kelimelere ve kişisel kartların tekrar tarihlerine göre dil başına en fazla yedi ayrı tarih planlar.

## Diğer özellikler

- **Pratik** bölümünde çoktan seçmeli test çöz, duyduğun kelimenin anlamını seç, Türkçe karşılığından yola çıkarak kelimeyi yaz veya beş çifte kadar eşleştirme yap. Boşluk doldurma, hedef kelimenin örnek cümlede geçtiği kartlarda açılır.
- **Kişisel kartlarına** kendi kelimelerini veya hazır destelerden seçtiklerini ekle. Aynı dilde kayıtlı bir kelimeyi tekrar eklemeye çalıştığında mevcut karta ulaşabilirsin.
- **Konular** bölümünde İngilizce için 112 başlık, diğer dillerde üçer kısa ders ve kişisel not alanları bulunur.
- **Gelişim** ekranında son yedi günün XP ve kelime grafiklerini, başarı oranını, serini ve beş rozeti takip et. Doğru cevap 10 XP, yanlış cevap 2 XP kazandırır.
- **Hesap** ekranında e-posta ve şifreyle giriş yapabilir, şifreni unuttuğunda sıfırlama bağlantısı isteyebilirsin.

## Geliştirici kurulumu

[Flutter SDK](https://docs.flutter.dev/get-started/install), hedef platformun geliştirme araçları ve kendi Firebase projen gerekir. iOS için macOS, Xcode ve CocoaPods kullanılır. Dart sürüm kısıtı ve bağımlılıklar [pubspec.yaml](pubspec.yaml) dosyasındadır.

```bash
git clone https://github.com/seldatalum/kelime_kartlari.git
cd kelime_kartlari
flutter doctor
flutter pub get
```

1. [Firebase Console](https://console.firebase.google.com/) üzerinden bir proje oluştur. Authentication içinde e-posta ve şifre sağlayıcısını etkinleştir. Cloud Firestore veritabanını oluştur.
2. Uygulama kimliklerini kendi projenle eşleştir. iOS için Xcode’da Runner hedefinin imzalama takımını ve Bundle Identifier değerini kontrol et.
3. [FlutterFire kurulumu](https://firebase.google.com/docs/flutter/setup) ile Firebase CLI ve FlutterFire CLI araçlarını hazırla. Proje kökünde aşağıdaki komutları çalıştır.

```bash
firebase login
flutterfire configure
```

4. Üretilen `lib/firebase_options.dart` ile hedef platformun Firebase dosyasının aynı uygulamaya ait olduğunu doğrula. Firestore kurallarında her kullanıcının yalnızca kendi `users/{uid}` yolundaki `flashcards`, `generalNotes` ve `topicNotes` koleksiyonlarına erişebilmesini sağla.
5. `flutter devices` ile cihazı belirle. Uygulamayı `flutter run` ile başlat. iOS’ta yerel App Check ayarıyla çalışmak için aşağıdaki adımları izle.

### Gemini ve App Check

**Yapay zekâ ile örnek üret** seçildiğinde hedef dil, kelime, Türkçe anlam ve seviye Gemini’ye gönderilir. Yanıtı dinleyebilir ve kartına eklemeden önce düzenleyebilirsin. İstek başarısız olduğunda kayıtlı bir cümle varsa **Hazır örnek** etiketiyle gösterilir.

- [Firebase AI Logic](https://firebase.google.com/docs/ai-logic/get-started?platform=flutter) içinde Gemini Developer API kurulumunu tamamla.
- iOS debug sürümü için [App Check debug tokenını](https://firebase.google.com/docs/app-check/flutter/debug-provider) ilgili iOS uygulamasına kaydet. Yerel ayarı proje dışında `~/.config/remlingo/ios-debug.json` dosyasında tut.

```json
{
  "REMLINGO_DEBUG_TOKEN": "KENDI_DEBUG_TOKENINIZ"
}
```

```bash
bash run_ios.sh
```

Betik yerel token alanını ve iOS yapılandırmalarının eşleştiğini kontrol eder. Tokenı, debug derlemesini ve özel anahtarları paylaşma. Firebase istemci ayarları bu depoya dahil edilmez. Yayın sürümü için iOS’ta DeviceCheck, Android’de Play Integrity kaydını ayrıca yapılandır. Debug modundaki başarılı bir istek, yayın sürümünün doğrulandığı anlamına gelmez.

## Veri saklama

| Veri | Konum |
| --- | --- |
| Hesap ve oturum | Firebase Authentication |
| Kişisel kartlar, tekrar tarihleri ve notlar | Cloud Firestore |
| Profil, dil tercihi, hedefler, XP, seri ve yanıt geçmişi | Cihazda hesaba özel `shared_preferences` kayıtları |
| Hazır desteler ve görsel sözlük | [Uygulama içeriği](lib/data/) |

Yerel ilerleme cihazlar arasında eşitlenmez. Uygulama verilerini silmek yerel kayıtları kaldırabilir. Önceki sürümden gelen ve dil alanı bulunmayan kartlar ve genel notlar İngilizce altında görünür.

## Testler

```bash
flutter test
for check in test/*_check.dart; do
  dart --enable-asserts "$check" || exit 1
done
```

[Testler](test/) günlük kelime seçimini, tekrar aralıklarını, dil ayrımını, deste sayılarını, profil düzenlemeyi, parola sıfırlamayı ve pratik ekranlarını kapsar. Bildirim izni, ses motoru ve canlı Firebase bağlantısı için fiziksel cihazda da deneme yap.

## İçerik kaynakları

Görsel sözlükteki başlıkların bir bölümü [Unicode CLDR 47](https://github.com/unicode-org/cldr/tree/release-47/common) verilerinden uyarlanmıştır. [Unicode lisans metni](lib/data/UNICODE_LICENSE.txt) depoya dahildir. Emojilerin görünümü cihaza göre değişebilir.
