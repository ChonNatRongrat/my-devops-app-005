# 1. ใช้ Nginx Base Image เวอร์ชัน Alpine (ขนาดเล็ก ประสิทธิภาพสูง)
FROM nginx:alpine

# 2. คัดลอกไฟล์หน้าเว็บ (index.html และ style.css) เข้าไปใน Web Root ของ Nginx
COPY index.html /usr/share/nginx/html/index.html
COPY style.css /usr/share/nginx/html/style.css

# 3. กำหนดให้ Container เปิด Port 80
EXPOSE 80

# 4. รัน Nginx ใน Foreground mode
CMD ["nginx", "-g", "daemon off;"]