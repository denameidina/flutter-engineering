import 'package:equatable/equatable.dart';

class ProfileBody extends Equatable {
  const ProfileBody({this.rawBody});

  final Map<String, dynamic>? rawBody;

  Map<String, dynamic> toMap() {
    return {if (rawBody?.isNotEmpty ?? false) ...rawBody ?? {}};
  }

  @override
  List<Object?> get props => [rawBody];
}
