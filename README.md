# app-legal

BabatSoft uygulamaları için gizlilik politikası sayfaları (Türkçe + İngilizce), GitHub Pages ile yayınlanır.

**Yayındaki adres:** https://ismat-a.github.io/app-legal/

## Depo yapısı

```
app-legal/
├── index.html          → genel politika: veri toplamayan tüm BabatSoft uygulamaları
├── privacy.html        → index.html'e yönlendirir (eski adres)
├── style.css           → tüm sayfaların ortak tasarımı
├── lang.js             → Türkçe/İngilizce geçişi
├── sablon/index.html   → yeni uygulama sayfası için şablon (yayınlanmaz, kopyalanır)
├── yeni-uygulama.sh    → şablondan uygulama sayfası üreten script
└── <uygulama>/index.html → uygulamaya özel politikalar (ihtiyaç oldukça eklenir)
```

## Hangi uygulama hangi sayfayı kullanmalı?

| Uygulama… | Kullanılacak URL |
| --- | --- |
| Hiçbir veri toplamıyor, SDK kullanmıyor | `https://ismat-a.github.io/app-legal/` (genel sayfa) |
| AdMob, Firebase, hesap veya sunucu kullanıyor | Kendi sayfası: `https://ismat-a.github.io/app-legal/<klasor>/` |

Genel sayfa, "kendi ayrı politikası olmayan uygulamalar" diyerek kendini sınırlar; bu yüzden iki yöntem bir arada sorunsuz çalışır.

## Yeni uygulama için sayfa oluşturma

```bash
./yeni-uygulama.sh sudoku "Sudoku Ustası" com.babatsoft.sudoku
```

Script `sudoku/index.html` dosyasını oluşturur; uygulama adını, paket adını ve tarihleri otomatik doldurur. Sonra o dosyayı açıp:

1. Kullanmadığınız **MODÜL** bloklarını silin, kullanacaklarınızın yorum işaretlerini (`<!--` … `-->`) kaldırın. Modüller: veri toplanmıyor / veri toplanıyor, üçüncü taraf yok / AdMob / Firebase.
2. "Kısaca" özetini, izinler listesini ve kalan `[KÖŞELİ PARANTEZ]` alanlarını doldurun.
3. Commit'leyip push edin; sayfa 1–2 dakika içinde yayına girer.
4. Play Console → **App content** → **Privacy policy** alanına yeni adresi yazın.

Şablonu elle kopyalamak da olur: `cp -r sablon sudoku` deyip içindeki yer tutucuları doldurun ve `<meta name="robots" content="noindex">` satırını silin.

## Data safety formuyla tutarlılık

Play Console'daki **Data safety** formu ile politika metni birbirini tutmak zorundadır; en sık ret sebebi budur.

| Uygulamada… | Politikada | Data safety'de |
| --- | --- | --- |
| Hiçbir şey yok | "veri toplanmıyor" modülü | No data collected |
| AdMob | AdMob modülü | Device or other IDs → Advertising ID, "Advertising or marketing" amacı |
| Firebase Analytics / Crashlytics | Firebase modülü | App info and performance → Crash logs, Diagnostics |
| Hesap / giriş | "veri toplanıyor" modülü | Personal info → Email address, Name |

## GitHub Pages ayarı

Settings → Pages → Source: `Deploy from a branch`, Branch: `main` / `(root)`. `.nojekyll` dosyası Jekyll işlemesini kapatır, dosyalar olduğu gibi sunulur.

## Not

Bu metinler hukuki danışmanlık değildir; ticari bir yayında bir avukata kontrol ettirmeniz önerilir.
