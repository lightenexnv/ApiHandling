class PostsModel {
  late num _userId;
  late num _id;
  late String _title;
  late String _body;

  PostsModel({
    required num userId,
    required num id,
    required String title,
    required String body,
  }) {
    _userId = userId;
    _id = id;
    _title = title;
    _body = body;
  }

  PostsModel.fromJson(dynamic json) {
    _userId = json['userId'];
    _id = json['id'];
    _title = json['title'];
    _body = json['body'];
  }

  PostsModel copyWith({
    num? userId,
    num? id,
    String? title,
    String? body,
  }) =>
      PostsModel(
        userId: userId ?? _userId,
        id: id ?? _id,
        title: title ?? _title,
        body: body ?? _body,
      );

  num get userId => _userId;
  num get id => _id;
  String get title => _title;
  String get body => _body;

  Map<String, dynamic> toJson() {
    return {
      'userId': _userId,
      'id': _id,
      'title': _title,
      'body': _body,
    };
  }
}
