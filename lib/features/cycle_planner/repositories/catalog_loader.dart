import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;

import '../models/catalog.dart';

class CatalogLoader {
  const CatalogLoader._();

  static const String assetPath = 'assets/cycle_planner/compound_catalog.json';

  static Catalog? _cached;

  static Future<Catalog> load() async {
    final cached = _cached;
    if (cached != null) return cached;
    final raw = await rootBundle.loadString(assetPath);
    final catalog = Catalog.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    _cached = catalog;
    return catalog;
  }
}
