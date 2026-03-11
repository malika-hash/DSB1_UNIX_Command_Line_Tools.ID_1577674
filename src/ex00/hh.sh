#!/bin/sh
curl -k -H "User-Agent: School21_Student" "https://api.hh.ru/vacancies?text=data+scientist&per_page=20" | jq . > hh.json
