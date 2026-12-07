import 'package:study_library/core/utils/firestore_parse.dart';

class SectionModel {
  final String id;
  final String libraryId;
  final String name;
  final int rows;
  final int cols;
  final int color;
  final int order;
  final bool isActive;
  final String? notes;
  final String sectionType; // 'normal', 'window', 'ac', 'premium'
  final String? genderRestriction; // 'any', 'male', 'female'
  final String? floor; // e.g. 'Ground Floor', '1st Floor'
  final List<String> amenities; // ['ac', 'power', 'wifi']
  final bool inheritLibraryAmenities;
  final int? totalSeats;
  final double priceModifier;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;

  SectionModel({
    required this.id,
    required this.libraryId,
    required this.name,
    required this.rows,
    required this.cols,
    required this.color,
    required this.order,
    required this.isActive,
    this.notes,
    this.sectionType = 'normal',
    this.genderRestriction = 'any',
    this.floor,
    this.amenities = const [],
    this.inheritLibraryAmenities = true,
    this.totalSeats,
    this.priceModifier = 0.0,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
  });

  int get capacity => (totalSeats != null && totalSeats! > 0) ? totalSeats! : (rows * cols);

  factory SectionModel.fromJson(Map<String, dynamic> json) {
    return SectionModel(
      id: FirestoreParse.str(json['id']),
      libraryId: FirestoreParse.str(json['libraryId']),
      name: FirestoreParse.str(json['name']),
      rows: FirestoreParse.intVal(json['rows'], 1),
      cols: FirestoreParse.intVal(json['cols'], 1),
      color: FirestoreParse.intVal(json['color'], 0xFF5D4037),
      order: FirestoreParse.intVal(json['order']),
      isActive: FirestoreParse.boolVal(json['isActive'], true),
      notes: FirestoreParse.nullableStr(json['notes']),
      sectionType: FirestoreParse.str(json['sectionType'], 'normal'),
      genderRestriction: FirestoreParse.str(json['genderRestriction'], 'any'),
      floor: FirestoreParse.nullableStr(json['floor']),
      amenities: FirestoreParse.stringList(json['amenities']),
      inheritLibraryAmenities: FirestoreParse.boolVal(json['inheritLibraryAmenities'], true),
      totalSeats: FirestoreParse.nullableInt(json['totalSeats'] ?? json['seatCount'] ?? json['capacity']),
      priceModifier: FirestoreParse.doubleVal(json['priceModifier']),
      createdAt: FirestoreParse.date(json['createdAt']) ?? DateTime.now(),
      updatedAt: FirestoreParse.date(json['updatedAt']) ?? DateTime.now(),
      deletedAt: FirestoreParse.date(json['deletedAt']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'libraryId': libraryId,
      'name': name,
      'rows': rows,
      'cols': cols,
      'color': color,
      'order': order,
      'isActive': isActive,
      'notes': notes,
      'sectionType': sectionType,
      'genderRestriction': genderRestriction,
      if (floor != null) 'floor': floor,
      'amenities': amenities,
      'inheritLibraryAmenities': inheritLibraryAmenities,
      if (totalSeats != null) 'totalSeats': totalSeats,
      if (priceModifier != 0) 'priceModifier': priceModifier,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      if (deletedAt != null) 'deletedAt': deletedAt!.toIso8601String(),
    };
  }

  SectionModel copyWith({
    String? id,
    String? libraryId,
    String? name,
    int? rows,
    int? cols,
    int? color,
    int? order,
    bool? isActive,
    String? notes,
    String? sectionType,
    String? genderRestriction,
    String? floor,
    List<String>? amenities,
    bool? inheritLibraryAmenities,
    int? totalSeats,
    double? priceModifier,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? deletedAt,
  }) {
    return SectionModel(
      id: id ?? this.id,
      libraryId: libraryId ?? this.libraryId,
      name: name ?? this.name,
      rows: rows ?? this.rows,
      cols: cols ?? this.cols,
      color: color ?? this.color,
      order: order ?? this.order,
      isActive: isActive ?? this.isActive,
      notes: notes ?? this.notes,
      sectionType: sectionType ?? this.sectionType,
      genderRestriction: genderRestriction ?? this.genderRestriction,
      floor: floor ?? this.floor,
      amenities: amenities ?? this.amenities,
      inheritLibraryAmenities: inheritLibraryAmenities ?? this.inheritLibraryAmenities,
      totalSeats: totalSeats ?? this.totalSeats,
      priceModifier: priceModifier ?? this.priceModifier,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
    );
  }
}
