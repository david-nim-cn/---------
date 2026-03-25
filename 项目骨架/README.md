# 勘察云系统 - 项目骨架

> 🚀 勘察云系统（Prospect Cloud）- 工程勘察全生命周期数字化管理平台

## 📋 项目说明

本项目是勘察云系统的**项目骨架**，包含了基础的项目结构、配置文件和示例代码，用于快速启动系统开发。

### 技术栈

#### 后端
- **框架**: Spring Boot 3.2.3
- **语言**: Java 17
- **数据库**: MySQL 8.0 + PostgreSQL 15
- **缓存**: Redis 7.x
- **安全**: Spring Security 6.x + JWT
- **工作流**: Camunda 8.x
- **文档**: Knife4j (OpenAPI 3.0)

#### 移动端
- **框架**: Flutter 3.16+
- **语言**: Dart 3.x
- **状态管理**: Riverpod 2.x
- **本地存储**: Drift 2.x (SQLite)
- **网络请求**: Dio 5.x
- **地图**: 高德地图 Flutter插件

## 📁 项目结构

```
勘察云开发资料整理/
├── 项目骨架/                        # 🆕 生成的项目骨架
│   ├── prospect-cloud/              # Spring Boot后端
│   │   ├── pom.xml                  # Maven配置
│   │   ├── docker/                  # Docker配置
│   │   ├── .env.example             # 环境变量模板
│   │   └── PROJECT_STRUCTURE.md     # 后端结构说明
│   │
│   └── prospect_app/                # Flutter移动端
│       ├── pubspec.yaml             # 依赖配置
│       └── FLUTTER_STRUCTURE.md     # 移动端结构说明
│
├── 数据库脚本/                      # 🆕 生成的数据库脚本
│   ├── 01_mysql_schema.sql          # 数据库DDL脚本
│   └── 02_init_data.sql             # 测试数据脚本
│
├── 勘察云系统需求规格说明书.md       # 📄 业务需求文档
├── 勘察云系统设计说明书.md           # 📄 技术设计文档
└── 编码前准备清单.md                # 📄 准备工作清单
```

## 🚀 快速开始

### 1. 环境准备

#### 必需软件

| 软件 | 版本 | 用途 | 下载地址 |
|------|------|------|---------|
| JDK | 17+ | Java开发 | https://adoptium.net/ |
| Maven | 3.9+ | Java构建 | https://maven.apache.org/download.cgi |
| MySQL | 8.0+ | 数据库 | https://dev.mysql.com/downloads/ |
| Redis | 7.x | 缓存 | https://redis.io/download |
| Flutter | 3.16+ | 移动端开发 | https://flutter.dev/docs/get-started/install |
| Dart | 3.x | Flutter语言 | 随Flutter一起安装 |
| Docker | 24+ | 容器化（可选） | https://www.docker.com/products/docker-desktop/ |
| Docker Compose | 2.23+ | 容器编排（可选） | 随Docker Desktop一起安装 |

#### 推荐IDE

| IDE | 用途 | 下载地址 |
|-----|------|---------|
| IntelliJ IDEA | 后端开发 | https://www.jetbrains.com/idea/download/ |
| VS Code | 全栈开发 | https://code.visualstudio.com/ |
| Android Studio | Android开发 | https://developer.android.com/studio |
| Xcode | iOS开发（仅Mac） | Mac App Store |

### 2. 数据库初始化

#### 方式一：使用Docker Compose（推荐）

```bash
# 进入docker目录
cd 项目骨架/prospect-cloud/docker

# 启动所有服务
docker-compose -f docker-compose-dev.yml up -d

# 查看服务状态
docker-compose -f docker-compose-dev.yml ps

# 查看日志
docker-compose -f docker-compose-dev.yml logs -f mysql
```

#### 方式二：手动安装MySQL

```bash
# 1. 安装MySQL 8.0+
# 下载并安装MySQL Server

# 2. 初始化数据库
mysql -u root -p < 数据库脚本/01_mysql_schema.sql

# 3. 导入测试数据
mysql -u root -p < 数据库脚本/02_init_data.sql
```

### 3. 后端开发环境搭建

#### 3.1 克隆项目骨架

```bash
# 如果还没有创建项目目录，先创建
cd 项目骨架/prospect-cloud

# 项目结构已经在之前的步骤中创建
```

#### 3.2 创建模块目录结构

```bash
# 在prospect-cloud目录下执行
mkdir -p prospect-app/src/main/java/com/luwei/prospect
mkdir -p prospect-app/src/main/resources
mkdir -p prospect-modules/prospect-project/src/main/java/com/luwei/prospect/project
mkdir -p prospect-common/prospect-security/src/main/java/com/luwei/prospect/security
mkdir -p prospect-common/prospect-web/src/main/java/com/luwei/prospect/web
```

#### 3.3 导入到IDE

**IntelliJ IDEA**:
1. File -> Open -> 选择 `prospect-cloud` 目录
2. 等待Maven依赖下载完成
3. 打开 `prospect-app/src/main/java/com/luwei/prospect/ProspectApplication.java`
4. 点击运行按钮或右键 -> Run 'ProspectApplication'

#### 3.4 运行应用

```bash
# 在prospect-cloud目录下执行
cd prospect-app

# Maven运行
mvn spring-boot:run

# 或者直接运行主类
java -jar target/prospect-app-1.0.0.jar
```

#### 3.5 访问应用

- **应用地址**: http://localhost:8080
- **API文档**: http://localhost:8080/doc.html
- **Druid监控**: http://localhost:8080/druid (admin/admin)

**测试账号**:
- 用户名: `admin`
- 密码: `123456`

### 4. 移动端开发环境搭建

#### 4.1 安装Flutter

```bash
# 1. 下载Flutter SDK
# 访问 https://flutter.dev/docs/get-started/install

# 2. 配置环境变量
export PATH="$PATH:/path/to/flutter/bin"

# 3. 验证安装
flutter doctor

# 4. 安装依赖
cd 项目骨架/prospect_app
flutter pub get
```

#### 4.2 运行代码生成

```bash
# 生成代码（freezed、riverpod、json_serializable等）
flutter pub run build_runner build --delete-conflicting-outputs
```

#### 4.3 运行应用

```bash
# 查看可用设备
flutter devices

# 运行应用（选择设备）
flutter run

# 或者指定设备运行
flutter run -d <device_id>

# 热重载（在应用运行时）
# 按 'r' 键热重载
# 按 'R' 键热重启
# 按 'q' 键退出
```

#### 4.4 应用功能

- **登录页面**: 输入用户名和密码登录
- **项目列表**: 查看所有项目
- **钻孔列表**: 查看项目下的钻孔
- **地图展示**: 在地图上查看钻孔位置

### 5. 环境变量配置

```bash
# 1. 复制环境变量模板
cp 项目骨架/prospect-cloud/.env.example 项目骨架/prospect-cloud/.env

# 2. 根据实际情况修改配置
# 编辑 .env 文件，设置数据库连接、Redis连接等

# 3. 在IDE中配置环境变量
# IntelliJ IDEA: Run -> Edit Configurations -> Environment Variables
# 添加: ENV_FILE=项目骨架/prospect-cloud/.env
```

## 📚 开发文档

- [需求规格说明书](../勘察云系统需求规格说明书.md) - 完整的业务需求
- [系统设计说明书](../勘察云系统设计说明书.md) - 详细的技术设计（含70+代码示例）
- [Spring Boot项目结构说明](prospect-cloud/PROJECT_STRUCTURE.md) - 后端结构详解
- [Flutter项目结构说明](prospect_app/FLUTTER_STRUCTURE.md) - 移动端结构详解
- [编码前准备清单](../编码前准备清单.md) - 开发准备工作清单

## 🛠️ 开发工具

### 推荐VS Code插件

```bash
# 通用插件
code --install-extension ms-python.python
code --install-extension ms-vscode.vscode-typescript-next
code --install-extension esbenp.prettier-vscode
code --install-extension dbaeumer.vscode-eslint

# Java开发
code --install-extension redhat.java
code --install-extension vscjava.vscode-java-pack
code --install-extension SonarSource.sonarlint-vscode

# Flutter开发
code --install-extension Dart-Code.flutter
code --install-extension Dart-Code.code-test
code --install-extension Nash.awesome-flutter-snippets
```

### 推荐IntelliJ IDEA插件

- Lombok
- MyBatisX
- Maven Helper
- Rainbow Brackets
- String Manipulation
- Translation
- Alibaba Java Coding Guidelines

## 📝 常用命令

### 后端

```bash
# 清理并重新编译
mvn clean install

# 跳过测试打包
mvn clean package -DskipTests

# 查看依赖树
mvn dependency:tree

# 代码格式化
mvn spotless:apply

# 运行测试
mvn test

# 生成代码（MyBatis-Plus）
mvn mybatis-plus:generator
```

### 移动端

```bash
# 清理构建产物
flutter clean

# 获取依赖
flutter pub get

# 升级依赖
flutter pub upgrade

# 运行测试
flutter test

# 构建APK（Android）
flutter build apk --release

# 构建IPA（iOS）
flutter build ios --release
```

## 🔧 故障排除

### 问题1：Maven依赖下载失败

**解决方案**：
```bash
# 使用阿里云Maven镜像
# 在 ~/.m2/settings.xml 中配置镜像
```

### 问题2：数据库连接失败

**解决方案**：
```bash
# 检查MySQL是否启动
mysql -u root -p

# 检查数据库是否存在
SHOW DATABASES;

# 检查用户权限
SELECT user, host FROM mysql.user;
```

### 问题3：Flutter设备连接失败

**解决方案**：
```bash
# 检查USB调试是否开启
# Android: 设置 -> 开发者选项 -> USB调试
# iOS: Xcode -> Devices -> 检查设备信任

# 查看连接的设备
flutter devices -v
```

## 📖 下一步

### 第一阶段：基础功能开发（Week 1-2）

1. **后端**
   - [ ] 用户认证模块（登录、刷新Token）
   - [ ] 用户管理模块（CRUD）
   - [ ] 角色权限模块（RBAC）
   - [ ] 项目管理模块（CRUD）

2. **移动端**
   - [ ] 登录页面
   - [ ] 项目列表页面
   - [ ] 钻孔列表页面

### 第二阶段：核心业务开发（Week 3-6）

1. **后端**
   - [ ] 钻孔管理模块
   - [ ] 地层管理模块
   - [ ] 工作流引擎集成
   - [ ] 文件上传下载

2. **移动端**
   - [ ] 钻孔表单页面
   - [ ] 地层录入页面
   - [ ] 照片上传功能
   - [ ] 地图展示功能

### 第三阶段：优化和测试（Week 7-8）

1. **性能优化**
2. **单元测试**
3. **集成测试**
4. **UI/UX优化**

## 🤝 贡献指南

1. Fork 本仓库
2. 创建特性分支 (`git checkout -b feature/AmazingFeature`)
3. 提交更改 (`git commit -m 'Add some AmazingFeature'`)
4. 推送到分支 (`git push origin feature/AmazingFeature`)
5. 开启 Pull Request

## 📄 许可证

本项目采用 MIT 许可证 - 详见 [LICENSE](LICENSE) 文件

## 💬 联系方式

- 项目地址：https://github.com/your-org/prospect-cloud
- 问题反馈：https://github.com/your-org/prospect-cloud/issues
- 邮箱：support@prospect.com

---

**🎉 祝您开发愉快！**
