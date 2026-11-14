// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserModelImpl _$$UserModelImplFromJson(Map<String, dynamic> json) =>
    _$UserModelImpl(
      id: (json['id'] as num?)?.toInt(),
      name: json['name'] as String?,
      email: json['email'] as String?,
      emailVerifiedAt: json['email_verified_at'] == null
          ? null
          : DateTime.parse(json['email_verified_at'] as String),
      plan: (json['plan'] as num?)?.toInt(),
      planExpireDate: json['plan_expire_date'] == null
          ? null
          : DateTime.parse(json['plan_expire_date'] as String),
      requestedPlan: (json['requested_plan'] as num?)?.toInt(),
      trialPlan: (json['trial_plan'] as num?)?.toInt(),
      trialExpireDate: json['trial_expire_date'] == null
          ? null
          : DateTime.parse(json['trial_expire_date'] as String),
      type: json['type'] as String?,
      storageLimit: (json['storage_limit'] as num?)?.toDouble(),
      avatar: json['avatar'] as String?,
      messengerColor: json['messenger_color'] as String?,
      lang: json['lang'] as String?,
      defaultPipeline: (json['default_pipeline'] as num?)?.toInt(),
      activeStatus: (json['active_status'] as num?)?.toInt(),
      deleteStatus: (json['delete_status'] as num?)?.toInt(),
      mode: json['mode'] as String?,
      darkMode: (json['dark_mode'] as num?)?.toInt(),
      isDisable: (json['is_disable'] as num?)?.toInt(),
      isEnableLogin: (json['is_enable_login'] as num?)?.toInt(),
      isActive: (json['is_active'] as num?)?.toInt(),
      referralCode: (json['referral_code'] as num?)?.toInt(),
      usedReferralCode: (json['used_referral_code'] as num?)?.toInt(),
      commissionAmount: (json['commission_amount'] as num?)?.toInt(),
      lastLoginAt: json['last_login_at'] == null
          ? null
          : DateTime.parse(json['last_login_at'] as String),
      createdBy: (json['created_by'] as num?)?.toInt(),
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
      isEmailVerified: (json['is_email_verified'] as num?)?.toInt(),
      profile: json['profile'] as String?,
    );

Map<String, dynamic> _$$UserModelImplToJson(_$UserModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'email': instance.email,
      'email_verified_at': instance.emailVerifiedAt?.toIso8601String(),
      'plan': instance.plan,
      'plan_expire_date': instance.planExpireDate?.toIso8601String(),
      'requested_plan': instance.requestedPlan,
      'trial_plan': instance.trialPlan,
      'trial_expire_date': instance.trialExpireDate?.toIso8601String(),
      'type': instance.type,
      'storage_limit': instance.storageLimit,
      'avatar': instance.avatar,
      'messenger_color': instance.messengerColor,
      'lang': instance.lang,
      'default_pipeline': instance.defaultPipeline,
      'active_status': instance.activeStatus,
      'delete_status': instance.deleteStatus,
      'mode': instance.mode,
      'dark_mode': instance.darkMode,
      'is_disable': instance.isDisable,
      'is_enable_login': instance.isEnableLogin,
      'is_active': instance.isActive,
      'referral_code': instance.referralCode,
      'used_referral_code': instance.usedReferralCode,
      'commission_amount': instance.commissionAmount,
      'last_login_at': instance.lastLoginAt?.toIso8601String(),
      'created_by': instance.createdBy,
      'created_at': instance.createdAt?.toIso8601String(),
      'updated_at': instance.updatedAt?.toIso8601String(),
      'is_email_verified': instance.isEmailVerified,
      'profile': instance.profile,
    };
