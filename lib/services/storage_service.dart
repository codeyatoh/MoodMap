import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/mood_data.dart';

class StorageService {
  static const String _moodEntriesKey = 'mood_entries';
  static const String _hasOnboardedKey = 'has_onboarded';

  /// Save mood entries to local storage
  Future<void> saveMoodEntries(List<MoodEntry> entries) async {
    final prefs = await SharedPreferences.getInstance();
    final jsonList = entries.map((e) => e.toJson()).toList();
    final jsonString = jsonEncode(jsonList);
    await prefs.setString(_moodEntriesKey, jsonString);
  }

  /// Load mood entries from local storage
  Future<List<MoodEntry>> loadMoodEntries() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(_moodEntriesKey);

    if (jsonString == null) {
      return [];
    }

    try {
      final jsonList = jsonDecode(jsonString) as List;
      return jsonList.map((json) => MoodEntry.fromJson(json)).toList();
    } catch (e) {
      // If there's an error parsing, return empty list
      return [];
    }
  }

  /// Add a new mood entry
  Future<void> addMoodEntry(MoodEntry entry) async {
    final entries = await loadMoodEntries();
    entries.insert(0, entry); // Add to beginning
    await saveMoodEntries(entries);
  }

  /// Check if user has completed onboarding
  Future<bool> hasOnboarded() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_hasOnboardedKey) ?? false;
  }

  /// Mark onboarding as complete
  Future<void> setOnboardingComplete() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_hasOnboardedKey, true);
  }

  /// Clear all data (for testing)
  Future<void> clearAll() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }
}
