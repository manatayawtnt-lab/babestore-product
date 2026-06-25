BABE STORE - วิธีใช้งานไฟล์เว็บ

ไฟล์ในชุดนี้:
1. index.html = เว็บหน้าร้าน + หลังบ้าน เพิ่มรูปสินค้าไป Supabase
2. supabase-setup.sql = SQL สำหรับสร้างตาราง products และ policy

วิธีทำ:
1. เข้า Supabase > New Project
2. ไป SQL Editor > วางโค้ดจาก supabase-setup.sql > Run
3. ไป Storage > Create bucket ชื่อ products > ติ๊ก Public bucket
4. ไป Project Settings > API
5. คัดลอก Project URL และ anon public key
6. เปิด index.html แล้วแก้ 2 บรรทัดนี้:
   const SUPABASE_URL = 'PASTE_SUPABASE_URL_HERE';
   const SUPABASE_ANON_KEY = 'PASTE_SUPABASE_ANON_KEY_HERE';
7. อัปโหลด index.html ขึ้น GitHub
8. เข้า Vercel > Add New Project > เลือก repo > Deploy

PIN หลังบ้านเริ่มต้น: 1234
LINE URL แก้ได้ในบรรทัด const LINE_URL

หมายเหตุ:
เวอร์ชันนี้เป็น MVP เพื่อให้รันได้เร็วและฟรีก่อน Policy ยังเปิดให้เว็บ static เพิ่ม/แก้/ลบข้อมูลได้ผ่าน anon key จึงควรใช้สำหรับทดลองก่อน หากจะใช้จริงควรเพิ่มระบบ Login admin ด้วย Supabase Auth ภายหลัง
