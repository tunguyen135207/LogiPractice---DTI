# Máy chủ chat LogiPractice (ChatGPT)

1. Cài Node.js 20.6 trở lên.
2. Sao chép `.env.example` thành `.env`, điền `OPENAI_API_KEY` (và `OPENAI_MODEL` nếu muốn đổi model).
3. Chạy `npm start` trong thư mục này -> máy chủ chạy tại http://localhost:3000
4. Mở `index.html`, hỏi thử trong khung "Trợ lý LogiPractice".

Khi đưa website lên mạng: triển khai thư mục này lên một dịch vụ chạy Node, rồi sửa `CHAT_CONFIG.endpoint`
trong `index.html` thành địa chỉ đó và đặt `ALLOWED_ORIGIN` thành địa chỉ website của bạn.
Không bao giờ đặt API key vào `index.html`.
