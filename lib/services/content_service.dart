import 'dart:convert';
import 'dart:math';
import 'package:flutter/services.dart';

class ContentService<T> {
  final String assetPath;
  final String jsonKey;
  final T Function(Map<String, dynamic>) fromJson;

  List<T> _items = [];
  final Random _random = Random();

  T? _lastItem;

  ContentService({
    required this.assetPath,
    required this.jsonKey,
    required this.fromJson,
  });

  /// 📦 Cargar datos
  Future<void> load() async {
    if (_items.isNotEmpty) return;

    final String response = await rootBundle.loadString(assetPath);
    final data = json.decode(response);

    final List list = data[jsonKey] ?? [];

    _items = list.map((e) => fromJson(e)).toList();
  }

  /// 🎲 Random (sin repetir inmediato)
  T getRandom() {
    if (_items.isEmpty) {
      throw Exception("Data not loaded. Call load() first.");
    }

    T newItem;

    do {
      newItem = _items[_random.nextInt(_items.length)];
    } while (_lastItem != null && newItem == _lastItem);

    _lastItem = newItem;

    return newItem;
  }

  /// 📋 Obtener todos
  List<T> getAll() => _items;
}