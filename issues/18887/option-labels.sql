-- Display labels for the two effects offered by Q&A 18887.
UPDATE texts SET str1 = '山铜狂战士的双倍贯穿伤害' WHERE id = 28016193 AND COALESCE(str1, '') = '';
UPDATE texts SET str1 = '流星直击的通常贯穿伤害' WHERE id = 97687912 AND COALESCE(str1, '') = '';
