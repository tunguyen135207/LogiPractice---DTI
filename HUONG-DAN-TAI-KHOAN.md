# LogiPractice — hệ thống tài khoản Supabase

## 1. Cài đặt bảng dữ liệu (bắt buộc)
1. Mở dự án Supabase đã tạo, chọn SQL Editor (biểu tượng `>_` bên trái).
2. Chọn New query. Mở file `supabase-setup.sql` bằng VS Code hoặc Notepad, sao chép toàn bộ nội dung vào SQL Editor.
3. Bấm Run. Khi thấy Success, kiểm tra Table Editor có `lp_profiles` và `lp_progress`.
4. Không cần đổi Project URL hoặc publishable key trong HTML. Chỉ dùng publishable key ở frontend, không đưa secret/service role key vào GitHub.

SQL bật RLS cho cả hai bảng: khách không truy cập được, mỗi người đăng nhập chỉ đọc/tạo/sửa dòng của chính mình. Điểm học tập là dữ liệu tự luyện do phía trình duyệt ghi, không dùng làm chứng nhận chống gian lận.

## 2. Thiết lập Authentication
- Vào Authentication → Providers (hoặc Sign In / Providers) → Email: bật Email provider và cho phép đăng ký tài khoản mới. Giữ Confirm email bật khi triển khai thật.
- Authentication → URL Configuration: Site URL là địa chỉ website thực tế, ví dụ `https://TEN-GITHUB.github.io/LogiPractice/` (thay đúng địa chỉ của bạn).
- Redirect URLs: thêm địa chỉ chính xác mà bạn mở, gồm URL trang chủ và URL có `?lp_reset=1`. Ví dụ `https://TEN-GITHUB.github.io/LogiPractice/`, `https://TEN-GITHUB.github.io/LogiPractice/?lp_reset=1`. Nếu mở `index.html` trực tiếp qua HTTP, thêm cả phiên bản `/index.html` và `/index.html?lp_reset=1`.
- Để thử với VS Code Live Server, thêm `http://127.0.0.1:5500/index.html` và `http://127.0.0.1:5500/index.html?lp_reset=1` (đổi cổng/đường dẫn theo URL thật).

## 3. Email xác nhận và khôi phục mật khẩu
Dịch vụ email mặc định của Supabase chỉ gửi tới thành viên được phép trong tổ chức dự án, giới hạn rất thấp. Muốn người dùng bất kỳ đăng ký và nhận email xác nhận/quên mật khẩu, thiết lập SMTP riêng tại Authentication → Email / SMTP Settings. Xem https://supabase.com/docs/guides/auth/auth-smtp. Nếu chỉ demo nội bộ, có thể tạm tắt Confirm email để đăng ký không cần email; khi đó email chưa được xác minh và quên mật khẩu vẫn cần SMTP. Bật lại khi triển khai thật.

## 4. Chạy website
- Giải nén ZIP, mở thư mục bằng VS Code, cài Live Server nếu chưa có, nhấn chuột phải `index.html` → Open with Live Server. Không mở bằng file:// khi đăng ký/khôi phục mật khẩu.
- Hoặc đưa `index.html` lên GitHub Pages như bản trước. SQL chỉ chạy trong Supabase, không cần tải lên GitHub. Trợ lý AI vẫn dùng máy chủ Node riêng nếu đã cấu hình.
- Nhấn Đăng nhập ở thanh điều hướng, chọn Tạo tài khoản. Nếu bật xác nhận email, mở liên kết trong hộp thư. Sau khi đăng nhập, nhấn avatar để mở hồ sơ, chỉnh sửa và đăng xuất.
- Tiến độ khách được lưu riêng; không tự chuyển vào tài khoản mới. Tiến độ tài khoản được tải khi đăng nhập và ghi lên Supabase khi hoàn thành bài/case. Không làm đồng thời trên nhiều thiết bị vì dữ liệu tiến độ dùng bản ghi theo tài khoản (lần lưu sau có thể ghi đè lần lưu trước). Nếu mạng lỗi, bản lưu chờ trên thiết bị và nút Đồng bộ lại trong Hồ sơ hỗ trợ thử lại.

## 5. Phạm vi kiểm thử
Đã kiểm tra giao diện với Chromium và mô phỏng Supabase: đăng ký, đăng nhập, sửa hồ sơ, ghi tiến độ, đăng xuất, chuyển tài khoản và tải lại dữ liệu. Chưa thực hiện thao tác trên dự án Supabase thật, cần chạy SQL và cấu hình email/redirect trước khi kiểm thử end-to-end. Website cần Internet để tải SDK Supabase. Không đổi nội dung giáo trình, mô phỏng, thực hành hoặc máy chủ trợ lý AI.
