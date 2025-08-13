# 1. เริ่มต้นจาก n8n image (เวอร์ชันนี้ใช้ได้กับ Alpine)
FROM n8nio/n8n:latest

# 2. สลับไปใช้ user root เพื่อติดตั้งโปรแกรม
USER root

# 3. ใช้คำสั่ง apk ของ Alpine เพื่อติดตั้ง ffmpeg
#    --no-cache คือการติดตั้งโดยไม่เก็บไฟล์ชั่วคราว ทำให้ Image เล็ก
RUN apk add --no-cache ffmpeg

# 4. สลับกลับไปใช้ user node เพื่อความปลอดภัย
USER node