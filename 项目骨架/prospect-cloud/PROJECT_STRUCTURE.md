# Spring Boot项目结构说明

## 目录结构

```
prospect-cloud/
├── prospect-api/                    # API网关模块
│   └── pom.xml
│
├── prospect-app/                    # 应用启动模块
│   ├── src/
│   │   └── main/
│   │       ├── java/
│   │       │   └── com/luwei/prospect/
│   │       │       └── ProspectApplication.java  # 主启动类
│   │       └── resources/
│   │           ├── application.yml              # 主配置文件
│   │           ├── application-dev.yml          # 开发环境配置
│   │           ├── application-test.yml         # 测试环境配置
│   │           ├── application-prod.yml         # 生产环境配置
│   │           ├── logback-spring.xml           # 日志配置
│   │           └── banner.txt                   # 启动横幅
│   └── pom.xml
│
├── prospect-modules/                # 业务模块
│   ├── prospect-project/            # 项目管理模块
│   │   ├── pom.xml
│   │   └── src/main/java/
│   │       └── com/luwei/prospect/project/
│   │           ├── domain/         # 领域模型（实体）
│   │           ├── application/    # 应用服务（业务逻辑）
│   │           ├── infrastructure/ # 基础设施
│   │           └── interfaces/     # 接口层（Controller、DTO）
│   │
│   ├── prospect-hole/               # 钻孔管理模块
│   ├── prospect-stratum/            # 地层管理模块
│   ├── prospect-workflow/           # 工作流模块
│   ├── prospect-user/               # 用户管理模块
│   └── prospect-system/             # 系统管理模块
│
├── prospect-common/                 # 公共组件
│   ├── prospect-security/           # 安全组件
│   │   ├── pom.xml
│   │   └── src/main/java/
│   │       └── com/luwei/prospect/security/
│   │           ├── config/         # 安全配置
│   │           ├── filter/         # 过滤器
│   │           ├── handler/        # 处理器
│   │           ├── utils/          # 工具类
│   │           └── annotation/     # 自定义注解
│   │
│   ├── prospect-web/                # Web组件
│   │   ├── pom.xml
│   │   └── src/main/java/
│   │       └── com/luwei/prospect/web/
│   │           ├── config/         # Web配置
│   │           ├── interceptor/    # 拦截器
│   │           ├── rest/           # REST封装
│   │           └── exception/      # 异常处理
│   │
│   ├── prospect-cache/              # 缓存组件
│   ├── prospect-orm/                # ORM组件
│   ├── prospect-file/               # 文件组件
│   ├── prospect-mq/                 # 消息队列组件
│   └── prospect-utils/              # 工具类
│
├── prospect-infrastructure/         # 基础设施
│   ├── prospect-persistence/        # 持久化
│   ├── prospect-redis/              # Redis
│   ├── prospect-oss/                # 对象存储
│   └── prospect-monitor/            # 监控
│
├── prospect-bom/                    # BOM依赖管理
│   └── pom.xml
│
├── docker/                          # Docker配置
│   ├── Dockerfile
│   └── docker-compose.yml
│
├── k8s/                             # Kubernetes配置
│   ├── base/
│   └── overlays/
│
└── pom.xml                          # 父POM
```

## 模块说明

### 1. prospect-app（应用启动模块）
- 职责：Spring Boot应用启动入口
- 依赖：所有业务模块和公共组件
- 配置：application.yml

### 2. prospect-modules（业务模块）
每个业务模块采用DDD（领域驱动设计）分层架构：

#### 2.1 domain层（领域模型）
```java
// 领域实体（Entity）
@Entity
@Table(name = "project")
public class Project {
    @Id
    private Long id;
    private String projectNo;
    // ...
}
```

#### 2.2 application层（应用服务）
```java
// 应用服务（Service）
@Service
public class ProjectService {
    public ProjectDTO createProject(ProjectCreateCommand command) {
        // 业务逻辑
    }
}
```

#### 2.3 interfaces层（接口层）
```java
// 控制器（Controller）
@RestController
@RequestMapping("/api/v1/projects")
public class ProjectController {
    @PostMapping
    public ApiResponse<ProjectDTO> createProject(@RequestBody ProjectCreateCommand command) {
        // ...
    }
}
```

#### 2.4 infrastructure层（基础设施）
- Repository实现
- 外部服务适配器
- 数据访问对象

### 3. prospect-common（公共组件）

#### 3.1 prospect-security（安全组件）
- Spring Security配置
- JWT工具类
- 认证过滤器
- 权限注解

#### 3.2 prospect-web（Web组件）
- 统一响应格式
- 全局异常处理
- 请求日志拦截器

#### 3.3 prospect-cache（缓存组件）
- Redis配置
- 缓存工具类

## 快速开始

### 1. 创建基础目录结构

```bash
# 在prospect-cloud目录下执行
mkdir -p prospect-app/src/main/java/com/luwei/prospect
mkdir -p prospect-app/src/main/resources
mkdir -p prospect-modules/prospect-project/src/main/java/com/luwei/prospect/project
mkdir -p prospect-common/prospect-security/src/main/java/com/luwei/prospect/security
mkdir -p prospect-common/prospect-web/src/main/java/com/luwei/prospect/web
```

### 2. 在IDE中打开项目
- IntelliJ IDEA：File -> Open -> 选择prospect-cloud目录
- 等待Maven依赖下载完成

### 3. 运行应用
- 运行ProspectApplication.main()方法
- 或使用Maven命令：`mvn spring-boot:run`

### 4. 访问应用
- 应用地址：http://localhost:8080
- API文档：http://localhost:8080/doc.html
- Druid监控：http://localhost:8080/druid（admin/admin）

## 开发规范

### 1. 命名规范
- 包名：全小写，使用点分隔
- 类名：大驼峰（PascalCase）
- 方法名和变量名：小驼峰（camelCase）
- 常量：全大写，下划线分隔

### 2. 注解规范
```java
// Controller
@RestController
@RequestMapping("/api/v1/projects")
@Tag(name = "项目管理", description = "项目相关接口")
public class ProjectController {
}

// Service
@Service
@RequiredArgsConstructor
public class ProjectService {
}

// Repository
public interface ProjectRepository extends JpaRepository<Project, Long> {
}
```

### 3. 异常处理规范
```java
// 自定义业务异常
public class BusinessException extends RuntimeException {
    private final ErrorCode errorCode;
}

// 全局异常处理器
@RestControllerAdvice
public class GlobalExceptionHandler {
    @ExceptionHandler(BusinessException.class)
    public ApiResponse<Void> handleBusinessException(BusinessException e) {
        // ...
    }
}
```

### 4. 日志规范
```java
@Slf4j
@Service
public class ProjectService {
    public void createProject(ProjectCreateCommand command) {
        log.info("创建项目，项目名称：{}", command.getProjectName());
        try {
            // 业务逻辑
        } catch (Exception e) {
            log.error("创建项目失败", e);
            throw e;
        }
    }
}
```

## 下一步

1. 创建各个业务模块的基础结构
2. 实现核心业务功能
3. 编写单元测试
4. 集成Swagger自动生成API文档
