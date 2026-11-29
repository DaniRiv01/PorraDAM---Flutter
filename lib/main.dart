import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app/app.dart';

void main() {
  // ProviderScope: el almacén de todos los providers (va una sola vez).
  runApp(const ProviderScope(child: PorraApp()));
}
