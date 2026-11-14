import 'package:json_annotation/json_annotation.dart';

import 'models.dart';

part 'base_model.g.dart';

@JsonSerializable(genericArgumentFactories: true, explicitToJson: true)
class BaseModel<T> {
  BaseModel({
    required this.result,
    this.totalCount,
    this.message,
    this.error,
    this.status,
    this.meta,
  });
  @JsonKey(name: "data")
  final T? result;
  final MetaList? meta;

  final bool? status;
  final String? message;
  final int? totalCount;
  final ErrorModel? error;
  factory BaseModel.fromJson(
    Map<String, dynamic> json,
    T Function(dynamic itemJson) fromJsonT,
  ) {
    dynamic dataPart = json['data'];

    if (dataPart != null && dataPart is Map && dataPart.containsKey('data')) {
      json['meta'] = dataPart['meta'] ?? json['meta'];
      json['data'] = dataPart['data'];
    }

    if (json['message'] == null && json['error'] != null) {
      json['message'] = json['error']['message'];
    }
    if (json['data'] == null) {
      json = {
        'data': json,
        'message': json['message'],
        'status': json['status'],
      };
    }

    if (json['data'] == null && json['status'] == true) {
      json['data'] = <String, dynamic>{};
    }

    return _$BaseModelFromJson(json, fromJsonT);
  }
  // factory BaseModel.fromJson(Map<String, dynamic> json,T Function(dynamic itemJson) fromJsonT) {

  //   if(json['data']['data']!=null){
  //     if(!(json['data']['data'] is List)){
  //       json['meta']=json['data']['meta']??json['meta'];
  //     }
  //     json['data']=json['data']['data'];

  //   }
  //   if(!(json['data'] is List)){

  //     json['message']=json['message']??json['error']?['message'];
  //   }

  //   if(json['data']==null){
  //     json={'data':json,'message':json['message'],'status':json['status']};

  //   }

  //   return _$BaseModelFromJson(json,fromJsonT);
  // }
  Map<String, dynamic> toJson(Object Function(T value) toJsonT) {
    final Map<String, dynamic> json = _$BaseModelToJson(this, toJsonT);
    return json;
  }
}

//@JsonSerializable(explicitToJson: true)
class BaseModels {
  List list;

  factory BaseModels.fromJson(json, Function(dynamic itemJson) fromJsonT) {
    return _$BaseModelsFromJson(json, fromJsonT);
  }

  Map<String, dynamic> toJson() => _$BaseModelsToJson(this);

  BaseModels({required this.list});
}

BaseModels _$BaseModelsFromJson(json, fromJsonT) => BaseModels(
  list: (json as List).map((e) {
    return fromJsonT(e as Map<String, dynamic>);
  }).toList(),
);
Map<String, dynamic> _$BaseModelsToJson(BaseModels instance) =>
    <String, dynamic>{'list': instance.list.map((e) => e.toJson()).toList()};
