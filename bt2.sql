-- Phân tích 2 lỗi nghiêm trọng
-- Lỗi 1: Thiếu dấu nháy đơn (Syntax Error)
-- Ở dòng lệnh lỗi 1, lỗi nằm ở giá trị truyền vào cho cột ShipperName.

-- Chi tiết: Bạn có dấu nháy mở ở đầu chuỗi 'Giao Hàng Nhanh, nhưng lại thiếu dấu nháy đóng trước dấu phẩy.

-- Hệ quả: SQL Engine sẽ hiểu toàn bộ đoạn từ 'Giao Hàng Nhanh... cho đến hết dòng là một chuỗi văn bản chưa kết thúc, dẫn đến lỗi cú pháp "Syntax Error".

-- Lỗi 2: Sai lệch cấu trúc cột (Dữ liệu bị "Kẹt" - NULL)
-- Ở dòng lệnh lỗi 2, lệnh INSERT không khai báo danh sách cột cụ thể mà chỉ dùng VALUES ('Viettel Post').

-- Chi tiết: Khi bạn không chỉ định cột, SQL mặc định bạn sẽ nhập dữ liệu cho tất cả các cột theo đúng thứ tự trong bảng (ShipperID, ShipperName, Phone). Tuy nhiên, bạn chỉ cung cấp 1 giá trị, trong khi bảng cần giá trị cho các cột tiếp theo.

-- Hệ quả: 
-- 1.  Dữ liệu 'Viettel Post' có thể bị đẩy nhầm vào cột ShipperID (nếu không trùng kiểu dữ liệu sẽ lỗi ngay).
-- 2.  Nếu nó nhảy vào đúng ShipperName, thì cột Phone không có giá trị truyền vào nên hệ thống tự động để là NULL (vì bảng ban đầu không có ràng buộc NOT NULL).


-- 2.Thực thi : Viết lại câu lệnh INSERT hoàn chỉnh.
INSERT INTO SHIPPERS (ShipperName, Phone) 
VALUES 
    ('Giao Hàng Nhanh', '0901234567'),
    ('Viettel Post', '0123456789');