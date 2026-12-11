import 'package:fitapp/data/workout_videos.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';

class WorkoutVideoScreen extends StatefulWidget {
  const WorkoutVideoScreen({super.key, required this.video});

  final WorkoutVideo video;

  @override
  State<WorkoutVideoScreen> createState() => _WorkoutVideoScreenState();
}

class _WorkoutVideoScreenState extends State<WorkoutVideoScreen> {
  bool _isLoading = true;
  bool _hasError = false;
  int _attempt = 0;

  void _retry() {
    setState(() {
      // Новый ключ пересоздаёт WebView и загружает ролик заново.
      _attempt++;
      _isLoading = true;
      _hasError = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final supportsPlayer =
        !kIsWeb &&
        (defaultTargetPlatform == TargetPlatform.windows ||
            defaultTargetPlatform == TargetPlatform.android ||
            defaultTargetPlatform == TargetPlatform.iOS ||
            defaultTargetPlatform == TargetPlatform.macOS);
    final url = WebUri(widget.video.embedUrl);
    final isYouTube =
        url.host == 'www.youtube.com' || url.host == 'www.youtube-nocookie.com';

    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(middle: Text(widget.video.title)),
      child: SafeArea(
        child: !supportsPlayer
            ? const Center(
                child: Text('На этой платформе встроенный плеер недоступен.'),
              )
            : Stack(
                alignment: Alignment.center,
                children: [
                  Center(
                    child: AspectRatio(
                      aspectRatio: 16 / 9,
                      child: InAppWebView(
                        key: ValueKey(_attempt),
                        initialUrlRequest: URLRequest(
                          url: url,
                          // YouTube ожидает, что встроенный плеер укажет ID приложения.
                          headers: isYouTube
                              ? {'Referer': 'https://com.example.fitapp/'}
                              : null,
                        ),
                        initialSettings: InAppWebViewSettings(
                          allowsInlineMediaPlayback: true,
                          mediaPlaybackRequiresUserGesture: true,
                        ),
                        onLoadStop: (_, _) {
                          if (mounted) setState(() => _isLoading = false);
                        },
                        onReceivedError: (_, request, _) {
                          if (request.isForMainFrame == false) return;
                          if (mounted) setState(() => _hasError = true);
                        },
                        onReceivedHttpError: (_, request, _) {
                          if (request.isForMainFrame != true) return;
                          if (mounted) setState(() => _hasError = true);
                        },
                      ),
                    ),
                  ),
                  if (_hasError)
                    ColoredBox(
                      color: CupertinoColors.systemBackground.resolveFrom(
                        context,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Text('Не удалось загрузить видео.'),
                            CupertinoButton(
                              onPressed: _retry,
                              child: const Text('Повторить'),
                            ),
                          ],
                        ),
                      ),
                    )
                  else if (_isLoading)
                    const IgnorePointer(child: CupertinoActivityIndicator()),
                ],
              ),
      ),
    );
  }
}
