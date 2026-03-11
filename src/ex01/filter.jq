# 1. Jadvalning sarlavhalarini (ustun nomlarini) belgilaymiz
[ "id", "created_at", "name", "has_test", "alternate_url" ],

# 2. JSON ichidagi har bir vakansiyani (.items[]) aylanib chiqamiz
# va faqat bizga kerakli ustunlarni massivga yig'amiz
(.items[] | [ .id, .created_at, .name, .has_test, .alternate_url ])

# 3. Natijani CSV formatiga o'tkazamiz
| @csv
