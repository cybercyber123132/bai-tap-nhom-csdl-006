rs.initiate({
  _id: "rs0",
  members: [
    { _id: 0, host: "mongo1:27017", priority: 2 },
    { _id: 1, host: "mongo2:27017", priority: 1 },
{ _id: 2, host: "mongo3:27017", priority: 1 }
]
});
use shop;
db.orders.insertMany([
  { _id: 1001, user: "an", items: [{ sku: "P1", qty: 2, price: 150000 }], status: "PAID" },
  { _id: 1002, user: "binh", items: [{ sku: "P2", qty: 1, price: 320000 }], status: "PENDING" }
]);
db.orders.find({ status: "PAID" });
db.orders.updateOne({ _id: 1002 }, { $set: { status: "PAID" } });
db.orders.deleteOne({ _id: 1001 });
