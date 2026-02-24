import 'package:json_annotation/json_annotation.dart';

import 'source.dart';

part 'news_response.g.dart';

@JsonSerializable()
class NewsResponse {
  @JsonKey(name: "status")
  final String? status;
  @JsonKey(name: "sources")
  final List<Source>? sources;

  NewsResponse ({
    this.status,
    this.sources,
  });

  factory NewsResponse.fromJson(Map<String, dynamic> json) {
    return _$NewsResponseFromJson(json);
  }

  Map<String, dynamic> toJson() {
    return _$NewsResponseToJson(this);
  }
}

