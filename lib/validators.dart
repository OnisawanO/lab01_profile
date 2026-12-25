import 'config.dart';

/// TODO(P2): title is required and at least [minTitle] characters after trim.
/// Return an error message, or null when the value is valid.
String? validateTitle(String? v) {
  final title = v?.trim() ?? '';
  if (title.isEmpty) return 'กรุณากรอกชื่อหนังสือ';
  if (title.length < minTitle) return 'ชื่อต้องมีอย่างน้อย $minTitle ตัวอักษร';
  return null;
}

/// TODO(P2): pages is a whole number from 1 to [maxPages].
String? validatePages(String? v) {
  final pages = int.tryParse(v?.trim() ?? '');
  if (pages == null || pages < 1 || pages > maxPages) {
    return 'กรอกจำนวนเต็มระหว่าง 1 ถึง $maxPages';
  }
  return null;
}

// Used so the import is not reported as unused before you write the code.
String limitsText() => 'ชื่อ ≥ $minTitle ตัวอักษร · 1–$maxPages หน้า';
