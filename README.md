# Tìm hiểu các hệ CSDL NoSQL (Chương 24 – Fundamentals of Database Systems, 7th ed.)

**Môn học:** CƠ SỞ DỮ LIỆU | **Giảng viên:** NGUYỄN THỊ TUYẾT HẢI | **Nhóm:** 

## Thành viên
| Họ tên | MSSV | Phần phụ trách |
|---|---|---|
| Vũ Phương Anh | N25DCAT100 | Chương 1, 2, 4, kết luận |
| Cao Vương Nhã Vy | N25DCAT062 | Chương 3, Demo MongoDB |
| Thái Mỹ Quyên (Nhóm trưởng) | N25DCAT100 | Chương 5, 6, 7, Demo Neo4j |

## Nội dung
- `bao-cao/`: báo cáo (Word và PDF)
- `demo/`: mã và lệnh demo (MongoDB, Neo4j)
- `anh-demo/`: ảnh chụp màn hình kết quả demo
```text
nosql-chuong24/
├── README.md                 # giới thiệu đề tài, cách chạy demo
├── bao-cao/                  # file Word, PDF
├── slides/                   # slide thuyết trình
├── demo/
│   ├── docker-compose.yml
│   ├── mongodb/              # demo1.js, demo2.md
│   └── neo4j/                # demo3.cypher
└── anh-demo/                 # ảnh chụp màn hình kết quả demo
```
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

