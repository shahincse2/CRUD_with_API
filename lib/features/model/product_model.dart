class ProductModel {
  String? status;
  List<Data>? data;

  ProductModel({this.status, this.data});

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      status: json['status'],
      data: json['data'] != null
          ? List<Data>.from(json['data'].map((x) => Data.fromJson(x)))
          : [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "status": status,
      "data": data?.map((x) => x.toJson()).toList(),
    };
  }
}
class Data {
  int? id;
  String? img;
  String? productCode;
  String? productName;

  int? qty;
  int? unitPrice;
  int? totalPrice;

  Data({
    this.id,
    this.img,
    this.productCode,
    this.productName,
    required this.qty,
    required this.unitPrice,
    required this.totalPrice,
  });

  factory Data.fromJson(Map<String, dynamic> json) {
    int qty = int.tryParse(json['Qty'].toString()) ?? 0;
    int unitPrice = int.tryParse(json['UnitPrice'].toString()) ?? 0;

    return Data(
      id: json['id'],
      productName: json['ProductName'],
      productCode: json['ProductCode'],
      img: json['Img'],
      qty: qty,
      unitPrice: unitPrice,
      totalPrice: int.tryParse(json['TotalPrice'].toString()) ??
          (qty * unitPrice),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "Img": img,
      "ProductCode": productCode,
      "ProductName": productName,
      "Qty": qty,
      "UnitPrice": unitPrice,
      "TotalPrice": totalPrice,
    };
  }
}