# Ứng dụng Quản lý Sự kiện (Event Manager)

**Thông tin sinh viên:**
- **Họ và tên:** Hoàng Tuấn Anh
- **Mã sinh viên:** 2221050179
- **Lớp:** DCCTCLC67A

## Giới thiệu
 Xây dựng ứng dụng quản lý sự kiện cá nhân bằng Flutter. Ứng dụng cho phép người dùng tạo, chỉnh sửa, xóa và xem lịch trình cá nhân với dữ liệu được lưu trữ cục bộ.

## Tính năng (Features)

### 1. Tính năng cơ bản
- **Thêm sự kiện:** Nhấn giữ (Long press) vào ô lịch để thêm nhanh.
- **Sửa sự kiện:** Cập nhật tiêu đề, thời gian, ghi chú.
- **Xóa sự kiện:** Xóa sự kiện với hộp thoại xác nhận an toàn.

### 2. Tính năng nâng cao (Advanced Features)
- **🌍 Đa ngôn ngữ (Localization):** Hỗ trợ chuyển đổi tức thì giữa Tiếng Việt và Tiếng Anh ngay trong ứng dụng (Sử dụng `flutter_localizations`).
- **📅 Chế độ xem linh hoạt (Calendar Views):** Người dùng có thể thay đổi giao diện xem theo Ngày (Day), Tuần (Week), hoặc Tháng (Month) thông qua menu cài đặt.
- **💾 Lưu trữ Offline (Local Storage):** Sử dụng cơ sở dữ liệu NoSQL `localstore` để lưu trữ dữ liệu bền vững trên thiết bị, không bị mất khi tắt ứng dụng.
- **📌 Sự kiện Cả ngày (All Day):** Hỗ trợ đánh dấu các sự kiện diễn ra cả ngày (như sinh nhật, lễ tết).

## Hướng dẫn cài đặt & Chạy (Installation)
1. Clone dự án:
   ```bash
   git clone [https://github.com/babydish/flutter.git](https://github.com/babydish/flutter.git)