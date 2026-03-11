#!/bin/sh

# jq yordamida ex00 dagi JSON faylni filter.jq orqali qayta ishlaymiz
# -r (raw output) bayrog'i natijani toza matn ko'rinishida chiqaradi
jq -f filter.jq ../ex00/hh.json -r > hh.csv
