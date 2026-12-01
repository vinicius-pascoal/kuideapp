import 'package:flutter/material.dart';

/// Formata um horário sempre como `HH:mm` (24h), independente do locale do
/// aparelho. Evita textos como "8:00 PM", que não podem ser lidos de volta.
String formatHourMinute(TimeOfDay time) =>
    '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}';

/// Lê um horário `HH:mm`. Retorna [fallback] se o texto for inválido.
TimeOfDay parseHourMinute(String value, {TimeOfDay fallback = const TimeOfDay(hour: 8, minute: 0)}) {
  final match = RegExp(r'^(\d{1,2}):(\d{2})').firstMatch(value.trim());
  if (match == null) return fallback;
  final hour = int.parse(match.group(1)!);
  final minute = int.parse(match.group(2)!);
  if (hour > 23 || minute > 59) return fallback;
  return TimeOfDay(hour: hour, minute: minute);
}

/// Primeira letra de um nome, em maiúscula. Usa [fallback] se o nome for vazio.
String initialOf(String name, {String fallback = '?'}) {
  final trimmed = name.trim();
  return trimmed.isEmpty ? fallback : trimmed.substring(0, 1).toUpperCase();
}
