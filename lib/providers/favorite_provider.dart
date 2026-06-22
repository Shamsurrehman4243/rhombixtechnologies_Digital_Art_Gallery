import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/services/favorite_service.dart';

final favoriteService = Provider((ref) => FavoriteService());

final favoriteProvider = StreamProvider<List<String>>((ref) {
  return ref.read(favoriteService).favorites();
});
