SELECT hotel_id, room_name, MIN(price_per_night)
FROM Rooms
GROUP BY hotel_id;
/*
	room_name vi phạm quy tắc group by vì một nhóm 
    khác sạn có nhiều phòng khác nhau và SQL không thể 
    xác định chính sác tên phòng nào
*/
-- code chuẩn
SELECT hotel_id, MIN(price_per_night) AS min_price
FROM Rooms
GROUP BY hotel_id;