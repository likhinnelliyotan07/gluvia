import 'package:glcore/glcore.dart';

import '../../domain/entities/cgm_device.dart';

/// Data model for [CgmDevice].
class CgmDeviceModel extends BaseModel<CgmDevice> {
  /// Creates the model.
  const CgmDeviceModel({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    required this.vendorId,
    required this.modelName,
    required this.status,
    this.sensorSerial,
    this.batteryPercent,
  });

  /// Deserializes from JSON.
  factory CgmDeviceModel.fromJson(Map<String, dynamic> json) => CgmDeviceModel(
        id: json['id'] as String,
        createdAt: DateTime.parse(json['created_at'] as String),
        updatedAt: DateTime.parse(json['updated_at'] as String),
        vendorId: json['vendor_id'] as String,
        modelName: json['model_name'] as String,
        status: CgmDeviceStatus.values
                .asNameMap()[json['status'] as String? ?? ''] ??
            CgmDeviceStatus.disconnected,
        sensorSerial: json['sensor_serial'] as String?,
        batteryPercent: json['battery_percent'] as int?,
      );

  /// Wraps the domain entity for persistence.
  factory CgmDeviceModel.fromEntity(CgmDevice entity) => CgmDeviceModel(
        id: entity.id,
        createdAt: entity.createdAt,
        updatedAt: entity.updatedAt,
        vendorId: entity.vendorId,
        modelName: entity.modelName,
        status: entity.status,
        sensorSerial: entity.sensorSerial,
        batteryPercent: entity.batteryPercent,
      );

  /// Unique identifier.
  final String id;

  /// Creation timestamp.
  final DateTime createdAt;

  /// Last update timestamp.
  final DateTime updatedAt;

  /// Vendor identifier.
  final String vendorId;

  /// Device model name.
  final String modelName;

  /// Connection status.
  final CgmDeviceStatus status;

  /// Sensor serial number, when known.
  final String? sensorSerial;

  /// Remaining battery percentage, when known.
  final int? batteryPercent;

  @override
  CgmDevice toEntity() => CgmDevice(
        id: id,
        createdAt: createdAt,
        updatedAt: updatedAt,
        vendorId: vendorId,
        modelName: modelName,
        status: status,
        sensorSerial: sensorSerial,
        batteryPercent: batteryPercent,
      );

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
        'id': id,
        'created_at': createdAt.toIso8601String(),
        'updated_at': updatedAt.toIso8601String(),
        'vendor_id': vendorId,
        'model_name': modelName,
        'status': status.name,
        'sensor_serial': sensorSerial,
        'battery_percent': batteryPercent,
      };

  @override
  List<Object?> get props => [
        id,
        createdAt,
        updatedAt,
        vendorId,
        modelName,
        status,
        sensorSerial,
        batteryPercent,
      ];
}
