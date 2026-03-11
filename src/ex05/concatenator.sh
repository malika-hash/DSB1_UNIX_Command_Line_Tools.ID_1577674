#!/bin/sh

OUTPUT="hh_all.csv"

# 1. Birinchi sana faylini aniqlaymiz (sarlavhani olish uchun)
# [0-9]*.csv faqat raqam bilan boshlanadigan fayllarni qidiradi
FIRST_FILE=$(ls [0-9]*.csv 2>/dev/null | head -n 1)

# Tekshiruv: Agar fayllar topilmasa, xabar beramiz
if [ -z "$FIRST_FILE" ]; then
    echo "Xato: Sana fayllari topilmadi! Avval ./partitioner.sh ni ishga tushiring."
    exit 1
fi

# 2. Sarlavhani (1-qatorni) yangi asosiy faylga yozamiz
head -n 1 "$FIRST_FILE" > "$OUTPUT"

# 3. Barcha sana fayllarining ma'lumot qismini (2-qatordan boshlab) yig'amiz
# "hh_all.csv" ning o'zini bu ro'yxatga qo'shilib ketmasligi uchun [0-9]* dan foydalanamiz
for file in [0-9]*.csv; do
    tail -n +2 "$file" >> "$OUTPUT"
done

echo "Birlashtirish yakunlandi. Natija: $OUTPUT"
