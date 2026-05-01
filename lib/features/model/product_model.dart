class ProductModel {
  String? status;
  List<Data>? data;

  ProductModel({this.status, this.data});

  ProductModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  int? id;
  String? img;
  String? productCode;
  String? productName;
  String? qty;
  String? totalPrice;
  String? unitPrice;

  Data({
    this.id,
    this.img,
    this.productCode,
    this.productName,
    this.qty,
    this.totalPrice,
    this.unitPrice,
  });

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    img = json['Img'];
    productCode = json['ProductCode'];
    productName = json['ProductName'];
    qty = json['Qty'];
    totalPrice = json['TotalPrice'];
    unitPrice = json['UnitPrice'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['Img'] = this.img;
    data['ProductCode'] = this.productCode;
    data['ProductName'] = this.productName;
    data['Qty'] = this.qty;
    data['TotalPrice'] = this.totalPrice;
    data['UnitPrice'] = this.unitPrice;
    return data;
  }
}
