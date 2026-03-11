
#!/bin/sh

# 1. Sarlavhani yaratamiz
echo '"name","count"' > hh_uniq_positions.csv

# 2. Ma'lumotlarni qayta ishlaymiz:
# tail: sarlavhani tashlab yuboramiz
# cut: faqat 3-ustunni (darajani) olamiz
# sort: bir xillarni guruhlaymiz
# uniq -c: sanaymiz
# sort -nr: soni bo'yicha kamayish tartibida saralaymiz
# awk: formatni to'g'rilaymiz
tail -n +2 ../ex03/hh_positions.csv | cut -d',' -f3 | sort | uniq -c | sort -nr | awk '{print $2","$1}' >> hh_uniq_positions.csv
