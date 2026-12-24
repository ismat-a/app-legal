# app-legal

BabatSoft'un Google Play Store'da yayınladığı uygulamalar için gizlilik politikası sayfası (Türkçe + İngilizce).

- `index.html` — tek dosyalık, mobil uyumlu, dil seçmeli gizlilik politikası sayfası. Geliştirici adı ve iletişim e-postası doldurulmuş durumda, sayfa yayına hazır.
- `privacy.html` — `index.html`'e yönlendirir; daha önce bu adresi paylaştıysanız o da çalışmaya devam eder.

## 1. GitHub Pages ile yayınlama

1. GitHub'da depo sayfasına gidin → **Settings** → **Pages**.
2. **Source** olarak `Deploy from a branch` seçin.
3. **Branch**: politikanın bulunduğu dal (ör. `main`), klasör `/ (root)` → **Save**.
4. Birkaç dakika sonra sayfa şu adreste yayına girer:

   ```
   https://ismat-a.github.io/app-legal/
   ```

   `https://ismat-a.github.io/app-legal/privacy.html` adresi de aynı sayfaya yönlendirir.

Sayfa açılışta Türkçe gelir; `#en` eklenirse (`https://ismat-a.github.io/app-legal/#en`) doğrudan İngilizce açılır.

## 2. Play Console'a ekleme

**Play Console** → ilgili uygulama → **Policy and programs** → **App content** → **Privacy policy** → yukarıdaki URL'yi yapıştırın → **Save**.

Metin "BabatSoft tarafından Google Play'de yayınlanan tüm uygulamalar" için yazıldığından **aynı URL'yi bütün uygulamalarınızda kullanabilirsiniz**; yeni uygulama yayınladığınızda sayfayı güncellemeniz gerekmez.

## 3. İsteğe bağlı düzenlemeler

- **Uygulamaları tek tek listelemek:** `index.html` içinde 1. bölümdeki yorum satırlarını (`<!-- ... -->`) kaldırıp uygulama adı ve paket adını yazın.
- **İzinler:** Uygulamalarınız kamera, depolama gibi izinler istiyorsa 5. bölüme izin adlarını ve ne için kullanıldığını eklemek, Play incelemesinde işinizi kolaylaştırır.
- **Tarih:** Metinde ve altbilgide geçen tarihler (24 Aralık 2026) değişiklik yaptığınızda güncellenmelidir.

## 4. Önemli

Bu politika **hiçbir veri toplamayan** uygulamalar için yazılmıştır. İleride reklam (AdMob), analitik (Firebase/Crashlytics), kullanıcı hesabı veya sunucu tarafı bir özellik eklerseniz hem bu metni hem de Play Console'daki **Data safety** formunu güncellemeniz gerekir — iki beyan birbiriyle çelişirse uygulama reddedilir.

Bu metin hukuki danışmanlık değildir; ticari bir yayında bir avukata kontrol ettirmeniz önerilir.
