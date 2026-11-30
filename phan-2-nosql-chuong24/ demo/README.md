# PHẦN 2 Tìm hiểu các hệ CSDL NoSQL (Chương 24 – Fundamentals of Database Systems, 7th ed.)

**Phụ trách** Thái Mỹ Quyên 

## Nội dung
- `bao-cao/`: báo cáo (Word và PDF)
- `slides/`: slides thuyết trình
- `demo/`: mã và lệnh demo (MongoDB, Neo4j)
- `anh-demo/`: ảnh chụp màn hình kết quả demo

## Cách chạy demo
Yêu cầu: Docker Desktop.

1. `cd demo`
2. `docker compose up -d`
3. Thực hiện lần lượt:
   - Demo 1 (MongoDB CRUD): xem `demo/mongodb/demo1.js`
   - Demo 2 (replica set, CAP): xem `demo/mongodb/demo2.md`
   - Demo 3 (Neo4j): xem `demo/neo4j/demo3.cypher`, mở `http://localhost:7474`
     (tài khoản `neo4j` / mật khẩu `demo12345`)

## Công nghệ
MongoDB 7, Neo4j 5, Docker
