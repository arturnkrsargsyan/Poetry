import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';
import 'package:poetro_app/di/injection.dart';
import 'package:poetro_app/presentation/toast/toast.dart';

/// The app-wide toast manager. Call it from anywhere, no context needed:
///
/// ```dart
/// toasts.success('Added to favorites');
/// toasts.error('Could not save', priority: 2, duration: null);
/// toasts.info('Removed', action: ToastAction(label: 'Undo', onPressed: undo));
/// ```
ToastManager get toasts => getIt<ToastManager>();

/// Owns every toast: which are on screen, which wait, and when they leave.
///
/// - At most [maxVisible] toasts are on screen; the rest wait in a queue
///   ordered by priority (highest first, then oldest first).
/// - Only the top toast counts down. The ones below wait their turn, so a
///   toast with no duration on top holds all the others.
/// - Showing an id that already exists updates that toast instead of adding
///   a copy.
@singleton
class ToastManager extends ChangeNotifier {
  static const maxVisible = 3;

  /// How long the exit animation runs before the toast is removed.
  static const exitDuration = Duration(milliseconds: 250);

  final List<Toast> _visible = [];
  final List<Toast> _queue = [];
  final Set<String> _closing = {};

  Timer? _timer;
  String? _timedId;
  int _nextId = 0;

  /// On screen, top first. Includes toasts playing their exit animation.
  List<Toast> get visible => List.unmodifiable(_visible);

  /// Waiting for a free slot, in the order they will be shown.
  List<Toast> get queued => List.unmodifiable(_queue);

  bool isClosing(String id) => _closing.contains(id);

  /// Shows [message] and returns the toast's id.
  ///
  /// Pass [id] to control it yourself; if a toast with that id already
  /// exists, it is updated in place. [duration] null means no timer.
  String show(
    String message, {
    ToastType type = ToastType.info,
    String? id,
    int priority = 1,
    Duration? duration = Toast.defaultDuration,
    ToastAction? action,
  }) {
    final toast = Toast(
      id: id ?? 'toast_${_nextId++}',
      message: message,
      type: type,
      priority: priority,
      duration: duration,
      action: action,
    );

    final visibleIndex = _indexOf(_visible, toast.id);
    final queuedIndex = _indexOf(_queue, toast.id);

    if (visibleIndex != -1) {
      _visible[visibleIndex] = toast;
      _closing.remove(toast.id);
      // Restart the countdown if this toast is the one being timed.
      if (_timedId == toast.id) _timedId = null;
    } else if (queuedIndex != -1) {
      _queue.removeAt(queuedIndex);
      _enqueue(toast);
    } else {
      _enqueue(toast);
    }

    _update();
    return toast.id;
  }

  String success(
    String message, {
    String? id,
    int priority = 1,
    Duration? duration = Toast.defaultDuration,
    ToastAction? action,
  }) => show(
    message,
    type: ToastType.success,
    id: id,
    priority: priority,
    duration: duration,
    action: action,
  );

  String error(
    String message, {
    String? id,
    int priority = 1,
    Duration? duration = Toast.defaultDuration,
    ToastAction? action,
  }) => show(
    message,
    type: ToastType.error,
    id: id,
    priority: priority,
    duration: duration,
    action: action,
  );

  String info(
    String message, {
    String? id,
    int priority = 1,
    Duration? duration = Toast.defaultDuration,
    ToastAction? action,
  }) => show(
    message,
    id: id,
    priority: priority,
    duration: duration,
    action: action,
  );

  /// Animates the toast out, then removes it. Queued toasts go at once.
  void dismiss(String id) {
    if (_indexOf(_queue, id) != -1) {
      _queue.removeWhere((toast) => toast.id == id);
      notifyListeners();
      return;
    }
    if (_indexOf(_visible, id) == -1 || _closing.contains(id)) return;

    _closing.add(id);
    _syncTimer();
    notifyListeners();

    Timer(exitDuration, () {
      // Skip if the toast was shown again while it was leaving.
      if (_closing.contains(id)) remove(id);
    });
  }

  /// Removes the toast at once, without an exit animation. Used after a
  /// swipe, which already animated it away.
  void remove(String id) {
    _queue.removeWhere((toast) => toast.id == id);
    _visible.removeWhere((toast) => toast.id == id);
    _closing.remove(id);
    _update();
  }

  void dismissAll() {
    _queue.clear();
    for (final toast in List.of(_visible)) {
      dismiss(toast.id);
    }
    notifyListeners();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  /// Inserts after every toast of equal or higher priority.
  void _enqueue(Toast toast) {
    final index = _queue.indexWhere(
      (queued) => queued.priority < toast.priority,
    );
    index == -1 ? _queue.add(toast) : _queue.insert(index, toast);
  }

  /// Fills free slots from the queue, then fixes the timer and notifies.
  void _update() {
    while (_visible.length < maxVisible && _queue.isNotEmpty) {
      _visible.add(_queue.removeAt(0));
    }
    _syncTimer();
    notifyListeners();
  }

  /// Keeps exactly one timer running: for the top toast that isn't leaving.
  void _syncTimer() {
    Toast? top;
    for (final toast in _visible) {
      if (!_closing.contains(toast.id)) {
        top = toast;
        break;
      }
    }
    if (top?.id == _timedId) return;

    _timer?.cancel();
    _timer = null;
    _timedId = top?.id;

    final duration = top?.duration;
    if (top != null && duration != null) {
      final id = top.id;
      _timer = Timer(duration, () => dismiss(id));
    }
  }

  static int _indexOf(List<Toast> list, String id) =>
      list.indexWhere((toast) => toast.id == id);
}
