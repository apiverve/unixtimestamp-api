# Unix Timestamp Converter API - Dart/Flutter Client

Unix Timestamp Converter converts Unix timestamps into formatted dates and parses ISO 8601 strings back into epoch seconds. Responses break down dates into ISO 8601, RFC 2822, simple time strings, individual calendar components like year, month and hour, plus the day of the year. Paid plans add the ISO week, and an IANA timezone to also get the same moment in local time with its UTC offset, abbreviation and daylight saving flag.

[![pub package](https://img.shields.io/pub/v/apiverve_unixtimestamp.svg)](https://pub.dev/packages/apiverve_unixtimestamp)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

This is the Dart/Flutter client for the [Unix Timestamp Converter API](https://apiverve.com/marketplace/unixtimestamp?utm_source=dart&utm_medium=referral&utm_content=readme).

## Installation

Add this to your `pubspec.yaml`:

```yaml
dependencies:
  apiverve_unixtimestamp: ^1.2.7
```

Then run:

```bash
dart pub get
# or for Flutter
flutter pub get
```

## Usage

```dart
import 'package:apiverve_unixtimestamp/apiverve_unixtimestamp.dart';

void main() async {
  final client = UnixtimestampClient('YOUR_API_KEY');

  try {
    final response = await client.execute({
      'timestamp': '1609459200',
      'format': 'seconds',
      'timezone': 'America/New_York'
    });

    print('Status: ${response.status}');
    print('Data: ${response.data}');
  } catch (e) {
    print('Error: $e');
  }
}
```

## Response

```json
{
  "status": "ok",
  "error": null,
  "data": {
    "timestamp": 1609459200,
    "timestamp_format": "seconds",
    "iso_8601": "2021-01-01T00:00:00.000Z",
    "rfc_2822": "Fri, 01 Jan 2021 00:00:00 GMT",
    "date": "1/1/2021",
    "time": "12:00:00 AM",
    "unix_seconds": 1609459200,
    "unix_milliseconds": 1609459200000,
    "year": 2021,
    "month": 1,
    "day": 1,
    "hour": 0,
    "minute": 0,
    "second": 0,
    "day_of_week": "Friday",
    "timezone": "UTC",
    "day_of_year": 1,
    "iso_week": "2020-W53",
    "local": {
      "timezone": "America/New_York",
      "iso_8601": "2020-12-31T19:00:00-05:00",
      "date": "12/31/2020",
      "time": "7:00:00 PM",
      "year": 2020,
      "month": 12,
      "day": 31,
      "hour": 19,
      "minute": 0,
      "second": 0,
      "day_of_week": "Thursday",
      "day_of_year": 366,
      "iso_week": "2020-W53",
      "utc_offset": "-05:00",
      "utc_offset_seconds": -18000,
      "abbreviation": "EST",
      "is_dst": false
    }
  }
}
```

## API Reference

- **API Home:** [Unix Timestamp Converter API](https://apiverve.com/marketplace/unixtimestamp?utm_source=dart&utm_medium=referral&utm_content=readme)
- **Documentation:** [docs.apiverve.com/ref/unixtimestamp](https://docs.apiverve.com/ref/unixtimestamp?utm_source=dart&utm_medium=referral&utm_content=readme)

## Authentication

All requests require an API key. Get yours at [apiverve.com](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme).

## License

MIT License - see [LICENSE](LICENSE) for details.

---

Built with Dart for [APIVerve](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme)
