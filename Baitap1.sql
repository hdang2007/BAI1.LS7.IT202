/*
Phân tích
Trong câu lệnh:
WHERE price = (subquery)
toán tử = chỉ chấp nhận một giá trị duy nhất ở vế phải.
Ban đầu, giảng viên instructor_id = 5 chỉ có 1 khóa học nên Subquery trả về 1 dòng:
SELECT price
FROM Courses
WHERE instructor_id = 5;
Ví dụ kết quả:
500000
Khi đó điều kiện:
price = 500000
=> hợp lệ.
Tuy nhiên sau khi ông A có thêm nhiều khóa học với nhiều mức giá khác nhau, Subquery trả về nhiều dòng:
500000
700000
900000
Lúc này SQL tương đương:
price = (500000, 700000, 900000)
Trong khi toán tử = không thể so sánh với nhiều giá trị cùng lúc nên MySQL phát sinh lỗi:
Subquery returns more than 1 row
*/

SELECT title, price
FROM Courses
WHERE price IN (
    SELECT price
    FROM Courses
    WHERE instructor_id = 5
);