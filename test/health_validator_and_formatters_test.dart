import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kuideapp/features/health/domain/health_measurement.dart';
import 'package:kuideapp/shared/utils/formatters.dart';

void main() {
  group('HealthValidator', () {
    test('recusa valores apontados na avaliação de usabilidade', () {
      expect(HealthValidator.validate(HealthMetric.weight, '1000'), isNotNull);
      expect(HealthValidator.validate(HealthMetric.pressure, '10'), isNotNull);
      expect(HealthValidator.validate(HealthMetric.glucose, '1000'), isNotNull);
    });

    test('aceita valores plausíveis', () {
      expect(HealthValidator.validate(HealthMetric.weight, '72,5'), isNull);
      expect(HealthValidator.validate(HealthMetric.weight, '72.5'), isNull);
      expect(HealthValidator.validate(HealthMetric.pressure, '120/80'), isNull);
      expect(HealthValidator.validate(HealthMetric.pressure, '120 / 80'), isNull);
      expect(HealthValidator.validate(HealthMetric.glucose, '98'), isNull);
    });

    test('recusa vazio, formato inválido e máxima menor que mínima', () {
      expect(HealthValidator.validate(HealthMetric.weight, ''), isNotNull);
      expect(HealthValidator.validate(HealthMetric.weight, '10'), isNotNull);
      expect(HealthValidator.validate(HealthMetric.glucose, '9,5'), isNotNull);
      expect(HealthValidator.validate(HealthMetric.pressure, '80/120'), isNotNull);
      expect(HealthValidator.validate(HealthMetric.pressure, '120/'), isNotNull);
    });

    test('normaliza o valor salvo', () {
      expect(HealthValidator.normalize(HealthMetric.pressure, '120 / 80'), '120/80');
      expect(HealthValidator.normalize(HealthMetric.weight, '72.5'), '72,5');
      expect(HealthValidator.normalize(HealthMetric.glucose, '098'), '98');
    });
  });

  group('formatters', () {
    test('formatHourMinute usa sempre HH:mm', () {
      expect(formatHourMinute(const TimeOfDay(hour: 20, minute: 5)), '20:05');
      expect(formatHourMinute(const TimeOfDay(hour: 8, minute: 0)), '08:00');
    });

    test('parseHourMinute não quebra com texto em formato 12h', () {
      expect(parseHourMinute('08:30'), const TimeOfDay(hour: 8, minute: 30));
      expect(parseHourMinute('8:00 PM'), const TimeOfDay(hour: 8, minute: 0));
      expect(parseHourMinute('abc'), const TimeOfDay(hour: 8, minute: 0));
    });

    test('initialOf trata nome vazio', () {
      expect(initialOf('maria'), 'M');
      expect(initialOf('   '), '?');
    });
  });
}
