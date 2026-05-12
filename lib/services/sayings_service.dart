import 'dart:convert';
import 'dart:math';
import 'package:flutter/services.dart';

class SayingsService {
  static final SayingsService _instance = SayingsService._internal();
  factory SayingsService() => _instance;

  SayingsService._internal();

  List<Map<String, dynamic>> _sayings = [];
  final Random _random = Random();

  Map<String, dynamic>? _lastSaying;

  /// 📌 Cargar JSON (solo una vez)
  Future<void> loadSayings() async {
    if (_sayings.isNotEmpty) return;

    final String response =
    await rootBundle.loadString('assets/data/sayings.json');

    final data = json.decode(response);
    _sayings = List<Map<String, dynamic>>.from(data["Refranes"]);
  }

  /// 🎲 Obtener refrán aleatorio
  Map<String, dynamic> getRandomSaying() {
    if (_sayings.isEmpty) {
      throw Exception("Sayings not loaded. Call loadSayings() first.");
    }

    Map<String, dynamic> newSaying;

    do {
      newSaying = _sayings[_random.nextInt(_sayings.length)];
    } while (_lastSaying != null && newSaying == _lastSaying);

    _lastSaying = newSaying;
    return newSaying;
  }

  /// 📋 Obtener todos
  List<Map<String, dynamic>> getAll() => _sayings;
}