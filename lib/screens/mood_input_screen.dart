import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import 'package:toastification/toastification.dart';
import '../theme/theme.dart';
import '../utils/responsive.dart';
import '../widgets/ui/button.dart';
import '../widgets/ui/card.dart';
import '../models/mood_data.dart';
import '../providers/mood_provider.dart';

class MoodInputScreen extends StatefulWidget {
  const MoodInputScreen({Key? key}) : super(key: key);

  @override
  State<MoodInputScreen> createState() => _MoodInputScreenState();
}

class _MoodInputScreenState extends State<MoodInputScreen> {
  MoodType? _selectedMood;
  final Set<String> _selectedActivities = {};
  final TextEditingController _noteController = TextEditingController();

  final List<Map<String, dynamic>> _moods = [
    {
      'id': MoodType.awful,
      'label': 'Awful',
      'icon': Icons.sentiment_very_dissatisfied,
      'color': Color(0xFFE5E5E5),
      'textColor': Color(0xFF666666),
    },
    {
      'id': MoodType.bad,
      'label': 'Bad',
      'icon': Icons.sentiment_dissatisfied,
      'color': RetroColors.blue,
      'textColor': Colors.blue[700],
    },
    {
      'id': MoodType.okay,
      'label': 'Okay',
      'icon': Icons.sentiment_neutral,
      'color': RetroColors.lavender,
      'textColor': Colors.purple[700],
    },
    {
      'id': MoodType.good,
      'label': 'Good',
      'icon': Icons.sentiment_satisfied,
      'color': RetroColors.mint,
      'textColor': Colors.green[700],
    },
    {
      'id': MoodType.great,
      'label': 'Great',
      'icon': Icons.sentiment_very_satisfied,
      'color': RetroColors.peach,
      'textColor': RetroColors.orange,
    },
  ];

  final List<Map<String, String>> _activities = [
    {'id': 'work', 'label': 'Work'},
    {'id': 'social', 'label': 'Social'},
    {'id': 'exercise', 'label': 'Exercise'},
    {'id': 'relax', 'label': 'Relax'},
    {'id': 'hobby', 'label': 'Hobby'},
    {'id': 'sleep', 'label': 'Sleep'},
  ];

  void _toggleActivity(String id) {
    setState(() {
      if (_selectedActivities.contains(id)) {
        _selectedActivities.remove(id);
      } else {
        _selectedActivities.add(id);
      }
    });
  }

  Future<void> _handleSave() async {
    if (_selectedMood == null) return;

    try {
      final provider = Provider.of<MoodProvider>(context, listen: false);
      await provider.addMoodEntry(
        mood: _selectedMood!,
        activities: _selectedActivities.toList(),
        note: _noteController.text,
      );

      // Reset form
      setState(() {
        _selectedMood = null;
        _selectedActivities.clear();
        _noteController.clear();
      });

      // Show success toast
      if (mounted) {
        toastification.show(
          context: context,
          type: ToastificationType.success,
          style: ToastificationStyle.flat,
          icon: Icon(Icons.check_circle, color: RetroColors.text),
          title: Text(
            'MOOD SAVED!',
            style: GoogleFonts.pressStart2p(
              fontSize: 12,
              color: RetroColors.text,
            ),
          ),
          description: Text(
            'Your mood has been recorded.',
            style: GoogleFonts.vt323(fontSize: 16, color: RetroColors.gray),
          ),
          alignment: Alignment.topCenter,
          autoCloseDuration: const Duration(seconds: 3),
          backgroundColor: RetroColors.mint,
          foregroundColor: RetroColors.text,
          borderSide: BorderSide(color: Colors.black, width: 3),
          boxShadow: [
            BoxShadow(color: Colors.black, offset: Offset(4, 4), blurRadius: 0),
          ],
          borderRadius: BorderRadius.zero,
          showProgressBar: false,
        );
      }
    } catch (e) {
      debugPrint('Error saving mood: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to save mood. Please try again.'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  Future<void> _showClearDataConfirmation() async {
    return showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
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
                Icon(
                  Icons.warning_amber_rounded,
                  size: 48,
                  color: RetroColors.orange,
                ),
                SizedBox(height: 16),
                Text(
                  'CLEAR ALL DATA?',
                  style: GoogleFonts.pressStart2p(
                    fontSize: 16,
                    color: RetroColors.text,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 16),
                Text(
                  'This action cannot be undone. All your mood entries will be deleted.',
                  style: GoogleFonts.vt323(
                    fontSize: 18,
                    color: RetroColors.gray,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    TextButton(
                      onPressed: () => Navigator.of(context).pop(),
                      child: Text(
                        'CANCEL',
                        style: GoogleFonts.pressStart2p(
                          fontSize: 12,
                          color: RetroColors.gray,
                        ),
                      ),
                    ),
                    RetroButton(
                      onPressed: () async {
                        final provider = Provider.of<MoodProvider>(
                          context,
                          listen: false,
                        );
                        await provider.clearAllData();
                        Navigator.of(context).pop();

                        toastification.show(
                          context: context,
                          type: ToastificationType.info,
                          style: ToastificationStyle.flat,
                          icon: Icon(Icons.delete, color: RetroColors.text),
                          title: Text(
                            'DATA CLEARED',
                            style: GoogleFonts.pressStart2p(
                              fontSize: 12,
                              color: RetroColors.text,
                            ),
                          ),
                          alignment: Alignment.topCenter,
                          autoCloseDuration: const Duration(seconds: 3),
                          backgroundColor: RetroColors.peach,
                          foregroundColor: RetroColors.text,
                          borderSide: BorderSide(color: Colors.black, width: 3),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black,
                              offset: Offset(4, 4),
                              blurRadius: 0,
                            ),
                          ],
                          borderRadius: BorderRadius.zero,
                          showProgressBar: false,
                        );
                      },
                      size: ButtonSize.sm,
                      variant: ButtonVariant
                          .primary, // Using primary which is usually orange/peach
                      child: Text('CLEAR'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final today = DateFormat('EEE, MMM d').format(DateTime.now());

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: Duration(milliseconds: 300),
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
        padding: context.responsiveValue(
          mobile: EdgeInsets.only(top: context.vw(2)),
          tablet: EdgeInsets.only(top: 16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    'How are you?',
                    style: GoogleFonts.pressStart2p(
                      fontSize: context.responsiveFontSize(4.5, 20, 24),
                      color: RetroColors.text,
                      height: 1.2,
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: _showClearDataConfirmation,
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
                      child: Icon(
                        Icons.delete_outline,
                        size: 14,
                        color: RetroColors.text,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(
              height: context.responsiveValue(
                mobile: context.vw(1),
                tablet: 8.0,
              ),
            ),
            Text(
              today,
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

            SizedBox(
              height: context.responsiveValue(
                mobile: context.vw(2),
                tablet: 12.0,
              ),
            ),

            // Mood selector grid
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: _moods.map((mood) {
                final isSelected = _selectedMood == mood['id'];
                return Expanded(
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: context.responsiveValue(
                        mobile: context.vw(0.75),
                        tablet: 4.0,
                      ),
                    ),
                    child: GestureDetector(
                      onTap: () => setState(() => _selectedMood = mood['id']),
                      child: AnimatedScale(
                        scale: isSelected ? 1.1 : 1.0,
                        duration: Duration(milliseconds: 200),
                        child: AnimatedContainer(
                          duration: Duration(milliseconds: 200),
                          child: Column(
                            children: [
                              Container(
                                width: context.responsiveValue(
                                  mobile: context.clampedVw(14, 70),
                                  tablet: 56.0,
                                ),
                                height: context.responsiveValue(
                                  mobile: context.clampedVw(14, 70),
                                  tablet: 56.0,
                                ),
                                decoration: BoxDecoration(
                                  color: isSelected
                                      ? mood['color']
                                      : Colors.white,
                                  border: Border.all(
                                    color: Colors.black,
                                    width: 4,
                                  ),
                                  boxShadow: isSelected
                                      ? [
                                          BoxShadow(
                                            color: Colors.black,
                                            offset: Offset(4, 4),
                                            blurRadius: 0,
                                          ),
                                        ]
                                      : [
                                          BoxShadow(
                                            color: Colors.black,
                                            offset: Offset(2, 2),
                                            blurRadius: 0,
                                          ),
                                        ],
                                ),
                                child: Icon(
                                  mood['icon'],
                                  color: RetroColors.text,
                                  size: context.responsiveValue(
                                    mobile: context.clampedVw(7, 35),
                                    tablet: 28.0,
                                  ),
                                ),
                              ),
                              SizedBox(
                                height: context.responsiveValue(
                                  mobile: context.vw(1),
                                  tablet: 8.0,
                                ),
                              ),
                              Text(
                                mood['label'],
                                style: GoogleFonts.pressStart2p(
                                  fontSize: context.responsiveFontSize(
                                    1.8,
                                    8,
                                    10,
                                  ),
                                  color: isSelected
                                      ? RetroColors.text
                                      : RetroColors.gray,
                                  height: 1.2,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
            SizedBox(
              height: context.responsiveValue(
                mobile: context.vw(4),
                tablet: 24.0,
              ),
            ),

            // Activities
            RetroCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Activities',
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
                  Wrap(
                    spacing: context.responsiveValue(
                      mobile: context.vw(2),
                      tablet: 8.0,
                    ),
                    runSpacing: context.responsiveValue(
                      mobile: context.vw(2),
                      tablet: 8.0,
                    ),
                    children: _activities.map((activity) {
                      final isSelected = _selectedActivities.contains(
                        activity['id'],
                      );
                      return GestureDetector(
                        onTap: () => _toggleActivity(activity['id']!),
                        child: AnimatedContainer(
                          duration: Duration(milliseconds: 200),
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
                            color: isSelected ? RetroColors.text : Colors.white,
                            border: Border.all(color: Colors.black, width: 4),
                            boxShadow: isSelected
                                ? [
                                    BoxShadow(
                                      color: Colors.black,
                                      offset: Offset(3, 3),
                                      blurRadius: 0,
                                    ),
                                  ]
                                : [
                                    BoxShadow(
                                      color: Colors.black,
                                      offset: Offset(2, 2),
                                      blurRadius: 0,
                                    ),
                                  ],
                          ),
                          child: Text(
                            activity['label']!,
                            style: GoogleFonts.pressStart2p(
                              fontSize: context.responsiveFontSize(2.2, 10, 12),
                              color: isSelected
                                  ? Colors.white
                                  : RetroColors.text,
                              height: 1.2,
                            ),
                          ),
                        ),
                      );
                    }).toList(),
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

            // Note input
            RetroCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Note',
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
                  Container(
                    height: context.responsiveValue(
                      mobile: context.clampedVw(30, 200),
                      tablet: 128.0,
                    ),
                    decoration: BoxDecoration(
                      color: RetroColors.gray.withOpacity(0.05),
                      border: Border.all(color: Colors.black, width: 4),
                    ),
                    padding: context.responsiveValue(
                      mobile: EdgeInsets.all(context.vw(3)),
                      tablet: EdgeInsets.all(16),
                    ),
                    child: TextField(
                      controller: _noteController,
                      maxLines: null,
                      expands: true,
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: 'Write your thoughts...',
                        hintStyle: GoogleFonts.vt323(
                          fontSize: context.responsiveFontSize(4, 20, 24),
                          color: RetroColors.gray.withOpacity(0.5),
                          height: 1.2,
                        ),
                      ),
                      style: GoogleFonts.vt323(
                        fontSize: context.responsiveFontSize(4, 20, 24),
                        color: RetroColors.text,
                        height: 1.2,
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

            // Save button
            RetroButton(
              onPressed: _selectedMood != null ? _handleSave : null,
              size: ButtonSize.lg,
              child: Center(child: Text('SAVE')),
            ),
          ],
        ),
      ),
    );
  }
}
