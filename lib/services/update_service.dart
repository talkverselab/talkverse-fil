import 'package:package_info_plus/package_info_plus.dart';
import '../core/l10n.dart';

/// 앱 버전 표시(프로필·개발 메모). 앱 안 업데이트(GitHub 릴리스 APK 내려받기·설치)는 뺐다 —
/// 스토어판은 스토어가 업데이트한다(외부 리뷰 12-13, Play 정책 REQUEST_INSTALL_PACKAGES).
class UpdateService {
  UpdateService._();
  static final UpdateService instance = UpdateService._();

  int _currentBuild = 0;
  String _currentVersion = '';

  int get currentBuild => _currentBuild;
  String get currentVersion => _currentVersion;

  String get currentText => _currentVersion.isEmpty
      ? tr('확인 중')
      : trf('{0} · 빌드 {1}', [_currentVersion, _currentBuild]);

  Future<void> loadCurrent() async {
    final info = await PackageInfo.fromPlatform();
    _currentVersion = info.version;
    _currentBuild = int.tryParse(info.buildNumber) ?? 0;
  }
}
