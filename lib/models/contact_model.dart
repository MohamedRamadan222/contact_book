import 'dart:typed_data';

import 'package:hive/hive.dart';

part 'contact_model.g.dart';

@HiveType(typeId: 0)
class ContactModel extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String name;

  @HiveField(2)
  final String phoneNumber;

  @HiveField(3)
  final Uint8List? imageBytes;

  ContactModel({
    required this.id,
    required this.name,
    required this.phoneNumber,
    this.imageBytes,
  });
}
