# Demo 2: Kiem chung Dinh ly CAP (CP) tren MongoDB Replica Set
1. Dung 2 node Secondary:
   docker stop mongo2 mongo3
2. Thu ghi du lieu tren mongo1 (bi giang cap xuong Secondary):
   docker exec -it mongo1 mongosh
   use shop;
   db.orders.insertOne({ _id: 1004, user: "dung", items: [] });
   // Ket qua: MongoServerError[NotWritablePrimary]: not primary
3. Khoi phuc cum:
   docker start mongo2 mongo3
