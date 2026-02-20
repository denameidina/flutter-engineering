import 'package:equatable/equatable.dart';

class AttendanceCheckOutBody extends Equatable {
  const AttendanceCheckOutBody({
    this.rawBody,

    this.latitude,
    this.longitude,
    this.photo,
  });

  final Map<String, dynamic>? rawBody;
  final double? latitude;
  final double? longitude;
  final String? photo;

  Map<String, dynamic> toMap() {
    return {
      if (rawBody?.isNotEmpty ?? false) ...rawBody ?? {},
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      if (photo != null) 'photo': photo,
    };
  }

  @override
  List<Object?> get props => [rawBody, latitude, longitude, photo];
}
