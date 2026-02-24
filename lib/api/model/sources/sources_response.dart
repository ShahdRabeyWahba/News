import 'package:json_annotation/json_annotation.dart';
import 'source.dart';

part 'sources_response.g.dart';

@JsonSerializable()
class SourcesResponse {
  @JsonKey(name: "status")
  final String? status;
  @JsonKey(name: "sources")
  final List<Source>? sources;

  SourcesResponse ({
    this.status,
    this.sources,
  });

  factory SourcesResponse.fromJson(Map<String, dynamic> json) {
    return _$SourcesResponseFromJson(json);
  }

  Map<String, dynamic> toJson() {
    return _$SourcesResponseToJson(this);
  }
}


