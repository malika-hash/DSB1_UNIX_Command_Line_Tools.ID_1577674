#!/bin/sh

# 1. Sarlavhani yaratish
head -n 1 ../ex02/hh_sorted.csv > hh_positions.csv

# 2. Ma'lumotlarni qayta ishlash
tail -n +2 ../ex02/hh_sorted.csv | awk -F',' 'BEGIN {OFS=","} {
    name = toupper($3);
    res = "";
    
    if (name ~ /JUNIOR/) { res = "Junior"; }
    if (name ~ /MIDDLE/) { if (res == "") res = "Middle"; else res = res "/Middle"; }
    if (name ~ /SENIOR/) { if (res == "") res = "Senior"; else res = res "/Senior"; }
    if (res == "") { res = "-"; }

    $3 = "\"" res "\"";
    print $0;
}' >> hh_positions.csv
