import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app.dart';

void main() {
  // ProviderScope connects Riverpod to the entire application.
  runApp(
    const ProviderScope(
      child: AiTodoApp(),
    ),
  );
}