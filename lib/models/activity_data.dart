import 'activity_model.dart';

final List<Activity> activities = [
  // Aktivitas untuk Marah
  Activity(
    id: '1',
    title: 'Bluang Kebencian',
    description: 'Tulis semua perasaan marahmu di kertas lalu robek-robek',
    emotion: 'Marah',
    image: 'bluang_kebencian',
    category: 'Ekspresif',
  ),
  Activity(
    id: '2',
    title: 'Menggambar Amarah',
    description: 'Gambarkan perasaan marahmu dengan warna dan bentuk',
    emotion: 'Marah',
    image: 'gambar_marah',
    category: 'Kreatif',
  ),
  Activity(
    id: '3',
    title: 'Tendang dan Remas Bola',
    description: 'Keluar energi dengan menendang dan meremas bola stres',
    emotion: 'Marah',
    image: 'tendang_bola',
    category: 'Fisik',
  ),
  Activity(
    id: '4',
    title: 'Latihan Nafas Ballon',
    description: 'Tarik nafas dalam dan bayangkan seperti mengisi balon',
    emotion: 'Marah',
    image: 'nafas_ballon',
    category: 'Relaksasi',
  ),
  Activity(
    id: '5',
    title: 'Menari penuh Energi',
    description: 'Gerakkan tubuhmu dengan musik yang energik',
    emotion: 'Marah',
    image: 'menari_energi',
    category: 'Fisik',
  ),
  Activity(
    id: '6',
    title: 'Relaksasi',
    description: 'Duduk tenang dan fokus pada pernapasan',
    emotion: 'Marah',
    image: 'relaksasi',
    category: 'Relaksasi',
  ),

  // Aktivitas untuk Senang
  Activity(
    id: '7',
    title: 'Buat Karya Seni',
    description: 'Ekspresikan kebahagiaanmu dengan membuat karya seni',
    emotion: 'Senang',
    image: 'karya_seni',
    category: 'Kreatif',
  ),
  Activity(
    id: '8',
    title: 'Menari Gembira',
    description: 'Tari dengan riang mengikuti irama musik ceria',
    emotion: 'Senang',
    image: 'menari_gembira',
    category: 'Fisik',
  ),
  Activity(
    id: '9',
    title: 'Bagikan Kebahagiaan',
    description: 'Bagikan cerita bahagiamu dengan teman atau keluarga',
    emotion: 'Senang',
    image: 'bagikan_bahagia',
    category: 'Sosial',
  ),

  // Aktivitas untuk Sedih
  Activity(
    id: '10',
    title: 'Menulis Jurnal',
    description: 'Tuliskan perasaan sedihmu untuk melepaskan beban',
    emotion: 'Sedih',
    image: 'jurnal',
    category: 'Ekspresif',
  ),
  Activity(
    id: '11',
    title: 'Meditasi Ringan',
    description: 'Tenangkan pikiran dengan meditasi singkat',
    emotion: 'Sedih',
    image: 'meditasi',
    category: 'Relaksasi',
  ),
  Activity(
    id: '12',
    title: 'Mendengarkan Musik',
    description: 'Dengarkan musik yang menenangkan hati',
    emotion: 'Sedih',
    image: 'musik',
    category: 'Relaksasi',
  ),

  // Aktivitas untuk Takut
  Activity(
    id: '13',
    title: 'Visualisasi Positif',
    description: 'Bayangkan hal-hal positif yang membuatmu nyaman',
    emotion: 'Takut',
    image: 'visualisasi',
    category: 'Relaksasi',
  ),
  Activity(
    id: '14',
    title: 'Bicara dengan Orang Terdekat',
    description: 'Ceritakan ketakutanmu kepada orang yang dipercaya',
    emotion: 'Takut',
    image: 'bicara',
    category: 'Sosial',
  ),

  // Aktivitas untuk Lelah
  Activity(
    id: '15',
    title: 'Peregangan Ringan',
    description: 'Lakukan peregangan untuk mengendurkan otot',
    emotion: 'Lelah',
    image: 'peregangan',
    category: 'Fisik',
  ),
  Activity(
    id: '16',
    title: 'Tidur Siang Sebentar',
    description: 'Istirahat sebentar untuk mengembalikan energi',
    emotion: 'Lelah',
    image: 'tidur',
    category: 'Relaksasi',
  ),

  // Aktivitas untuk Tenang
  Activity(
    id: '17',
    title: 'Membaca Buku',
    description: 'Nikmati ketenangan dengan membaca buku favorit',
    emotion: 'Tenang',
    image: 'membaca',
    category: 'Relaksasi',
  ),
  Activity(
    id: '18',
    title: 'Berjalan-jalan',
    description: 'Nikmati udara segar dengan berjalan santai',
    emotion: 'Tenang',
    image: 'jalan',
    category: 'Fisik',
  ),
];

List<Activity> getActivitiesByEmotion(String emotion) {
  return activities.where((activity) => activity.emotion == emotion).toList();
}