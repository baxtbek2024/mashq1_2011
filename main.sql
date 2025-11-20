--1-misol
SELECT ism, familiya, email
FROM foydalanuvchilar
WHERE shahar = 'Toshkent';

--2-misol
SELECT *
FROM foydalanuvchilar
WHERE royxat_sana > '2024-03-01'
  AND MONTH(oxirgi_kirish) = 11
  AND YEAR(oxirgi_kirish) = 2024;

--3-misol
SELECT viloyat, COUNT(*) AS foydalanuvchilar_soni
FROM foydalanuvchilar
GROUP BY viloyat
ORDER BY foydalanuvchilar_soni DESC;

--4-misol
SELECT COUNT(*) AS active_gmail_soni
FROM foydalanuvchilar
WHERE email LIKE '%@gmail.com'
  AND holat = 'active';

--5-misol
SELECT *
FROM foydalanuvchilar
ORDER BY royxat_sana DESC
LIMIT 5;
