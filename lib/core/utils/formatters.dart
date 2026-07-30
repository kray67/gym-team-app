import 'package:flutter/services.dart';

/// Formats a duration in seconds as MM:SS or H:MM:SS.
/// Returns '--' if [secs] is null.
String formatDuration(int? secs) {
  if (secs == null) return '--';
  final d = Duration(seconds: secs);
  final h = d.inHours.toString().padLeft(2, '0');
  final m = d.inMinutes.remainder(60).toString().padLeft(2, '0');
  final s = d.inSeconds.remainder(60).toString().padLeft(2, '0');
  return d.inHours > 0 ? '$h:$m:$s' : '$m:$s';
}

/// Rewrites ',' to '.' as the user types.
///
/// iOS Safari's decimal keypad emits ',' instead of '.' on devices set to a
/// region that uses a comma decimal separator (e.g. Portugal), so allowing
/// only '.' silently blocks decimal entry on iPhone web. This keeps the
/// field's text (and therefore `double.tryParse`) always using '.'.
class CommaToDotTextInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    if (!newValue.text.contains(',')) return newValue;
    final text = newValue.text.replaceAll(',', '.');
    final offset = newValue.selection.end - (newValue.text.length - text.length);
    return TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: offset.clamp(0, text.length)),
    );
  }
}

/// Input formatters for a decimal-friendly numeric field: allows digits,
/// '.', and ',' (normalized to '.') while filtering everything else.
List<TextInputFormatter> decimalInputFormatters() => [
      FilteringTextInputFormatter.allow(RegExp(r'^\d*[.,]?\d*')),
      CommaToDotTextInputFormatter(),
    ];
