/// Response models for the Unix Timestamp Converter API.

/// API Response wrapper.
class UnixtimestampResponse {
  final String status;
  final dynamic error;
  final UnixtimestampData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  UnixtimestampResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory UnixtimestampResponse.fromJson(Map<String, dynamic> json) => UnixtimestampResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? UnixtimestampData.fromJson(json['data']) : null,
    premium: json['premium'] != null ? PremiumInfo.fromJson(json['premium']) : null,
  );

  Map<String, dynamic> toJson() => {
    'status': status,
    if (error != null) 'error': error,
    if (data != null) 'data': data,
    if (premium != null) 'premium': premium!.toJson(),
  };
}

/// Describes fields the current plan does not unlock. Locked fields arrive as null
/// in [data], and [lockedFields] names them (nested ones use dot paths).
class PremiumInfo {
  final String? message;
  final String? upgradeUrl;
  final List<String>? lockedFields;

  PremiumInfo({this.message, this.upgradeUrl, this.lockedFields});

  factory PremiumInfo.fromJson(Map<String, dynamic> json) => PremiumInfo(
    message: json['message'] as String?,
    upgradeUrl: json['upgrade_url'] as String?,
    lockedFields: (json['locked_fields'] as List?)?.map((e) => e.toString()).toList(),
  );

  Map<String, dynamic> toJson() => {
    if (message != null) 'message': message,
    if (upgradeUrl != null) 'upgrade_url': upgradeUrl,
    if (lockedFields != null) 'locked_fields': lockedFields,
  };
}

/// Response data for the Unix Timestamp Converter API.

class UnixtimestampData {
  num? timestamp;
  String? timestampFormat;
  String? iso_8601;
  String? rfc_2822;
  String? date;
  String? time;
  num? unixSeconds;
  num? unixMilliseconds;
  num? year;
  num? month;
  num? day;
  num? hour;
  num? minute;
  num? second;
  String? dayOfWeek;
  String? timezone;
  num? dayOfYear;
  String? isoWeek;
  UnixtimestampDataLocal? local;

  UnixtimestampData({
    this.timestamp,
    this.timestampFormat,
    this.iso_8601,
    this.rfc_2822,
    this.date,
    this.time,
    this.unixSeconds,
    this.unixMilliseconds,
    this.year,
    this.month,
    this.day,
    this.hour,
    this.minute,
    this.second,
    this.dayOfWeek,
    this.timezone,
    this.dayOfYear,
    this.isoWeek,
    this.local,
  });

  factory UnixtimestampData.fromJson(Map<String, dynamic> json) => UnixtimestampData(
      timestamp: json['timestamp'],
      timestampFormat: json['timestamp_format'],
      iso_8601: json['iso_8601'],
      rfc_2822: json['rfc_2822'],
      date: json['date'],
      time: json['time'],
      unixSeconds: json['unix_seconds'],
      unixMilliseconds: json['unix_milliseconds'],
      year: json['year'],
      month: json['month'],
      day: json['day'],
      hour: json['hour'],
      minute: json['minute'],
      second: json['second'],
      dayOfWeek: json['day_of_week'],
      timezone: json['timezone'],
      dayOfYear: json['day_of_year'],
      isoWeek: json['iso_week'],
      local: json['local'] != null ? UnixtimestampDataLocal.fromJson(json['local']) : null,
    );
}

class UnixtimestampDataLocal {
  String? timezone;
  String? iso_8601;
  String? date;
  String? time;
  num? year;
  num? month;
  num? day;
  num? hour;
  num? minute;
  num? second;
  String? dayOfWeek;
  num? dayOfYear;
  String? isoWeek;
  String? utcOffset;
  num? utcOffsetSeconds;
  String? abbreviation;
  bool? isDst;

  UnixtimestampDataLocal({
    this.timezone,
    this.iso_8601,
    this.date,
    this.time,
    this.year,
    this.month,
    this.day,
    this.hour,
    this.minute,
    this.second,
    this.dayOfWeek,
    this.dayOfYear,
    this.isoWeek,
    this.utcOffset,
    this.utcOffsetSeconds,
    this.abbreviation,
    this.isDst,
  });

  factory UnixtimestampDataLocal.fromJson(Map<String, dynamic> json) => UnixtimestampDataLocal(
      timezone: json['timezone'],
      iso_8601: json['iso_8601'],
      date: json['date'],
      time: json['time'],
      year: json['year'],
      month: json['month'],
      day: json['day'],
      hour: json['hour'],
      minute: json['minute'],
      second: json['second'],
      dayOfWeek: json['day_of_week'],
      dayOfYear: json['day_of_year'],
      isoWeek: json['iso_week'],
      utcOffset: json['utc_offset'],
      utcOffsetSeconds: json['utc_offset_seconds'],
      abbreviation: json['abbreviation'],
      isDst: json['is_dst'],
    );
}

class UnixtimestampRequest {
  String timestamp;
  String? format;
  String? timezone;

  UnixtimestampRequest({
    required this.timestamp,
    this.format,
    this.timezone,
  });

  Map<String, dynamic> toJson() => {
      'timestamp': timestamp,
      if (format != null) 'format': format,
      if (timezone != null) 'timezone': timezone,
    };
}
