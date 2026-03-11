#!/bin/sh

# Kirish fayli (Exercise 03 natijasi)
INPUT="../ex03/hh_positions.csv"

# Fayl mavjudligini tekshirish
if [ ! -f "$INPUT" ]; then
    echo "Xato: $INPUT topilmadi! Avval ex03 ni bajaring."
    exit 1
fi

# Sarlavhani (header) o'zgaruvchiga olamiz
HEADER=$(head -n 1 "$INPUT")

# 1. Takrorlanmas sanalar ro'yxatini ajratib olamiz
# tail -n +2 -> sarlavhani tashlab yuboradi
# cut -d',' -f2 -> created_at ustunini oladi
# tr -d '"' -> sanadagi qo'shtirnoqlarni o'chiradi
# cut -dT -f1 -> vaqtni olib tashlab, faqat sanani (YYYY-MM-DD) qoldiradi
# sort -u -> faqat noyob (unique) sanalarni oladi
DATES=$(tail -n +2 "$INPUT" | cut -d',' -f2 | tr -d '"' | cut -d'T' -f1 | sort -u)

# 2. Har bir sana uchun alohida fayl yaratish
for date in $DATES; do
    # Yangi fayl yaratib, unga sarlavhani yozamiz
    echo "$HEADER" > "$date.csv"
    
    # Shu sanaga tegishli qatorlarni asosiy fayldan qidirib, yangi faylga qo'shamiz
    grep "$date" "$INPUT" >> "$date.csv"
done

echo "Bo'laklash yakunlandi. Sanalar bo'yicha CSV fayllar yaratildi."
