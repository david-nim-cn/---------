# Flutter项目结构说明

## 目录结构

```
prospect_app/
├── lib/
│   ├── main.dart                    # 应用入口
│   │
│   ├── core/                        # 核心功能层
│   │   ├── config/                   # 配置
│   │   │   ├── app_config.dart       # 应用配置
│   │   │   └── env_config.dart       # 环境配置
│   │   ├── constants/                # 常量
│   │   │   ├── app_constants.dart    # 应用常量
│   │   │   ├── api_constants.dart    # API常量
│   │   │   └── storage_constants.dart # 存储常量
│   │   ├── network/                  # 网络请求
│   │   │   ├── api_client.dart       # API客户端
│   │   │   ├── api_exception.dart    # API异常
│   │   │   ├── api_interceptor.dart  # API拦截器
│   │   │   └── dio_client.dart       # Dio客户端
│   │   ├── storage/                  # 本地存储
│   │   │   ├── database.dart         # Drift数据库
│   │   │   ├── secure_storage.dart   # 安全存储
│   │   │   └── shared_pref.dart      # SharedPreferences
│   │   ├── utils/                    # 工具类
│   │   │   ├── date_utils.dart       # 日期工具
│   │   │   ├── validators.dart       # 验证器
│   │   │   └── log_utils.dart        # 日志工具
│   │   └── theme/                    # 主题
│   │       ├── app_theme.dart        # 应用主题
│   │       └── colors.dart           # 颜色定义
│   │
│   ├── data/                         # 数据层
│   │   ├── models/                   # 数据模型
│   │   │   ├── project_model.dart    # 项目模型
│   │   │   ├── hole_model.dart       # 钻孔模型
│   │   │   └── user_model.dart       # 用户模型
│   │   ├── repositories/             # 仓库实现
│   │   │   ├── project_repository_impl.dart
│   │   │   └── auth_repository_impl.dart
│   │   └── datasources/              # 数据源
│   │       ├── remote/               # 远程数据源
│   │       │   ├── project_remote_datasource.dart
│   │       │   └── auth_api_service.dart
│   │       └── local/                # 本地数据源
│   │           ├── project_local_datasource.dart
│   │           └── auth_dao.dart
│   │
│   ├── domain/                       # 领域层
│   │   ├── entities/                 # 实体
│   │   │   ├── project.dart          # 项目实体
│   │   │   ├── hole.dart             # 钻孔实体
│   │   │   └── user.dart             # 用户实体
│   │   ├── repositories/             # 仓库接口
│   │   │   ├── project_repository.dart
│   │   │   └── auth_repository.dart
│   │   └── usecases/                 # 用例
│   │       ├── get_projects_usecase.dart
│   │       ├── login_usecase.dart
│   │       └── sync_data_usecase.dart
│   │
│   ├── presentation/                 # 表现层
│   │   ├── pages/                    # 页面
│   │   │   ├── auth/                 # 认证页面
│   │   │   │   ├── login_page.dart
│   │   │   │   └── splash_page.dart
│   │   │   ├── project/              # 项目页面
│   │   │   │   ├── project_list_page.dart
│   │   │   │   ├── project_detail_page.dart
│   │   │   │   └── project_create_page.dart
│   │   │   ├── hole/                 # 钻孔页面
│   │   │   │   ├── hole_list_page.dart
│   │   │   │   ├── hole_detail_page.dart
│   │   │   │   └── hole_form_page.dart
│   │   │   └── home/                 # 首页
│   │   │       └── home_page.dart
│   │   ├── widgets/                  # 组件
│   │   │   ├── common/               # 通用组件
│   │   │   │   ├── app_button.dart
│   │   │   │   ├── app_text_field.dart
│   │   │   │   ├── loading_widget.dart
│   │   │   │   └── empty_widget.dart
│   │   │   ├── project/              # 项目组件
│   │   │   │   └── project_card.dart
│   │   │   └── hole/                 # 钻孔组件
│   │   │       └── hole_card.dart
│   │   ├── providers/                # Riverpod Providers
│   │   │   ├── auth_provider.dart
│   │   │   ├── project_provider.dart
│   │   │   └── hole_provider.dart
│   │   └── routes/                  # 路由
│   │       ├── app_router.dart       # 路由配置
│   │       └── route_constants.dart  # 路由常量
│   │
│   └── l10n/                         # 国际化
│       └── messages_zh-CN.arb        # 中文翻译
│
├── assets/                           # 资源文件
│   ├── images/                       # 图片
│   ├── icons/                        # 图标
│   ├── fonts/                        # 字体
│   └── animations/                   # 动画
│
├── android/                          # Android平台代码
├── ios/                              # iOS平台代码
├── test/                             # 测试代码
├── pubspec.yaml                      # 依赖配置
└── analysis_options.yaml             # 分析配置
```

## 架构说明

### 1. 清洁架构（Clean Architecture）

本项目采用清洁架构，分为三层：

#### 1.1 表现层（Presentation）
- UI组件和页面
- 状态管理（Riverpod）
- 路由导航

#### 1.2 领域层（Domain）
- 业务实体（Entities）
- 用例（UseCases）
- 仓库接口（Repository接口）

#### 1.3 数据层（Data）
- 数据模型（Models）
- 仓库实现（Repository实现）
- 数据源（DataSources）

### 2. 状态管理（Riverpod）

```dart
// Provider示例
@riverpod
class Auth extends _$Auth {
  @override
  AuthState build() {
    return const AuthState();
  }

  Future<void> login(String username, String password) async {
    state = state.copyWith(status: AuthStatus.loading);
    // 登录逻辑
  }
}

// 使用Provider
class LoginPage extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authProvider);
    return Text('用户：${authState.user?.username}');
  }
}
```

### 3. 路由（GoRouter）

```dart
// 路由配置
final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/splash',
    routes: [
      GoRoute(
        path: '/splash',
        builder: (context, state) => const SplashPage(),
      ),
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: '/home',
        builder: (context, state) => const HomePage(),
      ),
    ],
  );
});
```

### 4. 本地存储（Drift）

```dart
// 数据库定义
@DriftDatabase(tables: [Projects, Holes])
class AppDatabase extends _$AppDatabase {
  AppDatabase(QueryExecutor e) : super(e);

  @override
  int get schemaVersion => 1;
}

// 使用数据库
final database = AppDatabase(createExecutor());
final projects = database.select(projects).get();
```

## 开发规范

### 1. 代码规范

#### 1.1 Dart代码风格
- 遵循[Effective Dart](https://dart.dev/guides/language/effective-dart)
- 使用`dart format`格式化代码
- 使用`dart analyze`进行静态分析

#### 1.2 命名规范
```dart
// 类名：大驼峰
class ProjectCard extends StatelessWidget {}

// 变量和方法名：小驼峰
final projectList = [];
void getProjects() {}

// 私有成员：下划线前缀
void _loadData() {}

// 常量：小驼峰
const maxRetryCount = 3;

// 枚举：小驼峰
enum AuthStatus { initial, loading, authenticated, unauthenticated }
```

#### 1.3 文件组织
- 每个文件只包含一个类
- 文件名使用小驼峰
- 按功能模块组织文件

### 2. Widget规范

```dart
// 有状态Widget
class ProjectListPage extends ConsumerStatefulWidget {
  const ProjectListPage({Key? key}) : super(key: key);

  @override
  ConsumerState<ProjectListPage> createState() => _ProjectListPageState();
}

class _ProjectListPageState extends ConsumerState<ProjectListPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('项目列表')),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    // ...
  }
}
```

### 3. 异步处理规范

```dart
// Future和async/await
Future<Project> getProject(int id) async {
  try {
    final response = await apiClient.get('/projects/$id');
    return Project.fromJson(response.data);
  } catch (e) {
    throw ProjectException('获取项目失败: $e');
  }
}

// Stream
Stream<List<Project>> watchProjects() {
  return database.select(database.projects).watch();
}
```

## 快速开始

### 1. 创建目录结构

```bash
# 在prospect_app目录下执行
mkdir -p lib/core/config
mkdir -p lib/core/constants
mkdir -p lib/core/network
mkdir -p lib/core/storage
mkdir -p lib/core/utils
mkdir -p lib/core/theme
mkdir -p lib/data/models
mkdir -p lib/data/repositories
mkdir -p lib/data/datasources/remote
mkdir -p lib/data/datasources/local
mkdir -p lib/domain/entities
mkdir -p lib/domain/repositories
mkdir -p lib/domain/usecases
mkdir -p lib/presentation/pages/auth
mkdir -p lib/presentation/pages/project
mkdir -p lib/presentation/widgets/common
mkdir -p lib/presentation/providers
mkdir -p lib/presentation/routes
mkdir -p assets/images
mkdir -p assets/icons
```

### 2. 初始化Flutter

```bash
# 获取依赖
flutter pub get

# 运行代码生成
flutter pub run build_runner build

# 运行应用
flutter run
```

### 3. 调试应用

```bash
# 查看可用设备
flutter devices

# 运行在特定设备
flutter run -d <device_id>

# 热重载
# 在应用运行时，按 'r' 键热重载
# 按 'R' 键热重启
# 按 'q' 键退出
```

## 下一步

1. 实现核心业务功能
2. 编写单元测试和集成测试
3. 性能优化
4. 打包发布
