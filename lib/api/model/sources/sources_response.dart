import 'package:json_annotation/json_annotation.dart';
import 'source.dart';

part 'sources_response.g.dart';

@JsonSerializable()
class Sources_Response {
  @JsonKey(name: "status")
  final String? status;
  @JsonKey(name: "sources")
  final List<Source>? sources;

  Sources_Response ({
    this.status,
    this.sources,
  });

  factory Sources_Response.fromJson(Map<String, dynamic> json) {
    return _$Sources_ResponseFromJson(json);
  }

  Map<String, dynamic> toJson() {
    return _$Sources_ResponseToJson(this);
  }
}


