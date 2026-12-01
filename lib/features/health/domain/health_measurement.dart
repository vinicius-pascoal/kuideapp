enum HealthMetric { pressure, glucose, weight }

extension HealthMetricLabel on HealthMetric {
  String get label => switch (this) {
        HealthMetric.pressure => 'Pressão',
        HealthMetric.glucose => 'Glicemia',
        HealthMetric.weight => 'Peso',
      };

  String get unit => switch (this) {
        HealthMetric.pressure => 'mmHg',
        HealthMetric.glucose => 'mg/dL',
        HealthMetric.weight => 'kg',
      };

  String get hint => switch (this) {
        HealthMetric.pressure => 'Ex.: 120/80',
        HealthMetric.glucose => 'Ex.: 98',
        HealthMetric.weight => 'Ex.: 72,5',
      };

  /// Faixa aceita, mostrada ao usuário abaixo do campo.
  String get rangeHelp => switch (this) {
        HealthMetric.pressure => 'Máxima 70–250 / mínima 40–150',
        HealthMetric.glucose => 'Entre 20 e 600 mg/dL',
        HealthMetric.weight => 'Entre 20 e 300 kg',
      };
}

/// Validação dos valores de saúde digitados pelo usuário.
abstract final class HealthValidator {
  static const minWeight = 20.0;
  static const maxWeight = 300.0;
  static const minGlucose = 20;
  static const maxGlucose = 600;
  static const minSystolic = 70;
  static const maxSystolic = 250;
  static const minDiastolic = 40;
  static const maxDiastolic = 150;

  static final _pressurePattern = RegExp(r'^(\d{2,3})\s*/\s*(\d{2,3})$');
  static final _integerPattern = RegExp(r'^\d+$');
  static final _decimalPattern = RegExp(r'^\d+([.,]\d{1,2})?$');

  /// Retorna a mensagem de erro, ou `null` se o valor for válido.
  static String? validate(HealthMetric metric, String? raw) {
    final value = raw?.trim() ?? '';
    if (value.isEmpty) return 'Informe o valor medido.';
    return switch (metric) {
      HealthMetric.pressure => _validatePressure(value),
      HealthMetric.glucose => _validateGlucose(value),
      HealthMetric.weight => _validateWeight(value),
    };
  }

  /// Padroniza o valor salvo (ex.: "120 / 80" → "120/80", "72.5" → "72,5").
  static String normalize(HealthMetric metric, String raw) {
    final value = raw.trim();
    return switch (metric) {
      HealthMetric.pressure => value.replaceAll(RegExp(r'\s'), ''),
      HealthMetric.glucose => int.parse(value).toString(),
      HealthMetric.weight => value.replaceAll('.', ','),
    };
  }

  static String? _validatePressure(String value) {
    final match = _pressurePattern.firstMatch(value);
    if (match == null) return 'Use o formato máxima/mínima, ex.: 120/80.';
    final systolic = int.parse(match.group(1)!);
    final diastolic = int.parse(match.group(2)!);
    if (systolic < minSystolic || systolic > maxSystolic) {
      return 'A pressão máxima deve ficar entre $minSystolic e $maxSystolic.';
    }
    if (diastolic < minDiastolic || diastolic > maxDiastolic) {
      return 'A pressão mínima deve ficar entre $minDiastolic e $maxDiastolic.';
    }
    if (systolic <= diastolic) return 'A pressão máxima deve ser maior que a mínima.';
    return null;
  }

  static String? _validateGlucose(String value) {
    if (!_integerPattern.hasMatch(value)) return 'Informe apenas números, ex.: 98.';
    final glucose = int.parse(value);
    if (glucose < minGlucose || glucose > maxGlucose) {
      return 'A glicemia deve ficar entre $minGlucose e $maxGlucose mg/dL.';
    }
    return null;
  }

  static String? _validateWeight(String value) {
    if (!_decimalPattern.hasMatch(value)) return 'Informe um número, ex.: 72,5.';
    final weight = double.parse(value.replaceAll(',', '.'));
    if (weight < minWeight || weight > maxWeight) {
      return 'O peso deve ficar entre ${minWeight.toInt()} e ${maxWeight.toInt()} kg.';
    }
    return null;
  }
}

class HealthMeasurement {
  const HealthMeasurement({
    required this.id,
    required this.metric,
    required this.value,
    required this.recordedAt,
  });

  final String id;
  final HealthMetric metric;
  final String value;
  final DateTime recordedAt;
}
