#!/usr/bin/env bash
# Yeni bir uygulama için gizlilik politikası sayfası oluşturur.
#
# Kullanım:
#   ./yeni-uygulama.sh <klasor-adi> "<Uygulama Adı>" <com.paket.adi>
#
# Örnek:
#   ./yeni-uygulama.sh sudoku "Sudoku Ustası" com.babatsoft.sudoku
#   -> sudoku/index.html oluşur
#   -> https://ismat-a.github.io/app-legal/sudoku/ adresinde yayınlanır

set -euo pipefail

if [ "$#" -ne 3 ]; then
  echo "Kullanım: $0 <klasor-adi> \"<Uygulama Adı>\" <com.paket.adi>" >&2
  echo "Örnek:    $0 sudoku \"Sudoku Ustası\" com.babatsoft.sudoku" >&2
  exit 1
fi

KLASOR="$1"
AD="$2"
PAKET="$3"
KOK="$(cd "$(dirname "$0")" && pwd)"

if [ -e "$KOK/$KLASOR" ]; then
  echo "Hata: '$KLASOR' zaten var. Farklı bir klasör adı seçin veya mevcut sayfayı düzenleyin." >&2
  exit 1
fi

mkdir -p "$KOK/$KLASOR"
cp "$KOK/sablon/index.html" "$KOK/$KLASOR/index.html"

TARIH_TR="$(LC_ALL=C date '+%d') $(LC_ALL=C date '+%m' | sed 's/^0//' | awk '{split("Ocak Şubat Mart Nisan Mayıs Haziran Temmuz Ağustos Eylül Ekim Kasım Aralık",a," "); print a[$1]}') $(date '+%Y')"
TARIH_EN="$(LC_ALL=C date '+%d %B %Y')"
YIL="$(date '+%Y')"

python3 - "$KOK/$KLASOR/index.html" "$AD" "$PAKET" "$TARIH_TR" "$TARIH_EN" "$YIL" <<'PY'
import sys
yol, ad, paket, tarih_tr, tarih_en, yil = sys.argv[1:7]
s = open(yol, encoding='utf-8').read()
s = s.replace('[UYGULAMA ADI]', ad)
s = s.replace('[com.paket.adi]', paket)
s = s.replace('[GG AY YYYY]', tarih_tr)
s = s.replace('[DD Month YYYY]', tarih_en)
s = s.replace('[YIL]', yil)
s = s.replace('<meta name="robots" content="noindex">\n', '')
open(yol, 'w', encoding='utf-8').write(s)
PY

echo "✓ $KLASOR/index.html oluşturuldu."
echo
echo "Sırada:"
echo "  1. $KLASOR/index.html dosyasını açın; kullanmadığınız MODÜL bloklarını silin,"
echo "     kullanacaklarınızın yorum işaretlerini (<!-- ... -->) kaldırın."
echo "  2. 'Kısaca' özetini, izinler listesini ve kalan [KÖŞELİ PARANTEZ] alanlarını doldurun."
echo "  3. git add $KLASOR && git commit -m \"$AD gizlilik politikası\" && git push"
echo "  4. Play Console → App content → Privacy policy:"
echo "     https://ismat-a.github.io/app-legal/$KLASOR/"
