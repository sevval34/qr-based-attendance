import 'dart:async';
import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import '../../../core/constants/app_colors.dart';

enum AttendanceResultType { success, deviceMismatch, invalidQr, expired, unknown }

class AttendanceResult {
  final bool ok;
  final String message;
  final String? errorCode;
  final AttendanceResultType type;

  const AttendanceResult({
    required this.ok,
    required this.message,
    required this.type,
    this.errorCode,
  });

  factory AttendanceResult.success() => const AttendanceResult(
    ok: true,
    message: 'Yoklamanız başarıyla alındı.',
    type: AttendanceResultType.success,
  );

  factory AttendanceResult.deviceMismatch() => const AttendanceResult(
    ok: false,
    message: 'Cihaz doğrulanamadı. Kayıtlı cihazınızdan giriş yapın.',
    type: AttendanceResultType.deviceMismatch,
    errorCode: 'DEVICE_MISMATCH',
  );

  factory AttendanceResult.invalidQr() => const AttendanceResult(
    ok: false,
    message: 'QR kod geçersiz. Lütfen tekrar deneyin.',
    type: AttendanceResultType.invalidQr,
    errorCode: 'INVALID_QR',
  );

  factory AttendanceResult.expired() => const AttendanceResult(
    ok: false,
    message: 'QR süresi dolmuş olabilir. Yeni QR isteyin.',
    type: AttendanceResultType.expired,
    errorCode: 'QR_EXPIRED',
  );

  factory AttendanceResult.unknown() => const AttendanceResult(
    ok: false,
    message: 'Bir hata oluştu. Lütfen tekrar deneyin.',
    type: AttendanceResultType.unknown,
    errorCode: 'UNKNOWN',
  );
}

class QrScannerPage extends StatefulWidget {
  const QrScannerPage({super.key});

  @override
  State<QrScannerPage> createState() => _QrScannerPageState();
}

class _QrScannerPageState extends State<QrScannerPage> {
  String? _lastCode;
  bool _processing = false;

  // Mock: bu cihaz kayıtlı mı? (Profildeki "Cihaz Kilidi" ile uyumlu mantık)
  // Backend gelince: device_id kontrolünü sunucu yapacak.
  final bool _mockDeviceIsRegistered = true;

  Future<AttendanceResult> _submitAttendanceMock(String qrContent) async {
    // Simüle network gecikmesi
    await Future.delayed(const Duration(milliseconds: 900));

    // Mock senaryolar:
    if (!_mockDeviceIsRegistered) return AttendanceResult.deviceMismatch();

    // QR içeriğine göre örnek hata üretelim:
    final lower = qrContent.toLowerCase();
    if (lower.contains('invalid')) return AttendanceResult.invalidQr();
    if (lower.contains('expired')) return AttendanceResult.expired();

    // %10 rastgele hata (demo)
    final nowMs = DateTime.now().millisecondsSinceEpoch;
    if (nowMs % 10 == 0) return AttendanceResult.unknown();

    return AttendanceResult.success();
  }

  Future<void> _handleCode(String code) async {
    if (_processing) return;
    if (code == _lastCode) return;

    setState(() {
      _processing = true;
      _lastCode = code;
    });

    // İşleniyor bottom sheet
    if (!mounted) return;
    final sheet = showModalBottomSheet<void>(
      context: context,
      isDismissible: false,
      enableDrag: false,
      showDragHandle: false,
      builder: (_) => const _ProcessingSheet(),
    );

    final result = await _submitAttendanceMock(code);

    // Sheet'i kapat
    if (mounted) {
      Navigator.of(context).pop(); // processing sheet
    }
    await sheet.catchError((_) {});

    if (!mounted) return;

    // Sonuç sheet
    await showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (_) => _ResultSheet(
        code: code,
        result: result,
        onRetry: () {
          Navigator.pop(context); // result sheet
          setState(() {
            _processing = false;
            _lastCode = null;
          });
        },
      ),
    );

    if (mounted) {
      setState(() => _processing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('QR Okut'),
        actions: [
          IconButton(
            tooltip: 'Sıfırla',
            onPressed: () {
              setState(() {
                _lastCode = null;
                _processing = false;
              });
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Tarama sıfırlandı.')),
              );
            },
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: Stack(
              children: [
                MobileScanner(
                  onDetect: (capture) {
                    if (capture.barcodes.isEmpty) return;
                    final value = capture.barcodes.first.rawValue;
                    if (value == null) return;
                    _handleCode(value);
                  },
                ),

                // Üst bilgi bandı
                Positioned(
                  left: 12,
                  right: 12,
                  top: 12,
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Row(
                        children: [
                          const Icon(Icons.info_outline),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              _processing
                                  ? 'QR işleniyor...'
                                  : 'QR kodu kameraya hizalayın.',
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          if (_lastCode != null)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 16),
              child: Row(
                children: [
                  const Icon(Icons.qr_code),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Son okunan: $_lastCode',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _ProcessingSheet extends StatelessWidget {
  const _ProcessingSheet();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 18, 16, 22),
      child: Row(
        children: const [
          SizedBox(
            width: 22,
            height: 22,
            child: CircularProgressIndicator(strokeWidth: 3),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Text(
              'Yoklama alınıyor, lütfen bekleyin...',
              style: TextStyle(fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }
}

class _ResultSheet extends StatelessWidget {
  final String code;
  final AttendanceResult result;
  final VoidCallback onRetry;

  const _ResultSheet({
    required this.code,
    required this.result,
    required this.onRetry,
  });

  IconData get _icon =>
      result.ok ? Icons.check_circle : Icons.error_outline;

  String get _title => result.ok ? 'Başarılı' : 'Başarısız';

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 22),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                _icon,
                size: 28,
                color: result.ok ? AppColors.success : AppColors.error,
              ),
              const SizedBox(width: 10),
              Text(
                _title,
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(result.message),
          const SizedBox(height: 10),
          if (!result.ok && result.errorCode != null)
            Text(
              'Hata Kodu: ${result.errorCode}',
              style: const TextStyle(color: Colors.grey),
            ),
          const SizedBox(height: 12),
          Text(
            'QR: $code',
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 16),

          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Kapat'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: FilledButton(
                  onPressed: onRetry,
                  child: const Text('Tekrar Dene'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}