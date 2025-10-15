import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter/material.dart';

part 'project.freezed.dart';

@freezed
class Project with _$Project {
  const factory Project({
    required String id,
    required String ownerUid,
    required String name,
    @Default(Colors.blue) Color color,
    @Default(false) bool archived,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _Project;
}
