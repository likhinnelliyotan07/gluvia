import 'package:equatable/equatable.dart';

/// Generic API envelope DTO shared by features.
class ApiResponseDto<T> extends Equatable {
  /// Creates a response DTO.
  const ApiResponseDto({
    required this.success,
    this.data,
    this.message,
  });

  /// Deserializes an envelope, delegating payload parsing to [parseData].
  factory ApiResponseDto.fromJson(
    Map<String, dynamic> json,
    T Function(dynamic data)? parseData,
  ) =>
      ApiResponseDto<T>(
        success: json['success'] as bool? ?? false,
        data: parseData?.call(json['data']),
        message: json['message'] as String?,
      );

  /// Whether the server reports success.
  final bool success;

  /// Parsed payload.
  final T? data;

  /// Optional server message.
  final String? message;

  @override
  List<Object?> get props => [success, data, message];
}
