#!/bin/sh

# 1. Sarlavhani (1-qatorni) yangi faylga yozamiz
head -n 1 ../ex01/hh.csv > hh_sorted.csv

# 2. 2-qatordan boshlab (tail -n +2) ma'lumotlarni olamiz
# -t','  ustunlar vergul bilan ajralganini bildiradi
# -k2,2  ikkinchi ustun (sana) bo'yicha saralaydi
# -k1,1  agar sanalar bir xil bo'lsa, birinchi ustun (id) bo'yicha saralaydi
tail -n +2 ../ex01/hh.csv | sort -t',' -k2,2 -k1,1 >> hh_sorted.csv
