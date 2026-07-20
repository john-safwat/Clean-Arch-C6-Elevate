class BaseResponse<T> {
  String? message;
  int? code;
  T? data;

  BaseResponse(this.message, this.code, this.data);

  factory BaseResponse.fromJson(
    Map<String, dynamic> json,
    T Function(dynamic json) fromJsonT,
  ) {
    return BaseResponse(
      json["message"] as String?,
      json["code"] as int?,
      json["data"] != null ? fromJsonT(json["data"]) : null,
    );
  }
}
