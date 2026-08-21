import 'package:json_annotation/json_annotation.dart';

part 'banner_response.g.dart';

@JsonSerializable()
class BannersResponse {
  @JsonKey(name: "banners")
  final List<Banners>? banners;

  BannersResponse ({
    this.banners,
  });

  factory BannersResponse.fromJson(Map<String, dynamic> json) {
    return _$BannersResponseFromJson(json);
  }

  Map<String, dynamic> toJson() {
    return _$BannersResponseToJson(this);
  }
}

@JsonSerializable()
class Banners {
  @JsonKey(name: "image")
  final String? image;
  @JsonKey(name: "title")
  final String? title;
  @JsonKey(name: "categoryName")
  final String? categoryName;
  @JsonKey(name: "alignment")
  final String? alignment;
  @JsonKey(name: "buttonBackGroundColor")
  final int? buttonBackGroundColor;
  @JsonKey(name: "buttonForGroundColor")
  final int? buttonForGroundColor;

  Banners ({
    this.image,
    this.title,
    this.categoryName,
    this.alignment,
    this.buttonBackGroundColor,
    this.buttonForGroundColor,
  });

  factory Banners.fromJson(Map<String, dynamic> json) {
    return _$BannersFromJson(json);
  }

  Map<String, dynamic> toJson() {
    return _$BannersToJson(this);
  }
}


