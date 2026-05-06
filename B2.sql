/*
từ bản 8.0, chế độ Strict Mode cấm việc này vì nó gây ra sự mơ hồ.
 Một cột không nằm trong GROUP BY và cũng không nằm trong hàm tập hợp (SUM, MIN, MAX...) thì không được phép xuất hiện ở SELECT
 Bản chất: Phép gom nhóm yêu cầu mọi cột ở SELECT phải có giá trị định danh duy nhất cho mỗi nhóm. room_name không thỏa mãn điều này. */
 
 SELECT 
    hotel_id, 
    MIN(price_per_night) AS min_price
FROM 
    Rooms
GROUP BY 
    hotel_id;
