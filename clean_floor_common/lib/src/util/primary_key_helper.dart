/// Utility functions for primary key actions
class PrimaryKeyHelper {
  /// Creates the WHERE clause in order to select the rows to be changed
  static String getWhereClause(List<String> groupPrimaryKey) {
    return groupPrimaryKey.map((columnName) => '$columnName = ?').join(' AND ');
  }

  /// Obtains the primary key values
  static List<Object> getPrimaryKeyValues(
    List<String> primaryKeys,
    Map<String, Object?> values,
  ) {
    return primaryKeys.mapNotNull((key) => values[key]).toList();
  }
}

extension<T> on Iterable<T> {
  Iterable<R> mapNotNull<R>(R? Function(T element) transform) sync* {
    for (final T element in this) {
      final R? transformed = transform(element);
      if (transformed != null) {
        yield transformed;
      }
    }
  }
}
