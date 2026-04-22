USE session7;
/*
Derived Tablelà kết quả của m ột truy vấn con
đặt trong FROM, được dùng như một bảng tạm trong câu SQL lớn hơn

Vì nguyên tắc nền tảng của SQL dựa trên đại số quan hệ
*/
SELECT SUM(total_spent)
FROM (
    SELECT student_id, SUM(amount) as total_spent
    FROM Payments
    GROUP BY student_id
    HAVING SUM(amount) > 10000000
) AS vip_students;