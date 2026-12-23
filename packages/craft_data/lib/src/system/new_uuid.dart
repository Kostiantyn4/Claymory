import 'package:uuid/uuid.dart';

const _uuid = Uuid();

/// Новий випадковий UUID. Записи з різних пристроїв не зіткнуться.
String newUuid() => _uuid.v4();
