// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

UserModel _$UserModelFromJson(Map<String, dynamic> json) {
  return _UserModel.fromJson(json);
}

/// @nodoc
mixin _$UserModel {
  int? get id => throw _privateConstructorUsedError;
  String? get name => throw _privateConstructorUsedError;
  String? get email => throw _privateConstructorUsedError;
  @JsonKey(name: 'email_verified_at')
  DateTime? get emailVerifiedAt => throw _privateConstructorUsedError;
  int? get plan => throw _privateConstructorUsedError;
  @JsonKey(name: 'plan_expire_date')
  DateTime? get planExpireDate => throw _privateConstructorUsedError;
  @JsonKey(name: 'requested_plan')
  int? get requestedPlan => throw _privateConstructorUsedError;
  @JsonKey(name: 'trial_plan')
  int? get trialPlan => throw _privateConstructorUsedError;
  @JsonKey(name: 'trial_expire_date')
  DateTime? get trialExpireDate => throw _privateConstructorUsedError;
  String? get type => throw _privateConstructorUsedError;
  @JsonKey(name: 'storage_limit')
  double? get storageLimit => throw _privateConstructorUsedError;
  String? get avatar => throw _privateConstructorUsedError;
  @JsonKey(name: 'messenger_color')
  String? get messengerColor => throw _privateConstructorUsedError;
  String? get lang => throw _privateConstructorUsedError;
  @JsonKey(name: 'default_pipeline')
  int? get defaultPipeline => throw _privateConstructorUsedError;
  @JsonKey(name: 'active_status')
  int? get activeStatus => throw _privateConstructorUsedError;
  @JsonKey(name: 'delete_status')
  int? get deleteStatus => throw _privateConstructorUsedError;
  String? get mode => throw _privateConstructorUsedError;
  @JsonKey(name: 'dark_mode')
  int? get darkMode => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_disable')
  int? get isDisable => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_enable_login')
  int? get isEnableLogin => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_active')
  int? get isActive => throw _privateConstructorUsedError;
  @JsonKey(name: 'referral_code')
  int? get referralCode => throw _privateConstructorUsedError;
  @JsonKey(name: 'used_referral_code')
  int? get usedReferralCode => throw _privateConstructorUsedError;
  @JsonKey(name: 'commission_amount')
  int? get commissionAmount => throw _privateConstructorUsedError;
  @JsonKey(name: 'last_login_at')
  DateTime? get lastLoginAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_by')
  int? get createdBy => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'updated_at')
  DateTime? get updatedAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_email_verified')
  int? get isEmailVerified => throw _privateConstructorUsedError;
  String? get profile => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $UserModelCopyWith<UserModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserModelCopyWith<$Res> {
  factory $UserModelCopyWith(UserModel value, $Res Function(UserModel) then) =
      _$UserModelCopyWithImpl<$Res, UserModel>;
  @useResult
  $Res call(
      {int? id,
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
      String? profile});
}

/// @nodoc
class _$UserModelCopyWithImpl<$Res, $Val extends UserModel>
    implements $UserModelCopyWith<$Res> {
  _$UserModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? name = freezed,
    Object? email = freezed,
    Object? emailVerifiedAt = freezed,
    Object? plan = freezed,
    Object? planExpireDate = freezed,
    Object? requestedPlan = freezed,
    Object? trialPlan = freezed,
    Object? trialExpireDate = freezed,
    Object? type = freezed,
    Object? storageLimit = freezed,
    Object? avatar = freezed,
    Object? messengerColor = freezed,
    Object? lang = freezed,
    Object? defaultPipeline = freezed,
    Object? activeStatus = freezed,
    Object? deleteStatus = freezed,
    Object? mode = freezed,
    Object? darkMode = freezed,
    Object? isDisable = freezed,
    Object? isEnableLogin = freezed,
    Object? isActive = freezed,
    Object? referralCode = freezed,
    Object? usedReferralCode = freezed,
    Object? commissionAmount = freezed,
    Object? lastLoginAt = freezed,
    Object? createdBy = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? isEmailVerified = freezed,
    Object? profile = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      email: freezed == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String?,
      emailVerifiedAt: freezed == emailVerifiedAt
          ? _value.emailVerifiedAt
          : emailVerifiedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      plan: freezed == plan
          ? _value.plan
          : plan // ignore: cast_nullable_to_non_nullable
              as int?,
      planExpireDate: freezed == planExpireDate
          ? _value.planExpireDate
          : planExpireDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      requestedPlan: freezed == requestedPlan
          ? _value.requestedPlan
          : requestedPlan // ignore: cast_nullable_to_non_nullable
              as int?,
      trialPlan: freezed == trialPlan
          ? _value.trialPlan
          : trialPlan // ignore: cast_nullable_to_non_nullable
              as int?,
      trialExpireDate: freezed == trialExpireDate
          ? _value.trialExpireDate
          : trialExpireDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      type: freezed == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String?,
      storageLimit: freezed == storageLimit
          ? _value.storageLimit
          : storageLimit // ignore: cast_nullable_to_non_nullable
              as double?,
      avatar: freezed == avatar
          ? _value.avatar
          : avatar // ignore: cast_nullable_to_non_nullable
              as String?,
      messengerColor: freezed == messengerColor
          ? _value.messengerColor
          : messengerColor // ignore: cast_nullable_to_non_nullable
              as String?,
      lang: freezed == lang
          ? _value.lang
          : lang // ignore: cast_nullable_to_non_nullable
              as String?,
      defaultPipeline: freezed == defaultPipeline
          ? _value.defaultPipeline
          : defaultPipeline // ignore: cast_nullable_to_non_nullable
              as int?,
      activeStatus: freezed == activeStatus
          ? _value.activeStatus
          : activeStatus // ignore: cast_nullable_to_non_nullable
              as int?,
      deleteStatus: freezed == deleteStatus
          ? _value.deleteStatus
          : deleteStatus // ignore: cast_nullable_to_non_nullable
              as int?,
      mode: freezed == mode
          ? _value.mode
          : mode // ignore: cast_nullable_to_non_nullable
              as String?,
      darkMode: freezed == darkMode
          ? _value.darkMode
          : darkMode // ignore: cast_nullable_to_non_nullable
              as int?,
      isDisable: freezed == isDisable
          ? _value.isDisable
          : isDisable // ignore: cast_nullable_to_non_nullable
              as int?,
      isEnableLogin: freezed == isEnableLogin
          ? _value.isEnableLogin
          : isEnableLogin // ignore: cast_nullable_to_non_nullable
              as int?,
      isActive: freezed == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as int?,
      referralCode: freezed == referralCode
          ? _value.referralCode
          : referralCode // ignore: cast_nullable_to_non_nullable
              as int?,
      usedReferralCode: freezed == usedReferralCode
          ? _value.usedReferralCode
          : usedReferralCode // ignore: cast_nullable_to_non_nullable
              as int?,
      commissionAmount: freezed == commissionAmount
          ? _value.commissionAmount
          : commissionAmount // ignore: cast_nullable_to_non_nullable
              as int?,
      lastLoginAt: freezed == lastLoginAt
          ? _value.lastLoginAt
          : lastLoginAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      createdBy: freezed == createdBy
          ? _value.createdBy
          : createdBy // ignore: cast_nullable_to_non_nullable
              as int?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      isEmailVerified: freezed == isEmailVerified
          ? _value.isEmailVerified
          : isEmailVerified // ignore: cast_nullable_to_non_nullable
              as int?,
      profile: freezed == profile
          ? _value.profile
          : profile // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UserModelImplCopyWith<$Res>
    implements $UserModelCopyWith<$Res> {
  factory _$$UserModelImplCopyWith(
          _$UserModelImpl value, $Res Function(_$UserModelImpl) then) =
      __$$UserModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int? id,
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
      String? profile});
}

/// @nodoc
class __$$UserModelImplCopyWithImpl<$Res>
    extends _$UserModelCopyWithImpl<$Res, _$UserModelImpl>
    implements _$$UserModelImplCopyWith<$Res> {
  __$$UserModelImplCopyWithImpl(
      _$UserModelImpl _value, $Res Function(_$UserModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? name = freezed,
    Object? email = freezed,
    Object? emailVerifiedAt = freezed,
    Object? plan = freezed,
    Object? planExpireDate = freezed,
    Object? requestedPlan = freezed,
    Object? trialPlan = freezed,
    Object? trialExpireDate = freezed,
    Object? type = freezed,
    Object? storageLimit = freezed,
    Object? avatar = freezed,
    Object? messengerColor = freezed,
    Object? lang = freezed,
    Object? defaultPipeline = freezed,
    Object? activeStatus = freezed,
    Object? deleteStatus = freezed,
    Object? mode = freezed,
    Object? darkMode = freezed,
    Object? isDisable = freezed,
    Object? isEnableLogin = freezed,
    Object? isActive = freezed,
    Object? referralCode = freezed,
    Object? usedReferralCode = freezed,
    Object? commissionAmount = freezed,
    Object? lastLoginAt = freezed,
    Object? createdBy = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? isEmailVerified = freezed,
    Object? profile = freezed,
  }) {
    return _then(_$UserModelImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      email: freezed == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String?,
      emailVerifiedAt: freezed == emailVerifiedAt
          ? _value.emailVerifiedAt
          : emailVerifiedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      plan: freezed == plan
          ? _value.plan
          : plan // ignore: cast_nullable_to_non_nullable
              as int?,
      planExpireDate: freezed == planExpireDate
          ? _value.planExpireDate
          : planExpireDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      requestedPlan: freezed == requestedPlan
          ? _value.requestedPlan
          : requestedPlan // ignore: cast_nullable_to_non_nullable
              as int?,
      trialPlan: freezed == trialPlan
          ? _value.trialPlan
          : trialPlan // ignore: cast_nullable_to_non_nullable
              as int?,
      trialExpireDate: freezed == trialExpireDate
          ? _value.trialExpireDate
          : trialExpireDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      type: freezed == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String?,
      storageLimit: freezed == storageLimit
          ? _value.storageLimit
          : storageLimit // ignore: cast_nullable_to_non_nullable
              as double?,
      avatar: freezed == avatar
          ? _value.avatar
          : avatar // ignore: cast_nullable_to_non_nullable
              as String?,
      messengerColor: freezed == messengerColor
          ? _value.messengerColor
          : messengerColor // ignore: cast_nullable_to_non_nullable
              as String?,
      lang: freezed == lang
          ? _value.lang
          : lang // ignore: cast_nullable_to_non_nullable
              as String?,
      defaultPipeline: freezed == defaultPipeline
          ? _value.defaultPipeline
          : defaultPipeline // ignore: cast_nullable_to_non_nullable
              as int?,
      activeStatus: freezed == activeStatus
          ? _value.activeStatus
          : activeStatus // ignore: cast_nullable_to_non_nullable
              as int?,
      deleteStatus: freezed == deleteStatus
          ? _value.deleteStatus
          : deleteStatus // ignore: cast_nullable_to_non_nullable
              as int?,
      mode: freezed == mode
          ? _value.mode
          : mode // ignore: cast_nullable_to_non_nullable
              as String?,
      darkMode: freezed == darkMode
          ? _value.darkMode
          : darkMode // ignore: cast_nullable_to_non_nullable
              as int?,
      isDisable: freezed == isDisable
          ? _value.isDisable
          : isDisable // ignore: cast_nullable_to_non_nullable
              as int?,
      isEnableLogin: freezed == isEnableLogin
          ? _value.isEnableLogin
          : isEnableLogin // ignore: cast_nullable_to_non_nullable
              as int?,
      isActive: freezed == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as int?,
      referralCode: freezed == referralCode
          ? _value.referralCode
          : referralCode // ignore: cast_nullable_to_non_nullable
              as int?,
      usedReferralCode: freezed == usedReferralCode
          ? _value.usedReferralCode
          : usedReferralCode // ignore: cast_nullable_to_non_nullable
              as int?,
      commissionAmount: freezed == commissionAmount
          ? _value.commissionAmount
          : commissionAmount // ignore: cast_nullable_to_non_nullable
              as int?,
      lastLoginAt: freezed == lastLoginAt
          ? _value.lastLoginAt
          : lastLoginAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      createdBy: freezed == createdBy
          ? _value.createdBy
          : createdBy // ignore: cast_nullable_to_non_nullable
              as int?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      isEmailVerified: freezed == isEmailVerified
          ? _value.isEmailVerified
          : isEmailVerified // ignore: cast_nullable_to_non_nullable
              as int?,
      profile: freezed == profile
          ? _value.profile
          : profile // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UserModelImpl extends _UserModel {
  const _$UserModelImpl(
      {this.id,
      this.name,
      this.email,
      @JsonKey(name: 'email_verified_at') this.emailVerifiedAt,
      this.plan,
      @JsonKey(name: 'plan_expire_date') this.planExpireDate,
      @JsonKey(name: 'requested_plan') this.requestedPlan,
      @JsonKey(name: 'trial_plan') this.trialPlan,
      @JsonKey(name: 'trial_expire_date') this.trialExpireDate,
      this.type,
      @JsonKey(name: 'storage_limit') this.storageLimit,
      this.avatar,
      @JsonKey(name: 'messenger_color') this.messengerColor,
      this.lang,
      @JsonKey(name: 'default_pipeline') this.defaultPipeline,
      @JsonKey(name: 'active_status') this.activeStatus,
      @JsonKey(name: 'delete_status') this.deleteStatus,
      this.mode,
      @JsonKey(name: 'dark_mode') this.darkMode,
      @JsonKey(name: 'is_disable') this.isDisable,
      @JsonKey(name: 'is_enable_login') this.isEnableLogin,
      @JsonKey(name: 'is_active') this.isActive,
      @JsonKey(name: 'referral_code') this.referralCode,
      @JsonKey(name: 'used_referral_code') this.usedReferralCode,
      @JsonKey(name: 'commission_amount') this.commissionAmount,
      @JsonKey(name: 'last_login_at') this.lastLoginAt,
      @JsonKey(name: 'created_by') this.createdBy,
      @JsonKey(name: 'created_at') this.createdAt,
      @JsonKey(name: 'updated_at') this.updatedAt,
      @JsonKey(name: 'is_email_verified') this.isEmailVerified,
      this.profile})
      : super._();

  factory _$UserModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserModelImplFromJson(json);

  @override
  final int? id;
  @override
  final String? name;
  @override
  final String? email;
  @override
  @JsonKey(name: 'email_verified_at')
  final DateTime? emailVerifiedAt;
  @override
  final int? plan;
  @override
  @JsonKey(name: 'plan_expire_date')
  final DateTime? planExpireDate;
  @override
  @JsonKey(name: 'requested_plan')
  final int? requestedPlan;
  @override
  @JsonKey(name: 'trial_plan')
  final int? trialPlan;
  @override
  @JsonKey(name: 'trial_expire_date')
  final DateTime? trialExpireDate;
  @override
  final String? type;
  @override
  @JsonKey(name: 'storage_limit')
  final double? storageLimit;
  @override
  final String? avatar;
  @override
  @JsonKey(name: 'messenger_color')
  final String? messengerColor;
  @override
  final String? lang;
  @override
  @JsonKey(name: 'default_pipeline')
  final int? defaultPipeline;
  @override
  @JsonKey(name: 'active_status')
  final int? activeStatus;
  @override
  @JsonKey(name: 'delete_status')
  final int? deleteStatus;
  @override
  final String? mode;
  @override
  @JsonKey(name: 'dark_mode')
  final int? darkMode;
  @override
  @JsonKey(name: 'is_disable')
  final int? isDisable;
  @override
  @JsonKey(name: 'is_enable_login')
  final int? isEnableLogin;
  @override
  @JsonKey(name: 'is_active')
  final int? isActive;
  @override
  @JsonKey(name: 'referral_code')
  final int? referralCode;
  @override
  @JsonKey(name: 'used_referral_code')
  final int? usedReferralCode;
  @override
  @JsonKey(name: 'commission_amount')
  final int? commissionAmount;
  @override
  @JsonKey(name: 'last_login_at')
  final DateTime? lastLoginAt;
  @override
  @JsonKey(name: 'created_by')
  final int? createdBy;
  @override
  @JsonKey(name: 'created_at')
  final DateTime? createdAt;
  @override
  @JsonKey(name: 'updated_at')
  final DateTime? updatedAt;
  @override
  @JsonKey(name: 'is_email_verified')
  final int? isEmailVerified;
  @override
  final String? profile;

  @override
  String toString() {
    return 'UserModel(id: $id, name: $name, email: $email, emailVerifiedAt: $emailVerifiedAt, plan: $plan, planExpireDate: $planExpireDate, requestedPlan: $requestedPlan, trialPlan: $trialPlan, trialExpireDate: $trialExpireDate, type: $type, storageLimit: $storageLimit, avatar: $avatar, messengerColor: $messengerColor, lang: $lang, defaultPipeline: $defaultPipeline, activeStatus: $activeStatus, deleteStatus: $deleteStatus, mode: $mode, darkMode: $darkMode, isDisable: $isDisable, isEnableLogin: $isEnableLogin, isActive: $isActive, referralCode: $referralCode, usedReferralCode: $usedReferralCode, commissionAmount: $commissionAmount, lastLoginAt: $lastLoginAt, createdBy: $createdBy, createdAt: $createdAt, updatedAt: $updatedAt, isEmailVerified: $isEmailVerified, profile: $profile)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.emailVerifiedAt, emailVerifiedAt) ||
                other.emailVerifiedAt == emailVerifiedAt) &&
            (identical(other.plan, plan) || other.plan == plan) &&
            (identical(other.planExpireDate, planExpireDate) ||
                other.planExpireDate == planExpireDate) &&
            (identical(other.requestedPlan, requestedPlan) ||
                other.requestedPlan == requestedPlan) &&
            (identical(other.trialPlan, trialPlan) ||
                other.trialPlan == trialPlan) &&
            (identical(other.trialExpireDate, trialExpireDate) ||
                other.trialExpireDate == trialExpireDate) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.storageLimit, storageLimit) ||
                other.storageLimit == storageLimit) &&
            (identical(other.avatar, avatar) || other.avatar == avatar) &&
            (identical(other.messengerColor, messengerColor) ||
                other.messengerColor == messengerColor) &&
            (identical(other.lang, lang) || other.lang == lang) &&
            (identical(other.defaultPipeline, defaultPipeline) ||
                other.defaultPipeline == defaultPipeline) &&
            (identical(other.activeStatus, activeStatus) ||
                other.activeStatus == activeStatus) &&
            (identical(other.deleteStatus, deleteStatus) ||
                other.deleteStatus == deleteStatus) &&
            (identical(other.mode, mode) || other.mode == mode) &&
            (identical(other.darkMode, darkMode) ||
                other.darkMode == darkMode) &&
            (identical(other.isDisable, isDisable) ||
                other.isDisable == isDisable) &&
            (identical(other.isEnableLogin, isEnableLogin) ||
                other.isEnableLogin == isEnableLogin) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.referralCode, referralCode) ||
                other.referralCode == referralCode) &&
            (identical(other.usedReferralCode, usedReferralCode) ||
                other.usedReferralCode == usedReferralCode) &&
            (identical(other.commissionAmount, commissionAmount) ||
                other.commissionAmount == commissionAmount) &&
            (identical(other.lastLoginAt, lastLoginAt) ||
                other.lastLoginAt == lastLoginAt) &&
            (identical(other.createdBy, createdBy) ||
                other.createdBy == createdBy) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.isEmailVerified, isEmailVerified) ||
                other.isEmailVerified == isEmailVerified) &&
            (identical(other.profile, profile) || other.profile == profile));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        name,
        email,
        emailVerifiedAt,
        plan,
        planExpireDate,
        requestedPlan,
        trialPlan,
        trialExpireDate,
        type,
        storageLimit,
        avatar,
        messengerColor,
        lang,
        defaultPipeline,
        activeStatus,
        deleteStatus,
        mode,
        darkMode,
        isDisable,
        isEnableLogin,
        isActive,
        referralCode,
        usedReferralCode,
        commissionAmount,
        lastLoginAt,
        createdBy,
        createdAt,
        updatedAt,
        isEmailVerified,
        profile
      ]);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$UserModelImplCopyWith<_$UserModelImpl> get copyWith =>
      __$$UserModelImplCopyWithImpl<_$UserModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserModelImplToJson(
      this,
    );
  }
}

abstract class _UserModel extends UserModel {
  const factory _UserModel(
      {final int? id,
      final String? name,
      final String? email,
      @JsonKey(name: 'email_verified_at') final DateTime? emailVerifiedAt,
      final int? plan,
      @JsonKey(name: 'plan_expire_date') final DateTime? planExpireDate,
      @JsonKey(name: 'requested_plan') final int? requestedPlan,
      @JsonKey(name: 'trial_plan') final int? trialPlan,
      @JsonKey(name: 'trial_expire_date') final DateTime? trialExpireDate,
      final String? type,
      @JsonKey(name: 'storage_limit') final double? storageLimit,
      final String? avatar,
      @JsonKey(name: 'messenger_color') final String? messengerColor,
      final String? lang,
      @JsonKey(name: 'default_pipeline') final int? defaultPipeline,
      @JsonKey(name: 'active_status') final int? activeStatus,
      @JsonKey(name: 'delete_status') final int? deleteStatus,
      final String? mode,
      @JsonKey(name: 'dark_mode') final int? darkMode,
      @JsonKey(name: 'is_disable') final int? isDisable,
      @JsonKey(name: 'is_enable_login') final int? isEnableLogin,
      @JsonKey(name: 'is_active') final int? isActive,
      @JsonKey(name: 'referral_code') final int? referralCode,
      @JsonKey(name: 'used_referral_code') final int? usedReferralCode,
      @JsonKey(name: 'commission_amount') final int? commissionAmount,
      @JsonKey(name: 'last_login_at') final DateTime? lastLoginAt,
      @JsonKey(name: 'created_by') final int? createdBy,
      @JsonKey(name: 'created_at') final DateTime? createdAt,
      @JsonKey(name: 'updated_at') final DateTime? updatedAt,
      @JsonKey(name: 'is_email_verified') final int? isEmailVerified,
      final String? profile}) = _$UserModelImpl;
  const _UserModel._() : super._();

  factory _UserModel.fromJson(Map<String, dynamic> json) =
      _$UserModelImpl.fromJson;

  @override
  int? get id;
  @override
  String? get name;
  @override
  String? get email;
  @override
  @JsonKey(name: 'email_verified_at')
  DateTime? get emailVerifiedAt;
  @override
  int? get plan;
  @override
  @JsonKey(name: 'plan_expire_date')
  DateTime? get planExpireDate;
  @override
  @JsonKey(name: 'requested_plan')
  int? get requestedPlan;
  @override
  @JsonKey(name: 'trial_plan')
  int? get trialPlan;
  @override
  @JsonKey(name: 'trial_expire_date')
  DateTime? get trialExpireDate;
  @override
  String? get type;
  @override
  @JsonKey(name: 'storage_limit')
  double? get storageLimit;
  @override
  String? get avatar;
  @override
  @JsonKey(name: 'messenger_color')
  String? get messengerColor;
  @override
  String? get lang;
  @override
  @JsonKey(name: 'default_pipeline')
  int? get defaultPipeline;
  @override
  @JsonKey(name: 'active_status')
  int? get activeStatus;
  @override
  @JsonKey(name: 'delete_status')
  int? get deleteStatus;
  @override
  String? get mode;
  @override
  @JsonKey(name: 'dark_mode')
  int? get darkMode;
  @override
  @JsonKey(name: 'is_disable')
  int? get isDisable;
  @override
  @JsonKey(name: 'is_enable_login')
  int? get isEnableLogin;
  @override
  @JsonKey(name: 'is_active')
  int? get isActive;
  @override
  @JsonKey(name: 'referral_code')
  int? get referralCode;
  @override
  @JsonKey(name: 'used_referral_code')
  int? get usedReferralCode;
  @override
  @JsonKey(name: 'commission_amount')
  int? get commissionAmount;
  @override
  @JsonKey(name: 'last_login_at')
  DateTime? get lastLoginAt;
  @override
  @JsonKey(name: 'created_by')
  int? get createdBy;
  @override
  @JsonKey(name: 'created_at')
  DateTime? get createdAt;
  @override
  @JsonKey(name: 'updated_at')
  DateTime? get updatedAt;
  @override
  @JsonKey(name: 'is_email_verified')
  int? get isEmailVerified;
  @override
  String? get profile;
  @override
  @JsonKey(ignore: true)
  _$$UserModelImplCopyWith<_$UserModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
