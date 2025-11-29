import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:fl_chart/fl_chart.dart';
import '../theme/theme.dart';
import '../utils/responsive.dart';
import '../widgets/ui/card.dart';
import '../widgets/ui/button.dart';
import '../models/mood_data.dart';
import '../providers/mood_provider.dart';

class InsightsScreen extends StatelessWidget {
  const InsightsScreen({Key? key}) : super(key: key);

  Color _getMoodColor(MoodType mood) {
    switch (mood) {
      case MoodType.great:
        return RetroColors.peach;
      case MoodType.good:
        return RetroColors.mint;
      case MoodType.okay:
        return RetroColors.lavender;
      case MoodType.bad:
        return RetroColors.blue;
      case MoodType.awful:
        return Color(0xFFE5E5E5);
    }
  }

  void _showAvgMoodInfo(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: RetroColors.cream,
        shape: RoundedRectangleBorder(
          side: BorderSide(color: Colors.black, width: 4),
          borderRadius: BorderRadius.zero,
        ),
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.info_outline, color: RetroColors.text, size: 28),
                  SizedBox(width: 10),
                  Text(
                    'AVERAGE MOOD',
                    style: GoogleFonts.pressStart2p(
                      fontSize: 14,
                      color: RetroColors.text,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),
              Text(
                'Your average mood score calculated from all your entries.',
                style: GoogleFonts.vt323(fontSize: 20, color: RetroColors.gray),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 10),
              Text(
                '(Scale: 1.0 Awful - 5.0 Great)',
                style: GoogleFonts.vt323(fontSize: 16, color: RetroColors.gray),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 20),
              RetroButton(
                onPressed: () => Navigator.pop(context),
                size: ButtonSize.sm,
                child: Text('CLOSE'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Map<String, dynamic> _getEmotionalState(String avgMoodStr) {
    final avgMood = double.tryParse(avgMoodStr) ?? 0.0;
    String message = '';
    Color color = RetroColors.gray;

    if (avgMood >= 4.2) {
      message = "You're doing great! Keep up the positive vibes! 🌟";
      color = RetroColors.peach;
    } else if (avgMood >= 3.4) {
      message = "You're doing good. Things are looking up! ✨";
      color = RetroColors.mint;
    } else if (avgMood >= 2.6) {
      message = "You're doing okay. Hang in there! 🍃";
      color = RetroColors.lavender;
    } else if (avgMood >= 1.8) {
      message = "You're having a tough time. Be kind to yourself. 💙";
      color = RetroColors.blue;
    } else if (avgMood > 0) {
      message =
          "You're going through a lot. Don't hesitate to seek support. 🫂";
      color = RetroColors.gray;
    } else {
      message = "No data yet. Start tracking your mood to see insights!";
      color = RetroColors.gray;
    }

    return {'message': message, 'color': color};
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<MoodProvider>(
      builder: (context, provider, child) {
        if (provider.isLoading) {
          return Center(child: CircularProgressIndicator());
        }

        final stats = provider.stats;
        final weekData = provider.weeklyData;
        final emotionalState = _getEmotionalState(stats.avgMood);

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
                  children: [
                    Text(
                      'Insights',
                      style: GoogleFonts.pressStart2p(
                        fontSize: context.responsiveFontSize(4.5, 20, 24),
                        color: RetroColors.text,
                        height: 1.2,
                      ),
                    ),
                    GestureDetector(
                      onTap: () => _showAvgMoodInfo(context),
                      child: Container(
                        width: 24,
                        height: 24,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          border: Border.all(color: Colors.black, width: 2),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black,
                              offset: Offset(2, 2),
                              blurRadius: 0,
                            ),
                          ],
                        ),
                        child: Center(
                          child: Text(
                            '?',
                            style: GoogleFonts.pressStart2p(
                              fontSize: 10,
                              color: RetroColors.text,
                            ),
                          ),
                        ),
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
                  'Your mood patterns',
                  style: GoogleFonts.vt323(
                    fontSize: context.responsiveFontSize(4, 20, 24),
                    color: RetroColors.gray,
                    height: 1.2,
                  ),
                ),
                SizedBox(
                  height: context.responsiveValue(
                    mobile: context.vw(4),
                    tablet: 24.0,
                  ),
                ),

                // Stats grid
                Row(
                  children: [
                    Expanded(
                      child: RetroCard(
                        variant: CardVariant.defaultVariant,
                        child: Container(
                          decoration: BoxDecoration(
                            color: RetroColors.peach.withOpacity(0.2),
                            border: Border.all(color: Colors.transparent),
                          ),
                          padding: context.responsiveValue(
                            mobile: EdgeInsets.all(context.vw(3)),
                            tablet: EdgeInsets.all(16),
                          ),
                          child: Column(
                            children: [
                              Container(
                                width: context.responsiveValue(
                                  mobile: context.clampedVw(10, 50),
                                  tablet: 40.0,
                                ),
                                height: context.responsiveValue(
                                  mobile: context.clampedVw(10, 50),
                                  tablet: 40.0,
                                ),
                                decoration: BoxDecoration(
                                  color: RetroColors.peach,
                                  border: Border.all(
                                    color: Colors.black,
                                    width: 4,
                                  ),
                                ),
                                child: Icon(
                                  Icons.wb_sunny,
                                  size: context.responsiveValue(
                                    mobile: context.clampedVw(5, 25),
                                    tablet: 20.0,
                                  ),
                                  color: RetroColors.orange,
                                ),
                              ),
                              SizedBox(
                                height: context.responsiveValue(
                                  mobile: context.vw(1.5),
                                  tablet: 8.0,
                                ),
                              ),
                              Text(
                                stats.avgMood,
                                style: GoogleFonts.pressStart2p(
                                  fontSize: context.responsiveFontSize(
                                    6,
                                    24,
                                    32,
                                  ),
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
                                'AVG MOOD',
                                style: GoogleFonts.pressStart2p(
                                  fontSize: context.responsiveFontSize(
                                    2,
                                    8,
                                    10,
                                  ),
                                  color: RetroColors.gray,
                                  height: 1.2,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    SizedBox(
                      width: context.responsiveValue(
                        mobile: context.vw(3),
                        tablet: 16.0,
                      ),
                    ),
                    Expanded(
                      child: RetroCard(
                        variant: CardVariant.defaultVariant,
                        child: Container(
                          decoration: BoxDecoration(
                            color: RetroColors.mint.withOpacity(0.2),
                            border: Border.all(color: Colors.transparent),
                          ),
                          padding: context.responsiveValue(
                            mobile: EdgeInsets.all(context.vw(3)),
                            tablet: EdgeInsets.all(16),
                          ),
                          child: Column(
                            children: [
                              Container(
                                width: context.responsiveValue(
                                  mobile: context.clampedVw(10, 50),
                                  tablet: 40.0,
                                ),
                                height: context.responsiveValue(
                                  mobile: context.clampedVw(10, 50),
                                  tablet: 40.0,
                                ),
                                decoration: BoxDecoration(
                                  color: RetroColors.mint,
                                  border: Border.all(
                                    color: Colors.black,
                                    width: 4,
                                  ),
                                ),
                                child: Icon(
                                  Icons.trending_up,
                                  size: context.responsiveValue(
                                    mobile: context.clampedVw(5, 25),
                                    tablet: 20.0,
                                  ),
                                  color: Colors.green[700],
                                ),
                              ),
                              SizedBox(
                                height: context.responsiveValue(
                                  mobile: context.vw(1.5),
                                  tablet: 8.0,
                                ),
                              ),
                              Text(
                                '${stats.streak}',
                                style: GoogleFonts.pressStart2p(
                                  fontSize: context.responsiveFontSize(
                                    6,
                                    24,
                                    32,
                                  ),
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
                                'DAY STREAK',
                                style: GoogleFonts.pressStart2p(
                                  fontSize: context.responsiveFontSize(
                                    2,
                                    8,
                                    10,
                                  ),
                                  color: RetroColors.gray,
                                  height: 1.2,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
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

                // Emotional State Card
                RetroCard(
                  variant: CardVariant.defaultVariant,
                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: (emotionalState['color'] as Color).withOpacity(
                        0.2,
                      ),
                      border: Border.all(color: Colors.transparent),
                    ),
                    padding: context.responsiveValue(
                      mobile: EdgeInsets.all(context.vw(3)),
                      tablet: EdgeInsets.all(16),
                    ),
                    child: Column(
                      children: [
                        Text(
                          'EMOTIONAL STATE',
                          style: GoogleFonts.pressStart2p(
                            fontSize: context.responsiveFontSize(3, 12, 14),
                            color: RetroColors.text,
                            height: 1.2,
                          ),
                        ),
                        SizedBox(height: 10),
                        Text(
                          emotionalState['message'] as String,
                          style: GoogleFonts.vt323(
                            fontSize: context.responsiveFontSize(4.5, 22, 26),
                            color: RetroColors.text,
                            height: 1.2,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(
                  height: context.responsiveValue(
                    mobile: context.vw(4),
                    tablet: 24.0,
                  ),
                ),

                // Weekly trend chart
                RetroCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Weekly Trend',
                        style: GoogleFonts.pressStart2p(
                          fontSize: context.responsiveFontSize(3, 14, 16),
                          color: RetroColors.text,
                          height: 1.2,
                        ),
                      ),
                      SizedBox(
                        height: context.responsiveValue(
                          mobile: context.vw(3),
                          tablet: 16.0,
                        ),
                      ),
                      SizedBox(
                        height: context.responsiveValue(
                          mobile: context.clampedVw(40, 250),
                          tablet: 192.0,
                        ),
                        child: LineChart(
                          LineChartData(
                            gridData: FlGridData(show: false),
                            titlesData: FlTitlesData(
                              leftTitles: AxisTitles(
                                sideTitles: SideTitles(showTitles: false),
                              ),
                              rightTitles: AxisTitles(
                                sideTitles: SideTitles(showTitles: false),
                              ),
                              topTitles: AxisTitles(
                                sideTitles: SideTitles(showTitles: false),
                              ),
                              bottomTitles: AxisTitles(
                                sideTitles: SideTitles(
                                  showTitles: true,
                                  getTitlesWidget: (value, meta) {
                                    if (value.toInt() >= 0 &&
                                        value.toInt() < weekData.length) {
                                      return Padding(
                                        padding: EdgeInsets.only(top: 8),
                                        child: Text(
                                          weekData[value.toInt()].name,
                                          style: GoogleFonts.vt323(
                                            fontSize: context.responsiveValue(
                                              mobile: context.clampedVw(
                                                2.5,
                                                16,
                                              ),
                                              tablet: 14.0,
                                            ),
                                            color: RetroColors.gray,
                                          ),
                                        ),
                                      );
                                    }
                                    return Text('');
                                  },
                                ),
                              ),
                            ),
                            borderData: FlBorderData(show: false),
                            minY: 0,
                            maxY: 5,
                            lineBarsData: [
                              LineChartBarData(
                                spots: weekData
                                    .asMap()
                                    .entries
                                    .map(
                                      (e) => FlSpot(
                                        e.key.toDouble(),
                                        e.value.value,
                                      ),
                                    )
                                    .toList(),
                                isCurved: false,
                                color: RetroColors.orange,
                                barWidth: 4,
                                isStrokeCapRound: false,
                                dotData: FlDotData(show: false),
                                belowBarData: BarAreaData(
                                  show: true,
                                  gradient: LinearGradient(
                                    colors: [
                                      RetroColors.orange.withOpacity(0.3),
                                      RetroColors.orange.withOpacity(0),
                                    ],
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: context.responsiveValue(
                    mobile: context.vw(4),
                    tablet: 24.0,
                  ),
                ),

                // Mood distribution
                RetroCard(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.calendar_today,
                            size: context.responsiveValue(
                              mobile: context.clampedVw(5, 20),
                              tablet: 18.0,
                            ),
                            color: RetroColors.orange,
                          ),
                          SizedBox(width: 10),
                          Text(
                            'Distribution',
                            style: GoogleFonts.pressStart2p(
                              fontSize: context.responsiveFontSize(3, 12, 14),
                              color: RetroColors.text,
                              height: 1.2,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 12),
                      ...MoodType.values
                          .where((mood) => stats.moodCounts[mood]! > 0)
                          .map((mood) {
                            final count = stats.moodCounts[mood]!;
                            final percentage = ((count / stats.total) * 100)
                                .round();
                            final color = _getMoodColor(mood);

                            return Padding(
                              padding: EdgeInsets.only(bottom: 10),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Row(
                                        children: [
                                          Container(
                                            width: 12,
                                            height: 12,
                                            decoration: BoxDecoration(
                                              color: color,
                                              border: Border.all(
                                                color: Colors.black,
                                                width: 2,
                                              ),
                                            ),
                                          ),
                                          SizedBox(width: 8),
                                          Text(
                                            mood.name.toUpperCase(),
                                            style: GoogleFonts.pressStart2p(
                                              fontSize: 9,
                                              color: RetroColors.gray,
                                              height: 1.2,
                                            ),
                                          ),
                                        ],
                                      ),
                                      Text(
                                        '$count ($percentage%)',
                                        style: GoogleFonts.pressStart2p(
                                          fontSize: 9,
                                          color: RetroColors.text,
                                          height: 1.2,
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 6),
                                  LayoutBuilder(
                                    builder: (context, constraints) {
                                      return Container(
                                        height: 14,
                                        decoration: BoxDecoration(
                                          color: Colors.grey[100],
                                          border: Border.all(
                                            color: Colors.black,
                                            width: 2,
                                          ),
                                        ),
                                        alignment: Alignment.centerLeft,
                                        child: AnimatedContainer(
                                          duration: Duration(milliseconds: 500),
                                          width:
                                              (constraints.maxWidth *
                                                      (percentage / 100))
                                                  .clamp(
                                                    0.0,
                                                    constraints.maxWidth,
                                                  ),
                                          height: double.infinity,
                                          decoration: BoxDecoration(
                                            color: color,
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                ],
                              ),
                            );
                          })
                          .toList(),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
