part of 'profile_cubit.dart';

class ProfileStateCubit extends Equatable {
  const ProfileStateCubit({this.profile});

  final ProfileEntity? profile;

  ProfileStateCubit copyWith({ProfileEntity? profile}) {
    return ProfileStateCubit(profile: profile ?? this.profile);
  }

  @override
  List<Object?> get props => [profile];
}
