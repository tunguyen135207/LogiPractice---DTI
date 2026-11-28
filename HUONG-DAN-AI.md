# LogiPractice AI – Groq + Supabase

1. Chạy `ai-quota.sql` trong Supabase SQL Editor (không cần chạy lại supabase-setup.sql).
2. Trong Edge Functions → Deploy a new function → Via Editor, đặt tên chính xác `logipractice-ai`. Thay toàn bộ index.ts bằng nội dung `logipractice-ai.ts`, rồi deploy. Secret `GROQ_API_KEY` phải được tạo trước. Không đưa khóa Groq lên GitHub.
3. Nếu dashboard kiểm tra JWT cũ trả 401 dù đã đăng nhập, vào Details của function, tắt Verify JWT (legacy) và lưu. Function tự kiểm tra JWT người dùng với Supabase Auth trước khi gọi Groq; không xóa bước xác thực trong code.
4. Chỉ upload `index.html` vào đúng thư mục GitHub Pages hiện tại. Đợi Pages deploy, Ctrl+F5 rồi đăng nhập.
5. Thử trợ lý AI và câu tự luận 3, 9, 12 trong case TechViet. Điểm /10 là đánh giá tham khảo, giữ riêng điểm trắc nghiệm. Kết quả AI tự luận tồn tại trong phiên thực hành hiện tại (không lưu vào cơ sở dữ liệu). Khách vẫn có thể đọc đáp án tham khảo; cần tài khoản để dùng AI.

Mặc định: GPT-OSS-120B, mỗi tài khoản 20 câu chat và 10 lần chấm/ngày, toàn website 100 lượt/ngày theo UTC. Lượt đã gọi Groq lỗi vẫn tính vào hạn mức. Hạn mức Groq theo token có thể hết sớm hơn. SQL chỉ cho service_role gọi hàm hạn mức. Người dùng không cần nhập API key.

Kiểm thử: kiểm tra cú pháp JavaScript, TypeScript, luồng backend giả lập và Chromium với API giả lập. Chưa chạy thật trên tài khoản Supabase/Groq của nhóm; cần xác nhận sau khi deploy.
