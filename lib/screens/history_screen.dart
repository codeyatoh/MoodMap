import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../theme/theme.dart';
import '../utils/responsive.dart';
import '../widgets/ui/card.dart';
import '../models/mood_data.dart';
import '../providers/mood_provider.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({Key? key}) : super(key: key);

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(Duration(days: 1));
    final entryDate = DateTime(date.year, date.month, date.day);

    final timeFormat = DateFormat('h:mm a');

    if (entryDate == today) {
      return 'Today ${timeFormat.format(date)}';
    } else if (entryDate == yesterday) {
      return 'Yesterday ${timeFormat.format(date)}';
    } else {
      return DateFormat('MMM d, h:mm a').format(date);
    }
  }

  Map<String, dynamic> _getMoodConfig(MoodType mood) {
    switch (mood) {
      case MoodType.great:
        return {
          'icon': Icons.sentiment_very_satisfied,
          'color': RetroColors.peach,
          'textColor': RetroColors.orange,
        };
      case MoodType.good:
        return {
          'icon': Icons.sentiment_satisfied,
          'color': RetroColors.mint,
          'textColor': Colors.green[700],
        };
      case MoodType.okay:
        return {
          'icon': Icons.sentiment_neutral,
          'color': RetroColors.lavender,
          'textColor': Colors.purple[700],
        };
      case MoodType.bad:
        return {
          'icon': Icons.sentiment_dissatisfied,
          'color': RetroColors.blue,
          'textColor': Colors.blue[700],
        };
      case MoodType.awful:
        return {
          'icon': Icons.sentiment_very_dissatisfied,
          'color': Color(0xFFE5E5E5),
          'textColor': Color(0xFF666666),
        };
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<MoodProvider>(
      builder: (context, provider, child) {
        if (provider.isLoading) {
          return Center(child: CircularProgressIndicator());
        }

        final entries = provider.entries;

        return TweenAnimationBuilder<double>(
          tween: Tween(begin: 0.0, end: 1.0),
          duration: Duration(milliseconds: 300),
          builder: (context, value, child) {
            return Opacity(opacity: value, child: child);
          },
          child: Padding(
            padding: context.responsiveValue(
              mobile: EdgeInsets.only(top: context.vw(2)),
              tablet: EdgeInsets.only(top: 16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'History',
                            style: GoogleFonts.pressStart2p(
                              fontSize: context.responsiveFontSize(4.5, 20, 24),
                              color: RetroColors.text,
                              height: 1.2,
                            ),
                          ),
                          SizedBox(
                            height: context.responsiveValue(
                              mobile: context.vw(0.5),
                              tablet: 4.0,
                            ),
                          ),
                          Text(
                            'Past 30 days',
                            style: GoogleFonts.vt323(
                              fontSize: context.responsiveFontSize(4, 20, 24),
                              color: RetroColors.gray,
                              height: 1.2,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: context.responsiveValue(
                        mobile: EdgeInsets.symmetric(
                          horizontal: context.vw(2.5),
                          vertical: context.vw(1.5),
                        ),
                        tablet: EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                      ),
                      decoration: BoxDecoration(
                        color: RetroColors.orange.withOpacity(0.1),
                        border: Border.all(color: RetroColors.orange, width: 2),
                      ),
                      child: Text(
                        '${entries.length} entries',
                        style: GoogleFonts.pressStart2p(
                          fontSize: context.responsiveFontSize(2.2, 10, 12),
                          color: RetroColors.orange,
                          height: 1.2,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: context.responsiveValue(
                    mobile: context.vw(4),
                    tablet: 24.0,
                  ),
                ),

                // Entries list
                if (entries.isEmpty)
                  Center(
                    child: Padding(
                      padding: EdgeInsets.all(
                        context.responsiveValue(
                          mobile: context.vw(8),
                          tablet: 48.0,
                        ),
                      ),
                      child: Text(
                        'No entries yet',
                        style: GoogleFonts.vt323(
                          fontSize: context.responsiveFontSize(4, 20, 24),
                          color: RetroColors.gray,
                        ),
                      ),
                    ),
                  )
                else
                  ...entries.asMap().entries.map((mapEntry) {
                    final index = mapEntry.key;
                    final entry = mapEntry.value;
                    final config = _getMoodConfig(entry.mood);

                    return TweenAnimationBuilder<double>(
                      tween: Tween(begin: 0.0, end: 1.0),
                      duration: Duration(milliseconds: 300 + (index * 50)),
                      builder: (context, value, child) {
                        return Opacity(
                          opacity: value,
                          child: Transform.translate(
                            offset: Offset(0, 20 * (1 - value)),
                            child: child,
                          ),
                        );
                      },
                      child: Padding(
                        padding: EdgeInsets.only(
                          bottom: context.responsiveValue(
                            mobile: context.vw(2.5),
                            tablet: 12.0,
                          ),
                        ),
                        child: RetroCard(
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Mood icon
                              Container(
                                width: context.responsiveValue(
                                  mobile: context.clampedVw(12, 60),
                                  tablet: 48.0,
                                ),
                                height: context.responsiveValue(
                                  mobile: context.clampedVw(12, 60),
                                  tablet: 48.0,
                                ),
                                decoration: BoxDecoration(
                                  color: config['color'],
                                  border: Border.all(
                                    color: Colors.black,
                                    width: 4,
                                  ),
                                ),
                                child: Icon(
                                  config['icon'],
                                  size: context.responsiveValue(
                                    mobile: context.clampedVw(6, 30),
                                    tablet: 24.0,
                                  ),
                                  color: config['textColor'],
                                ),
                              ),
                              SizedBox(
                                width: context.responsiveValue(
                                  mobile: context.vw(3),
                                  tablet: 16.0,
                                ),
                              ),

                              // Entry details
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          entry.mood.name.toUpperCase(),
                                          style: GoogleFonts.pressStart2p(
                                            fontSize: context
                                                .responsiveFontSize(
                                                  2.8,
                                                  12,
                                                  14,
                                                ),
                                            color: RetroColors.text,
                                            height: 1.2,
                                          ),
                                        ),
                                        Text(
                                          _formatDate(entry.date),
                                          style: GoogleFonts.pressStart2p(
                                            fontSize: context
                                                .responsiveFontSize(2, 8, 10),
                                            color: RetroColors.gray,
                                            height: 1.2,
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(
                                      height: context.responsiveValue(
                                        mobile: context.vw(0.5),
                                        tablet: 4.0,
                                      ),
                                    ),
                                    Text(
                                      entry.note,
                                      style: GoogleFonts.vt323(
                                        fontSize: context.responsiveFontSize(
                                          3.5,
                                          18,
                                          20,
                                        ),
                                        color: RetroColors.text.withOpacity(
                                          0.8,
                                        ),
                                        height: 1.3,
                                      ),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    if (entry.activities.isNotEmpty) ...[
                                      SizedBox(
                                        height: context.responsiveValue(
                                          mobile: context.vw(1.5),
                                          tablet: 8.0,
                                        ),
                                      ),
                                      Wrap(
                                        spacing: context.responsiveValue(
                                          mobile: context.vw(1.5),
                                          tablet: 8.0,
                                        ),
                                        runSpacing: context.responsiveValue(
                                          mobile: context.vw(1.5),
                                          tablet: 8.0,
                                        ),
                                        children: entry.activities.map((
                                          activity,
                                        ) {
                                          return Container(
                                            padding: context.responsiveValue(
                                              mobile: EdgeInsets.symmetric(
                                                horizontal: context.vw(1.5),
                                                vertical: context.vw(0.8),
                                              ),
                                              tablet: EdgeInsets.symmetric(
                                                horizontal: 8,
                                                vertical: 4,
                                              ),
                                            ),
                                            decoration: BoxDecoration(
                                              color: RetroColors.gray
                                                  .withOpacity(0.1),
                                              border: Border.all(
                                                color: RetroColors.gray
                                                    .withOpacity(0.2),
                                                width: 2,
                                              ),
                                            ),
                                            child: Text(
                                              activity,
                                              style: GoogleFonts.pressStart2p(
                                                fontSize: context
                                                    .responsiveFontSize(
                                                      2,
                                                      8,
                                                      10,
                                                    ),
                                                color: RetroColors.gray,
                                                height: 1.2,
                                              ),
                                            ),
                                          );
                                        }).toList(),
                                      ),
                                    ],
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }).toList(),
              ],
            ),
          ),
        );
      },
    );
  }
}
