aws_region    = "ap-southeast-1"
project_name  = "nodejs-quiz-app"
instance_type = "t2.micro"

# TODO: แก้เป็นชื่อ EC2 Key Pair ที่มีอยู่จริงใน AWS
key_name = "my-terraform-key"

# TODO: แก้เป็น URL ของ repo ที่ fork มาแล้วของตัวเอง
github_repo = "https://github.com/YOUR_GITHUB_USERNAME/YOUR_FORKED_REPO.git"

# TODO: แก้เป็นชื่อโฟลเดอร์จริงหลัง clone
# ปกติจะตรงกับชื่อ repo
app_dir_name = "YOUR_FORKED_REPO"

# TODO: ถ้าโปรเจกต์เป็น Express ปกติ ใช้แบบนี้ได้เลย
build_command = "echo no build step"

# TODO: ถ้า package.json มี start script ใช้ npm start
# ถ้าไม่มี อาจเปลี่ยนเป็น node server.js หรือ node app.js
start_command = "npm start"

# TODO: ปกติ NodeJS มักใช้ 3000
# ถ้า repo ใช้ port อื่น เช่น 5000 ให้เปลี่ยนตรงนี้
app_port = 3000

node_version = "20"