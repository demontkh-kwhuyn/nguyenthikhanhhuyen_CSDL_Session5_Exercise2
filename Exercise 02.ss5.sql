/* Phân tích: Lỗ hổng kiến thức khi sử dụng LIMIT
Trong SQL, dữ liệu trong bảng không được lưu trữ theo một thứ tự mặc định cụ thể nào (mang tính tập hợp).
Nguyên nhân lỗi: Khi bạn sử dụng LIMIT 5 mà thiếu mệnh đề ORDER BY, hệ thống sẽ lấy 5 dòng dữ liệu bất kỳ mà nó quét thấy đầu tiên.
Hệ quả:
Không chính xác: Danh sách lấy ra bị ngẫu nhiên, không đảm bảo là 5 nhà hàng mới nhất.
Không nhất quán: Mỗi lần "refresh", cơ sở dữ liệu có thể trả về các bản ghi khác nhau 
tùy vào trạng thái bộ nhớ đệm hoặc cách tối ưu hóa của hệ quản trị tại thời điểm đó. 
Điều này giải thích tại sao khách hàng thấy các quán từ năm ngoái hiện lên ngẫu nhiên.
*/
SELECT restaurant_name, created_at
FROM Restaurants
ORDER BY created_at DESC
LIMIT 5;
