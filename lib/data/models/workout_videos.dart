class WorkoutVideo {
  const WorkoutVideo({
    required this.title,
    required this.duration,
    required this.embedUrl,
  });

  final String title;
  final String duration;
  final String embedUrl;
}

// Сюда вставляем сами ссылки
const workoutVideos = [
  WorkoutVideo(
    title: 'Утренняя зарядка',
    duration: '10 мин',
    embedUrl: 'https://rutube.ru/play/embed/8376572d800109b239225cdea74ac865/',
  ),
  WorkoutVideo(
    title: 'Растяжка и подвижность',
    duration: '11 мин',
    embedUrl: 'https://rutube.ru/play/embed/94213d487f3e8961701359f7273e0931/',
  ),
  WorkoutVideo(
    title: 'Мягкая тренировка на всё тело',
    duration: '12 мин',
    embedUrl: 'https://rutube.ru/play/embed/6ffe239858d765ce6424b9e06d0c3160/',
  ),
  WorkoutVideo(
    title: 'Пилатес для начинающих',
    duration: '15 мин',
    embedUrl: 'https://rutube.ru/play/embed/bb3e67b3ee2b55ddc76bb987d9faa6a6/',
  ),
  WorkoutVideo(
    title: 'Большая тренировкка на всё тело',
    duration: '30 мин',
    embedUrl: 'https://vk.ru/video_ext.php?oid=-203029839&id=456240942&hash=4560489e666754be&hd=1',
  ),
];
