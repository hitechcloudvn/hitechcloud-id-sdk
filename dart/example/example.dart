// Example: credentials come from HITECHCLOUD_ID_KEY.
// Run: dart run example/example.dart
import 'package:hitechcloud_id/hitechcloud_id.dart';

Future<void> main() async {
  final client = Id();
  try {
    final result = await client.discovery.getOpenidConfiguration();
    print(result);
  } on ApiException catch (e) {
    print('HTTP ${e.status} ${e.code ?? ''}: ${e.message}');
  } finally {
    client.close();
  }
}
