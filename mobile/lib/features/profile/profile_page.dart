import 'package:flutter/material.dart';
import '../auth/ui/login_page.dart';
import '../../../core/constants/app_colors.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    // Mock profil bilgisi (backend gelince burası servisten gelecek)
    const studentName = 'Büşra Kart';
    const studentNo = '231106109012';
    const department = 'Bilgisayar Mühendisliği';
    const registeredDevice = 'Bu cihaz kayıtlı ✅'; // mock

    return Scaffold(
      appBar: AppBar(title: const Text('Profil')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Profil kartı
          Card(
            color: AppColors.card,
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(studentName,
                      style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 6),
                  Text('Öğrenci No: $studentNo'),
                  const SizedBox(height: 4),
                  Text(department),
                ],
              ),
            ),
          ),

          const SizedBox(height: 12),

          // Cihaz kilidi kartı
          Card(
            color: AppColors.card,
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Cihaz Kilidi',
                      style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 8),
                  const Text(
                    'Güvenlik için yoklamaya sadece kayıtlı cihazdan katılım sağlanır.',
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      const Icon(Icons.phonelink_lock, color: AppColors.primary),
                      const SizedBox(width: 10),
                      Expanded(child: Text(registeredDevice)),
                    ],
                  ),
                  const SizedBox(height: 10),
                  OutlinedButton.icon(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Backend gelince cihaz değiştirme isteği buradan yapılacak.',
                          ),
                        ),
                      );
                    },
                    icon: const Icon(Icons.sync),
                    label: const Text('Cihaz Değişikliği Talep Et (Mock)'),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 12),

          // Hesap işlemleri
          Card(
            color: AppColors.card,
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.lock),
                  title: const Text('Şifre Değiştir'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const ChangePasswordPage()),
                    );
                  },
                ),
                const Divider(height: 0),
                ListTile(
                  leading: const Icon(Icons.logout),
                  title: const Text('Çıkış Yap'),
                  onTap: () {
                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: const Text('Çıkış Yap'),
                        content: const Text(
                          'Çıkış yapmak istediğinize emin misiniz?',
                        ),
                        actions: [
                          TextButton(
                            onPressed: () {
                              Navigator.pop(context); // dialog kapanır
                            },
                            child: const Text('İptal'),
                          ),
                          ElevatedButton(
                            onPressed: () {
                              Navigator.pop(context);

                              // mock logout
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Çıkış yapıldı (mock).'),
                                  behavior: SnackBarBehavior.floating,
                                  margin: EdgeInsets.only(
                                    left: 16,
                                    right: 16,
                                    bottom: 60, // FAB ile çakışmaması için
                                  ),
                                ),
                              );
                            },
                            child: const Text('Çıkış Yap'),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ChangePasswordPage extends StatefulWidget {
  const ChangePasswordPage({super.key});

  @override
  State<ChangePasswordPage> createState() => _ChangePasswordPageState();
}

class _ChangePasswordPageState extends State<ChangePasswordPage> {
  final _old = TextEditingController();
  final _new1 = TextEditingController();
  final _new2 = TextEditingController();

  @override
  void dispose() {
    _old.dispose();
    _new1.dispose();
    _new2.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Şifre Değiştir')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _old,
              obscureText: true,
              decoration: const InputDecoration(labelText: 'Mevcut Şifre'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _new1,
              obscureText: true,
              decoration: const InputDecoration(labelText: 'Yeni Şifre'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _new2,
              obscureText: true,
              decoration: const InputDecoration(labelText: 'Yeni Şifre (Tekrar)'),
            ),
            const SizedBox(height: 20),
            FilledButton(
              onPressed: () {
                if (_new1.text != _new2.text) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Yeni şifreler eşleşmiyor.')),
                  );
                  return;
                }
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Şifre değiştirildi (mock).')),
                );
                Navigator.pop(context);
              },
              child: const Text('Kaydet'),
            ),
          ],
        ),
      ),
    );
  }
}