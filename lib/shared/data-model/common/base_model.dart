abstract class ResourceDto extends Dto {
  final String id;

  ResourceDto({required this.id});
}

abstract class Dto {
  Map<String, dynamic> toJson();
}
