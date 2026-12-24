# app-legal

Google Play Store uygulamaları için gizlilik politikası sayfası (Türkçe + İngilizce).

- `index.html` — tek dosyalık, mobil uyumlu, dil seçmeli gizlilik politikası sayfası.

## 1. Doldurulması gereken alanlar

`index.html` içinde köşeli parantezli yer tutucular var. Yayınlamadan önce hepsini değiştirin:

| Yer tutucu | Ne yazılacak |
| --- | --- |
| `[GELİŞTİRİCİ ADI]` | Play Console'daki geliştirici adınız (4 yerde geçiyor) |
| `[E-POSTA ADRESİNİZ]` | İletişim e-postanız (Play Console'daki ile aynı olmalı) |
| `[UYGULAMA ADI 1]` / `[APP NAME 1]` | Uygulama adınız |
| `[com.paket.adi1]` | Uygulamanın paket adı |

Tek uygulamanız varsa listedeki ikinci satırı silin; birden fazla uygulama varsa aynı biçimde satır ekleyin.

Hızlı doldurma:

```bash
sed -i 's/\[GELİŞTİRİCİ ADI\]/Adınız Soyadınız/g; s/\[E-POSTA ADRESİNİZ\]/mail@ornek.com/g' index.html
```

## 2. GitHub Pages ile yayınlama

1. GitHub'da depo sayfasına gidin → **Settings** → **Pages**.
2. **Source** olarak `Deploy from a branch` seçin.
3. **Branch**: politikanın bulunduğu dal (ör. `main`), klasör `/ (root)` → **Save**.
4. Birkaç dakika sonra sayfa şu adreste yayına girer:
   `https://<kullanıcı-adınız>.github.io/app-legal/`

## 3. Play Console'a ekleme

**Play Console** → ilgili uygulama → **Policy and programs** → **App content** → **Privacy policy** → yukarıdaki URL'yi yapıştırın → **Save**.

Aynı URL'yi tüm uygulamalarınız için kullanabilirsiniz; politika metni birden fazla uygulamayı kapsayacak şekilde yazılmıştır.

## 4. Önemli

Bu politika **hiçbir veri toplamayan** uygulamalar için yazılmıştır. İleride reklam (AdMob), analitik (Firebase/Crashlytics), kullanıcı hesabı veya sunucu tarafı bir özellik eklerseniz hem bu metni hem de Play Console'daki **Data safety** formunu güncellemeniz gerekir — iki beyan birbiriyle çelişirse uygulama reddedilir.

Bu metin hukuki danışmanlık değildir; ticari bir yayında bir avukata kontrol ettirmeniz önerilir.
