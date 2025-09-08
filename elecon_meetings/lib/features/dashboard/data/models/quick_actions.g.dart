// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quick_actions.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$QuickActionItemImpl _$$QuickActionItemImplFromJson(
        Map<String, dynamic> json) =>
    _$QuickActionItemImpl(
      id: json['id'] as String,
      title: json['title'] as String,
      icon: json['icon'] as String,
      route: json['route'] as String,
      isEnabled: json['isEnabled'] as bool? ?? false,
      description: json['description'] as String?,
      badgeCount: (json['badgeCount'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$QuickActionItemImplToJson(
        _$QuickActionItemImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'icon': instance.icon,
      'route': instance.route,
      'isEnabled': instance.isEnabled,
      'description': instance.description,
      'badgeCount': instance.badgeCount,
    };
