import 'package:json_annotation/json_annotation.dart';

part 'pagination_model.g.dart';

@JsonSerializable(
    fieldRename: FieldRename.pascal, checked: false, explicitToJson: true, anyMap: true, genericArgumentFactories: true)
class PaginationModel<T> {
  final int currentPage;

  final int totalCount;

  final int pageSize;

  final List<T> data;

  bool get notLastPage => currentPage < (totalCount / pageSize).ceil();

  PaginationModel(this.currentPage, this.totalCount, this.pageSize, {this.data = const []});

  factory PaginationModel.fromJson(Map<String, dynamic> json, T Function(Object? json) fromJsonT) =>
      _$PaginationModelFromJson(json, fromJsonT);

  Map<String, dynamic> toJson(Object Function(T value) toJsonT) => _$PaginationModelToJson(this, toJsonT);
}
