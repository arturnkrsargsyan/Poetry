import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:poetro_app/presentation/api_inspector/widgets/api_call_style.dart';
import 'package:poetro_app/presentation/api_inspector/widgets/inspector_section.dart';

/// A "Body" section: pretty-printed, syntax-colored JSON with a copy button.
class JsonBodySection extends StatelessWidget {
  /// Long bodies are cut here so the screen stays fast; copy gets everything.
  static const _maxChars = 30000;

  final Object? body;

  const JsonBodySection({super.key, required this.body});

  @override
  Widget build(BuildContext context) {
    final text = _pretty(body);
    final isTruncated = text.length > _maxChars;

    return InspectorSection(
      title: 'Body',
      trailing: text.isEmpty
          ? null
          : IconButton(
              tooltip: 'Copy body',
              visualDensity: VisualDensity.compact,
              icon: const Icon(Icons.copy_rounded, size: 18),
              onPressed: () => _copy(context, text),
            ),
      child: text.isEmpty
          ? Text(
              'No body',
              style: TextStyle(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1E1E2E),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: SelectableText.rich(
                    TextSpan(
                      children: _highlight(
                        isTruncated ? text.substring(0, _maxChars) : text,
                      ),
                    ),
                    style: ApiCallStyle.monospace.copyWith(
                      fontSize: 12.5,
                      height: 1.45,
                      color: const Color(0xFFCDD6F4),
                    ),
                  ),
                ),
                if (isTruncated)
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text(
                      'Showing the first ${_maxChars ~/ 1000}K of '
                      '${text.length ~/ 1000}K characters. Copy to get all.',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ),
              ],
            ),
    );
  }

  void _copy(BuildContext context, String text) {
    Clipboard.setData(ClipboardData(text: text));
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(const SnackBar(content: Text('Body copied')));
  }

  static String _pretty(Object? body) {
    if (body == null) return '';
    Object? data = body;
    if (body is String) {
      if (body.trim().isEmpty) return '';
      try {
        data = jsonDecode(body);
      } catch (_) {
        return body;
      }
    }
    try {
      return const JsonEncoder.withIndent('  ').convert(data);
    } catch (_) {
      return body.toString();
    }
  }

  static const _keyColor = Color(0xFF89B4FA);
  static const _stringColor = Color(0xFFA6E3A1);
  static const _numberColor = Color(0xFFFAB387);
  static const _literalColor = Color(0xFFCBA6F7);

  static final _token = RegExp(
    r'("(?:\\.|[^"\\])*")(\s*:)?|\b(true|false|null)\b|-?\d+(?:\.\d+)?(?:[eE][+-]?\d+)?',
  );

  /// Splits pretty JSON into colored spans: keys, strings, numbers, literals.
  static List<TextSpan> _highlight(String text) {
    final spans = <TextSpan>[];
    var last = 0;

    for (final match in _token.allMatches(text)) {
      if (match.start > last) {
        spans.add(TextSpan(text: text.substring(last, match.start)));
      }

      final string = match.group(1);
      if (string != null) {
        final isKey = match.group(2) != null;
        spans.add(
          TextSpan(
            text: string,
            style: TextStyle(color: isKey ? _keyColor : _stringColor),
          ),
        );
        if (isKey) spans.add(TextSpan(text: match.group(2)));
      } else {
        final isLiteral = match.group(3) != null;
        spans.add(
          TextSpan(
            text: match.group(0),
            style: TextStyle(color: isLiteral ? _literalColor : _numberColor),
          ),
        );
      }
      last = match.end;
    }

    if (last < text.length) spans.add(TextSpan(text: text.substring(last)));
    return spans;
  }
}
