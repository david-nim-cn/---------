import 'package:flutter/foundation.dart';

/// 应用配置
class AppConfig {
  // 应用信息
  static const String appName = '勘察云';
  static const String appVersion = '1.0.0';

  // 环境配置
  static const Environment environment = Environment.development;

  // API配置
  static const String apiBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'http://localhost:8080/api/v1',
  );

  static const int connectTimeout = 15000; // 15秒
  static const int receiveTimeout = 15000; // 15秒

  // 高德地图配置
  static const String amapAndroidKey = String.fromEnvironment(
    'AMAP_ANDROID_KEY',
    defaultValue: 'YOUR_ANDROID_KEY',
  );

  static const String amapIOSKey = String.fromEnvironment(
    'AMAP_IOS_KEY',
    defaultValue: 'YOUR_IOS_KEY',
  );

  static const String amapWebApiKey = String.fromEnvironment(
    'AMAP_WEB_KEY',
    defaultValue: 'YOUR_WEB_KEY',
  );

  // 阿里云OSS配置
  static const String ossEndpoint = String.fromEnvironment(
    'OSS_ENDPOINT',
    defaultValue: 'oss-cn-shenzhen.aliyuncs.com',
  );

  static const String ossBucketName = String.fromEnvironment(
    'OSS_BUCKET_NAME',
    defaultValue: 'prospect',
  );

  // 其他配置
  static const int pageSize = 20;
  static const int cacheMaxAge = 7; // 天

  // 调试模式
  static bool get isDebugMode {
    return kDebugMode;
  }

  // 打印日志
  static void log(String message) {
    if (isDebugMode) {
      debugPrint('[$appName] $message');
    }
  }
}

/// 环境枚举
enum Environment {
  development,
  staging,
  production,
}

/// 环境扩展
extension EnvironmentExtension on Environment {
  String get name {
    switch (this) {
      case Environment.development:
        return '开发环境';
      case Environment.staging:
        return '测试环境';
      case Environment.production:
        return '生产环境';
    }
  }
}
