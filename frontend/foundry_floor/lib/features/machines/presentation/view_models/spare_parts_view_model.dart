import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repositories/spare_parts_repository.dart';

final sparePartsRepositoryProvider = Provider<SparePartsRepository>((ref) {
  return SparePartsRepository();
});
