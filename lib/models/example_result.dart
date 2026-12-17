import 'card_lookup.dart';

String parseSentence(String? raw, String word) {
  final value = (raw ?? '').replaceAll(RegExp(r'\s+'), ' ').trim();
  if (value.isEmpty ||
      value.length > 320 ||
      !RegExp(
        r'(^|[^a-z])' + RegExp.escape(wordKey(word)) + r'([^a-z]|$)',
      ).hasMatch(wordKey(value))) {
    throw const FormatException();
  }
  return value;
}

String aiIssue(String message) {
  final v = message.toLowerCase();
  bool any(List<String> words) => words.any(v.contains);
  if (any(['too many attempts', 'throttled'])) return 'WAIT';
  if (any([
    'quota',
    '429',
    'resource_exhausted',
    'resource exhausted',
    'rate limit',
  ])) {
    return 'QUOTA';
  }
  if (any([
    'not registered',
    'appcheck',
    'app check',
    'app_check',
    'attestation',
    'app_check_token',
    'debug token',
  ])) {
    return 'CHECK';
  }
  if (any(['invalid api key', 'api key not valid', 'api_key_invalid'])) {
    return 'KEY';
  }
  if (any([
    'service_disabled',
    'not enabled',
    'has not been used',
    'enable firebase ai',
  ])) {
    return 'API';
  }
  if (any([
    'permission denied',
    'permission_denied',
    'forbidden',
    '403',
    '401',
    'unauthenticated',
  ])) {
    return 'ACCESS';
  }
  if (any([
    '404',
    'not found',
    'not supported for generatecontent',
    'unknown model',
  ])) {
    return 'MODEL';
  }
  if (any(['timeout', 'timed out', 'deadline exceeded'])) return 'TIME';
  if (any([
    'socket',
    'connection',
    'network',
    'host lookup',
    'clientexception',
  ])) {
    return 'NET';
  }
  if (any(['503', 'overloaded', 'unavailable'])) return 'BUSY';
  return 'OTHER';
}
