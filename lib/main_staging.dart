import 'package:small_test/app/app.dart';
import 'package:small_test/bootstrap.dart';

Future<void> main() async {
  await bootstrap(() => const App());
}
