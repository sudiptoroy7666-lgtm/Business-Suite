import 'package:freezed_annotation/freezed_annotation.dart';
part 'branch.freezed.dart';
part 'branch.g.dart';
@freezed
class Branch with _$Branch {
  const factory Branch({ required String id, required String name, required String location, required String managerName }) = _Branch;
  factory Branch.fromJson(Map<String, dynamic> json) => _$BranchFromJson(json);
}
