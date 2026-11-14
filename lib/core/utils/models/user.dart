import 'package:freezed_annotation/freezed_annotation.dart';

part 'user.freezed.dart';
part 'user.g.dart';

@freezed
class UserModel with _$UserModel {
  const UserModel._();

  const factory UserModel({
    int? id,

    String? name,

    String? email,

    @JsonKey(name: 'email_verified_at') DateTime? emailVerifiedAt,

    int? plan,

    @JsonKey(name: 'plan_expire_date') DateTime? planExpireDate,

    @JsonKey(name: 'requested_plan') int? requestedPlan,

    @JsonKey(name: 'trial_plan') int? trialPlan,

    @JsonKey(name: 'trial_expire_date') DateTime? trialExpireDate,

    String? type,

    @JsonKey(name: 'storage_limit') double? storageLimit,

    String? avatar,

    @JsonKey(name: 'messenger_color') String? messengerColor,

    String? lang,

    @JsonKey(name: 'default_pipeline') int? defaultPipeline,

    @JsonKey(name: 'active_status') int? activeStatus,

    @JsonKey(name: 'delete_status') int? deleteStatus,

    String? mode,

    @JsonKey(name: 'dark_mode') int? darkMode,

    @JsonKey(name: 'is_disable') int? isDisable,

    @JsonKey(name: 'is_enable_login') int? isEnableLogin,

    @JsonKey(name: 'is_active') int? isActive,

    @JsonKey(name: 'referral_code') int? referralCode,

    @JsonKey(name: 'used_referral_code') int? usedReferralCode,

    @JsonKey(name: 'commission_amount') int? commissionAmount,

    @JsonKey(name: 'last_login_at') DateTime? lastLoginAt,

    @JsonKey(name: 'created_by') int? createdBy,

    @JsonKey(name: 'created_at') DateTime? createdAt,

    @JsonKey(name: 'updated_at') DateTime? updatedAt,

    @JsonKey(name: 'is_email_verified') int? isEmailVerified,

    String? profile,
  }) = _UserModel;

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);

  @override
  // TODO: implement activeStatus
  int? get activeStatus => throw UnimplementedError();

  @override
  // TODO: implement avatar
  String? get avatar => throw UnimplementedError();

  @override
  // TODO: implement commissionAmount
  int? get commissionAmount => throw UnimplementedError();

  @override
  // TODO: implement createdAt
  DateTime? get createdAt => throw UnimplementedError();

  @override
  // TODO: implement createdBy
  int? get createdBy => throw UnimplementedError();

  @override
  // TODO: implement darkMode
  int? get darkMode => throw UnimplementedError();

  @override
  // TODO: implement defaultPipeline
  int? get defaultPipeline => throw UnimplementedError();

  @override
  // TODO: implement deleteStatus
  int? get deleteStatus => throw UnimplementedError();

  @override
  // TODO: implement email
  String? get email => throw UnimplementedError();

  @override
  // TODO: implement emailVerifiedAt
  DateTime? get emailVerifiedAt => throw UnimplementedError();

  @override
  // TODO: implement id
  int? get id => throw UnimplementedError();

  @override
  // TODO: implement isActive
  int? get isActive => throw UnimplementedError();

  @override
  // TODO: implement isDisable
  int? get isDisable => throw UnimplementedError();

  @override
  // TODO: implement isEmailVerified
  int? get isEmailVerified => throw UnimplementedError();

  @override
  // TODO: implement isEnableLogin
  int? get isEnableLogin => throw UnimplementedError();

  @override
  // TODO: implement lang
  String? get lang => throw UnimplementedError();

  @override
  // TODO: implement lastLoginAt
  DateTime? get lastLoginAt => throw UnimplementedError();

  @override
  // TODO: implement messengerColor
  String? get messengerColor => throw UnimplementedError();

  @override
  // TODO: implement mode
  String? get mode => throw UnimplementedError();

  @override
  // TODO: implement name
  String? get name => throw UnimplementedError();

  @override
  // TODO: implement plan
  int? get plan => throw UnimplementedError();

  @override
  // TODO: implement planExpireDate
  DateTime? get planExpireDate => throw UnimplementedError();

  @override
  // TODO: implement profile
  String? get profile => throw UnimplementedError();

  @override
  // TODO: implement referralCode
  int? get referralCode => throw UnimplementedError();

  @override
  // TODO: implement requestedPlan
  int? get requestedPlan => throw UnimplementedError();

  @override
  // TODO: implement storageLimit
  double? get storageLimit => throw UnimplementedError();

  @override
  Map<String, dynamic> toJson() {
    // TODO: implement toJson
    throw UnimplementedError();
  }

  @override
  // TODO: implement trialExpireDate
  DateTime? get trialExpireDate => throw UnimplementedError();

  @override
  // TODO: implement trialPlan
  int? get trialPlan => throw UnimplementedError();

  @override
  // TODO: implement type
  String? get type => throw UnimplementedError();

  @override
  // TODO: implement updatedAt
  DateTime? get updatedAt => throw UnimplementedError();

  @override
  // TODO: implement usedReferralCode
  int? get usedReferralCode => throw UnimplementedError();
}
