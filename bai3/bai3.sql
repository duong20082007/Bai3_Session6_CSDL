-- LOGIC: 
-- Gom toàn bộ lịch sử đặt phòng theo user_id 
-- Sử dụng COUNT(*) để lấy toàn bộ số lần đặt phòng của user đó
-- Để đếm riêng số đơn hủy, chúng ta đặt một mệnh đề CASE WHEN bên trong hàm SUM
-- status = 'CANCELLED' => Giá trị = 1
-- khác => Giá trị = 0
-- hàm SUM sẽ cộng tất cả các số 1 và 0 này lại. Kết quả chính là tổng số đơn bị hủy
-- Sau khi đã có hai con số trên cho mỗi nhóm, chúng ta dùng HAVING để lọc ra những "thượng đế" thỏa mãn đồng thời hai ngưỡng

-- CODE: 
select 
	user_id,
    count(*) as total_bookings,
    sum(case
			when status = 'CANCELLED' then 1 
            else 0
		end ) cancelled_bookings
from bookings 
group by user_id 
having 
	count(*) >= 10 
	and cancelled_bookings > 5;