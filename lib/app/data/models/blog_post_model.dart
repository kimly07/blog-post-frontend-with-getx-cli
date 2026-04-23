class BlogPostModel {
  String? status;
  List<Data>? data;

  BlogPostModel({this.status, this.data});

  BlogPostModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  int? id;
  String? title;
  String? body;
  String? imageUrl;
  String? createdAt;
  String? updatedAt;

  Data({
    this.id,
    this.title,
    this.body,
    this.imageUrl,
    this.createdAt,
    this.updatedAt,
  });


  String get fullImageUrl {
    if (imageUrl?.isEmpty ?? true) {
      return "https://via.placeholder.com/150";
    }

    String baseUrl = "http://10.0.2.2:8000/storage/";

    return "$baseUrl$imageUrl";
  }
  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    body = json['body'];
    imageUrl = json['image_url'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['title'] = title;
    data['body'] = body;
    data['image_url'] = imageUrl;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}
