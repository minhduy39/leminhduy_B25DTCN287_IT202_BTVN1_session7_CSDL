/*
	1. Phân tích
	Trong toán học thì toán tử = là một toán tử so sánh đơn trị, nó đòi hỏi cả 2 vế đều phải trả về 1 giá trị duy nhất
		- Lúc đầu chỉ có 1 khóa học, truy vấn con trả về 1 kết quả nên câu lệnh hoạt động chính xác
        - Khi thêm khóa học với giá khác nhau thì truy vấn con trả về một tập hợp nhiều giá trị.
        - Kết quả sẽ dẫn đến sai logic trong quá trình so sánh '1 giá trị = 1 tập hợp'
*/

-- 2. Thực thi
SELECT title, price
FROM Courses
WHERE price IN (
    SELECT price 
    FROM Courses 
    WHERE instructor_id = 5
);