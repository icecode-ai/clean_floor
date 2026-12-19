import 'dart:collection';

extension IterableExtension<T> on Iterable<T> {
  Iterable<T> sortedByDescending(Comparable Function(T element) selector) {
    return toList()..sort((b, a) => selector(a).compareTo(selector(b)));
  }

  Iterable<R> mapNotNull<R>(R? Function(T element) transform) sync* {
    for (final T element in this) {
      final R? transformed = transform(element);
      if (transformed != null) {
        yield transformed;
      }
    }
  }

  /// Returns a new lazy [Iterable] containing only elements from the collection
  /// having distinct keys returned by the given [selector] function.
  ///
  /// The elements in the resulting list are in the same order as they were in
  /// the source collection.
  Iterable<T> distinctBy<R>(R Function(T element) selector) sync* {
    final HashSet<R> existing = HashSet<R>();
    for (final T current in this) {
      if (existing.add(selector(current))) {
        yield current;
      }
    }
  }
}
