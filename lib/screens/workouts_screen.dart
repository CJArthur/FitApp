import 'package:fitapp/data/models/workout_videos.dart';
import 'package:fitapp/screens/workout_video_screen.dart';
import 'package:fitapp/theme/app_theme.dart';
import 'package:flutter/cupertino.dart';

class WorkoutsScreen extends StatelessWidget {
  const WorkoutsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final accent = AppColors.accent.resolveFrom(context);
    final cardColor = AppColors.accentCard.resolveFrom(context);

    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(middle: Text('Тренировки')),
      child: SafeArea(
        child: ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: workoutVideos.length,
          separatorBuilder: (_, _) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            final video = workoutVideos[index];
            return CupertinoButton(
              padding: const EdgeInsets.all(16),
              color: cardColor,
              borderRadius: BorderRadius.circular(14),
              onPressed: () => Navigator.of(context).push(
                CupertinoPageRoute<void>(
                  builder: (_) => WorkoutVideoScreen(video: video),
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    CupertinoIcons.play_circle_fill,
                    color: accent,
                    size: 36,
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          video.title,
                          style: TextStyle(
                            color: CupertinoColors.label.resolveFrom(context),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          video.duration,
                          style: TextStyle(
                            color: CupertinoColors.secondaryLabel.resolveFrom(
                              context,
                            ),
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(CupertinoIcons.chevron_right, color: accent, size: 16),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
