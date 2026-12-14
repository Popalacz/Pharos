import 'package:flutter_test/flutter_test.dart';
import 'package:pharos/data/models/remote_settings_model.dart';

void main() {
  const calendarUrl = 'https://calendar.google.com/calendar/embed?src=example';

  Map<String, dynamic> configWithCalendar({required bool enabled, String? url}) => {
        'public_calendar': {
          'enabled': enabled,
          'embed_url': url,
          'title': {'pl': 'Kalendarz wydarzeń', 'en': 'Events calendar'},
        },
      };

  test('calendar is available when the shop enables it and gives an address', () {
    final settings = RemoteSettings.fromJson(configWithCalendar(enabled: true, url: calendarUrl));

    expect(settings.hasPublicCalendar, isTrue);
    expect(settings.publicCalendarEmbedUrl, calendarUrl);
  });

  test('calendar is hidden when the shop disables it', () {
    expect(RemoteSettings.fromJson(configWithCalendar(enabled: false, url: calendarUrl)).hasPublicCalendar, isFalse);
  });

  test('calendar is hidden when the shop gives no address', () {
    expect(RemoteSettings.fromJson(configWithCalendar(enabled: true)).hasPublicCalendar, isFalse);
  });

  test('calendar is hidden when the shop sends no calendar settings', () {
    expect(RemoteSettings.fromJson(const {}).hasPublicCalendar, isFalse);
  });

  test('calendar title follows the language and falls back to Polish', () {
    final settings = RemoteSettings.fromJson(configWithCalendar(enabled: true, url: calendarUrl));

    expect(settings.publicCalendarTitleFor('en'), 'Events calendar');
    expect(settings.publicCalendarTitleFor('pl'), 'Kalendarz wydarzeń');
    expect(settings.publicCalendarTitleFor('de'), 'Kalendarz wydarzeń');
  });
}
