/* =============================================================================
   BÀI TẬP 1: PHÂN TÍCH VÀ KHẮC PHỤC SỰ CỐ DỮ LIỆU HỆ THỐNG E-COMMERCE
   =============================================================================
   1. PHÂN TÍCH CÁC SAI SÓT TRONG CẤU TRÚC CŨ:
      - Về tính chính xác tài chính: Việc sử dụng kiểu dữ liệu số thực (Float/Double) 
        trong các phiên bản trước gây ra lỗi làm tròn, dẫn đến sai lệch đồng lẻ.
      - Về tối ưu tài nguyên: Sử dụng chuỗi cố định (CHAR) thay vì chuỗi linh hoạt 
        (VARCHAR) gây lãng phí không gian lưu trữ đáng kể khi hệ thống mở rộng.
      - Về ràng buộc dữ liệu: Thiếu các ràng buộc NOT NULL và CHECK dẫn đến nguy cơ 
        nhập liệu sai logic (giá âm, tên trống).

   2. GIẢI PHÁP ĐỀ XUẤT:
      - Chuyển sang DECIMAL(15, 2) để đảm bảo độ chính xác tuyệt đối cho tiền tệ.
      - Sử dụng VARCHAR(255) để tối ưu bộ nhớ dựa trên độ dài thực tế của dữ liệu.
      - Thiết lập các ràng buộc toàn vẹn (Primary Key, Not Null, Check Constraint).
   =============================================================================
*/

-- Khởi tạo cơ sở dữ liệu
CREATE DATABASE IF NOT EXISTS ecommerce_system;
USE ecommerce_system;

-- Thực thi khởi tạo bảng PRODUCTS theo tiêu chuẩn tối ưu
CREATE TABLE PRODUCTS (
    ID INT PRIMARY KEY AUTO_INCREMENT,                -- Khóa chính tự động tăng
    
    -- Tối ưu bộ nhớ: VARCHAR co giãn theo độ dài thực tế của tên sản phẩm
    ProductName VARCHAR(255) NOT NULL,               
    
    -- Độ chính xác tài chính: DECIMAL ngăn chặn sai số trong tính toán tiền tệ
    Price DECIMAL(15, 2) NOT NULL,                    
    
    -- Lưu trữ mô tả chi tiết sản phẩm
    Description TEXT,                                 
    
    -- Ràng buộc kiểm soát logic: Đảm bảo đơn giá không được phép là số âm
    CONSTRAINT CHK_Price_Valid CHECK (Price >= 0)
);

/* KẾT LUẬN: 
   Cấu trúc mới giúp hệ thống vận hành ổn định, chính xác về mặt kế toán 
   và tiết kiệm tối đa tài nguyên máy chủ.
*/