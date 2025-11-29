import 'dart:math';

enum MoodType { great, good, okay, bad, awful }

class MoodEntry {
  final String id;
  final MoodType mood;
  final List<String> activities;
  final String note;
  final DateTime date;
  final int timestamp;

  MoodEntry({
    required this.id,
    required this.mood,
    required this.activities,
    required this.note,
    required this.date,
    required this.timestamp,
  });

  // Convert to JSON for storage
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'mood': mood.name,
      'activities': activities,
      'note': note,
      'timestamp': timestamp,
    };
  }

  // Create from JSON
  factory MoodEntry.fromJson(Map<String, dynamic> json) {
    return MoodEntry(
      id: json['id'],
      mood: MoodType.values.firstWhere((e) => e.name == json['mood']),
      activities: List<String>.from(json['activities']),
      note: json['note'],
      date: DateTime.fromMillisecondsSinceEpoch(json['timestamp']),
      timestamp: json['timestamp'],
    );
  }
}

// Mood statistics class
class MoodStats {
  final Map<MoodType, int> moodCounts;
  final String avgMood;
  final int streak;
  final int total;

  MoodStats({
    required this.moodCounts,
    required this.avgMood,
    required this.streak,
    required this.total,
  });
}

// Weekly mood data point
class WeeklyMoodData {
  final String name;
  final double value;
  final int count;

  WeeklyMoodData({
    required this.name,
    required this.value,
    required this.count,
  });
}

/// Generate realistic mood data for the past 30 days
List<MoodEntry> generateRealisticMoodData() {
  final entries = <MoodEntry>[];
  final now = DateTime.now();
  final random = Random();

  // Mood patterns: weekends tend to be better, Mondays can be rough
  final moodWeights = {
    0: {
      'great': 0.3,
      'good': 0.4,
      'okay': 0.2,
      'bad': 0.08,
      'awful': 0.02,
    }, // Sunday
    1: {
      'great': 0.15,
      'good': 0.3,
      'okay': 0.35,
      'bad': 0.15,
      'awful': 0.05,
    }, // Monday
    2: {'great': 0.2, 'good': 0.35, 'okay': 0.3, 'bad': 0.12, 'awful': 0.03},
    3: {'great': 0.25, 'good': 0.35, 'okay': 0.25, 'bad': 0.12, 'awful': 0.03},
    4: {'great': 0.25, 'good': 0.35, 'okay': 0.25, 'bad': 0.12, 'awful': 0.03},
    5: {
      'great': 0.35,
      'good': 0.35,
      'okay': 0.2,
      'bad': 0.08,
      'awful': 0.02,
    }, // Friday
    6: {
      'great': 0.35,
      'good': 0.4,
      'okay': 0.18,
      'bad': 0.05,
      'awful': 0.02,
    }, // Saturday
  };

  final activityOptions = {
    MoodType.great: [
      ['social', 'relax'],
      ['exercise', 'social'],
      ['hobby', 'relax'],
    ],
    MoodType.good: [
      ['work', 'relax'],
      ['social'],
      ['exercise'],
      ['hobby'],
    ],
    MoodType.okay: [
      ['work'],
      ['work', 'commute'],
      ['relax'],
    ],
    MoodType.bad: [
      ['work', 'stress'],
      ['commute'],
      ['tired'],
    ],
    MoodType.awful: [
      ['stress'],
      ['sick'],
      ['conflict'],
    ],
  };

  final noteTemplates = {
    MoodType.great: [
      'Amazing day! Everything went perfectly.',
      'Had so much fun today!',
      'Feeling grateful and happy.',
      'Best day in a while!',
      'Accomplished everything I wanted to do.',
    ],
    MoodType.good: [
      'Productive day at work.',
      'Nice weather, went for a walk.',
      'Good conversations with friends.',
      'Feeling positive overall.',
      'Made good progress on my goals.',
    ],
    MoodType.okay: [
      'Just a regular day.',
      'Nothing special happened.',
      'Feeling neutral.',
      'Got through the day.',
      'Could have been better, could have been worse.',
    ],
    MoodType.bad: [
      'Stressful day at work.',
      "Didn't sleep well last night.",
      'Feeling a bit down.',
      'Had some frustrating moments.',
      'Not my best day.',
    ],
    MoodType.awful: [
      'Really tough day.',
      'Everything went wrong.',
      'Feeling overwhelmed.',
      'Need a break.',
      'Very stressful and exhausting.',
    ],
  };

  // Generate entries for past 30 days
  for (int i = 0; i < 30; i++) {
    final date = DateTime(
      now.year,
      now.month,
      now.day - i,
      random.nextInt(8) + 10,
      random.nextInt(60),
    );

    final dayOfWeek = date.weekday % 7;
    final weights = moodWeights[dayOfWeek]!;

    // Weighted random mood selection
    final rand = random.nextDouble();
    double cumulative = 0;
    MoodType mood = MoodType.okay;

    for (final entry in weights.entries) {
      cumulative += entry.value;
      if (rand <= cumulative) {
        mood = MoodType.values.firstWhere((e) => e.name == entry.key);
        break;
      }
    }

    // Select activities and note based on mood
    final moodActivities = activityOptions[mood]!;
    final activities = moodActivities[random.nextInt(moodActivities.length)];
    final moodNotes = noteTemplates[mood]!;
    final note = moodNotes[random.nextInt(moodNotes.length)];

    entries.add(
      MoodEntry(
        id: 'mood-$i',
        mood: mood,
        activities: activities,
        note: note,
        date: date,
        timestamp: date.millisecondsSinceEpoch,
      ),
    );
  }

  entries.sort((a, b) => b.timestamp.compareTo(a.timestamp));
  return entries;
}

/// Calculate mood statistics
MoodStats calculateMoodStats(List<MoodEntry> entries) {
  if (entries.isEmpty) {
    return MoodStats(
      moodCounts: {
        MoodType.great: 0,
        MoodType.good: 0,
        MoodType.okay: 0,
        MoodType.bad: 0,
        MoodType.awful: 0,
      },
      avgMood: '0',
      streak: 0,
      total: 0,
    );
  }

  final moodCounts = {
    MoodType.great: 0,
    MoodType.good: 0,
    MoodType.okay: 0,
    MoodType.bad: 0,
    MoodType.awful: 0,
  };

  final moodValues = {
    MoodType.great: 5,
    MoodType.good: 4,
    MoodType.okay: 3,
    MoodType.bad: 2,
    MoodType.awful: 1,
  };

  int totalValue = 0;

  for (final entry in entries) {
    moodCounts[entry.mood] = (moodCounts[entry.mood] ?? 0) + 1;
    totalValue += moodValues[entry.mood]!;
  }

  final avgMood = (totalValue / entries.length).toStringAsFixed(1);

  // Calculate streak (consecutive days with entries)
  int streak = 0;
  final today = DateTime.now();
  final todayDate = DateTime(today.year, today.month, today.day);

  for (int i = 0; i < entries.length; i++) {
    final entryDate = DateTime(
      entries[i].date.year,
      entries[i].date.month,
      entries[i].date.day,
    );
    final daysDiff = todayDate.difference(entryDate).inDays;

    if (daysDiff == streak) {
      streak++;
    } else {
      break;
    }
  }

  return MoodStats(
    moodCounts: moodCounts,
    avgMood: avgMood,
    streak: streak,
    total: entries.length,
  );
}

/// Get weekly mood data for chart
List<WeeklyMoodData> getWeeklyMoodData(List<MoodEntry> entries) {
  // Initialize week data
  final weekData = <WeeklyMoodData>[];
  final dayNames = ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'];

  for (int i = 0; i < 7; i++) {
    final date = DateTime.now().subtract(Duration(days: 6 - i));
    weekData.add(
      WeeklyMoodData(name: dayNames[date.weekday % 7], value: 0, count: 0),
    );
  }

  if (entries.isEmpty) {
    return weekData;
  }

  final moodValues = {
    MoodType.great: 5,
    MoodType.good: 4,
    MoodType.okay: 3,
    MoodType.bad: 2,
    MoodType.awful: 1,
  };

  // Accumulate values
  final weekValues = List<double>.filled(7, 0);
  final weekCounts = List<int>.filled(7, 0);

  for (final entry in entries) {
    final today = DateTime.now();
    final daysDiff = today.difference(entry.date).inDays;

    if (daysDiff < 7 && daysDiff >= 0) {
      final index = 6 - daysDiff;
      weekValues[index] += moodValues[entry.mood]!.toDouble();
      weekCounts[index]++;
    }
  }

  // Calculate averages
  final result = <WeeklyMoodData>[];
  for (int i = 0; i < 7; i++) {
    final date = DateTime.now().subtract(Duration(days: 6 - i));
    result.add(
      WeeklyMoodData(
        name: dayNames[date.weekday % 7],
        value: weekCounts[i] > 0
            ? (weekValues[i] / weekCounts[i] * 10).round() / 10
            : 0,
        count: weekCounts[i],
      ),
    );
  }

  return result;
}
