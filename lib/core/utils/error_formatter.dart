/// Converts a raw exception/error into a short, friendly message safe to
/// show end users (never a stack trace, exception class name, or SQL detail).
String friendlyError(Object error) {
  final raw = error.toString();

  if (raw.contains('Invalid login credentials')) {
    return 'Incorrect username or password.';
  }
  if (raw.contains('duplicate key value violates unique constraint')) {
    if (raw.contains('username')) return 'That username is already taken.';
    return 'That already exists.';
  }
  if (raw.contains('SocketException') ||
      raw.contains('Failed host lookup') ||
      raw.contains('Network is unreachable') ||
      raw.contains('ClientException')) {
    return 'No internet connection. Check your network and try again.';
  }
  if (raw.contains('TimeoutException')) {
    return 'The request timed out. Please try again.';
  }
  if (raw.contains('JWT') ||
      raw.contains('session') ||
      raw.toLowerCase().contains('not authenticated')) {
    return 'Your session expired. Please sign in again.';
  }
  if (raw.contains('violates foreign key constraint') ||
      raw.contains('violates row-level security')) {
    return "Couldn't complete that action. It may be used elsewhere.";
  }

  return 'Something went wrong. Please try again.';
}
