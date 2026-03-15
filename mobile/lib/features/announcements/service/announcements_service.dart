import '../models/announcement.dart';

class AnnouncementsService {
  List<Announcement> getAnnouncements() {
    return [
      Announcement(
        title: 'QR Yoklama Sistemi Güncellendi',
        content:
        'Yeni QR kod doğrulama sistemi aktif edilmiştir. Yoklama alırken güncel uygulamayı kullandığınızdan emin olun.',
        date: DateTime(2025, 3, 5),
      ),
      Announcement(
        title: 'BLM497 Proje Sunum Tarihi',
        content:
        'BLM497 dersi proje sunumları 20 Mart tarihinde yapılacaktır. Sunum sıraları ders hocası tarafından duyurulacaktır.',
        date: DateTime(2025, 3, 3),
      ),
      Announcement(
        title: 'Bilgi Güvenliği Ödev',
        content:
        'Bilgi Güvenliği dersi için verilen ödevin son teslim tarihi 12 Mart olarak güncellenmiştir.',
        date: DateTime(2025, 3, 1),
      ),
    ];
  }
}