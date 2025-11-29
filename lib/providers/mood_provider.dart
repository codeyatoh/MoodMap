import 'package:flutter/foundation.dart';
import '../models/mood_data.dart';
import '../services/storage_service.dart';

class MoodProvider with ChangeNotifier {
  final StorageService _storageService = StorageService();

  List<MoodEntry> _entries = [];
  bool _isLoading = true;
  bool _hasOnboarded = false;

  List<MoodEntry> get entries => _entries;
  bool get isLoading => _isLoading;
  bool get hasOnboarded => _hasOnboarded;

  MoodProvider() {
    _init();
  }

  /// Initialize provider - load data from storage
  Future<void> _init() async {
    try {
      _isLoading = true;
      // notifyListeners(); // Avoid notifying during build if called from constructor

      _hasOnboarded = await _storageService.hasOnboarded();
      _entries = await _storageService.loadMoodEntries();
    } catch (e) {
      print('Error initializing MoodProvider: $e');
      // Fallback to defaults
      _hasOnboarded = false;
      _entries = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Add a new mood entry
  Future<void> addMoodEntry({
    required MoodType mood,
    required List<String> activities,
    required String note,
  }) async {
    final entry = MoodEntry(
      id: 'mood-${DateTime.now().millisecondsSinceEpoch}',
      mood: mood,
      activities: activities,
      note: note,
      date: DateTime.now(),
      timestamp: DateTime.now().millisecondsSinceEpoch,
    );

    _entries.insert(0, entry);
    await _storageService.addMoodEntry(entry);
    notifyListeners();
  }

  /// Complete onboarding
  Future<void> completeOnboarding() async {
    _hasOnboarded = true;
    await _storageService.setOnboardingComplete();
    notifyListeners();
  }

  /// Get mood statistics
  MoodStats get stats => calculateMoodStats(_entries);

  /// Get weekly mood data for chart
  List<WeeklyMoodData> get weeklyData => getWeeklyMoodData(_entries);

  /// Clear all data (for testing)
  Future<void> clearAllData() async {
    await _storageService.clearAll();
    _entries = [];
    _hasOnboarded = false;
    notifyListeners();
  }
}
