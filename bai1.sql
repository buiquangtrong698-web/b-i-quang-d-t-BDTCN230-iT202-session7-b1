
SELECT * 
FROM Course
WHERE Price = (SELECT price FROM (Course)
	WHERE instructor_id = 5);
    
/*
phân tích vấn đề 

nếu instructror chỉ có 1 khóa học mà không thay đổi thì phần code này không lỗi 
nhưng nếu instructror có nhiều khóa học thì code sẽ lỗi 


*/

-- sửa code 
SELECT title, price
FROM Courses
WHERE price IN (SELECT price FROM Courses WHERE instructor_id = 5);
