# XiangLanOJ API

`xianglanoj-api/` 是 XiangLanOJ 的后端工程，基于 Java 21、Spring Boot 3、MyBatis-Flex、Sa-Token、go-judge 与 Docker。

## 仓库入口

```bash
git clone https://github.com/Xianglan-Development-Team/XiangLanOJ.git
cd XiangLanOJ/xianglanoj-api
```

## 目录结构

```text
xianglanoj-api/
├── app/
│   └── app-oj/                 # OJ 应用启动模块、Dockerfile、运行脚本、Sandbox 二进制
├── build/                      # 构建相关配置
├── business/
│   ├── business-oj/            # OJ 核心业务
│   └── business-system/        # 系统管理与平台能力模块
├── common/                     # 公共基础模块
├── dependencies/               # Maven 依赖版本管理
├── script/
│   ├── .env.example            # 后端部署环境变量模板
│   ├── compose-api-oj.sh       # API/OJ 组合脚本
│   ├── deploy.sh               # 后端一键部署脚本
│   ├── docker-compose.yml      # 后端相关服务编排
│   ├── init.sql                # 初始化数据库脚本
│   ├── xianglanoj-oj.sh        # 远端部署辅助脚本
│   └── xianglanoj-oj.yml       # 远端部署 compose 配置
└── pom.xml                     # Maven 聚合工程
```

## 本地开发

### 方式一：使用根目录基础设施

在仓库根目录执行：

```bash
./deploy.sh dev
```

这会启动 MySQL、Redis、MinIO，便于本地联调后端与前端。

### 方式二：手动启动后端

```bash
cd xianglanoj-api
mvn clean package -DskipTests
mvn -pl app/app-oj spring-boot:run -Dspring-boot.run.profiles=dev
```

数据库初始化脚本位于 `script/init.sql`。

## 部署

### 后端子项目一键部署

```bash
cd xianglanoj-api/script
bash deploy.sh
```

脚本会读取 `script/.env.example` 生成 `.env`，编译 Maven 工程并启动 Docker 服务。

### 配置文件

- `script/.env.example`
- `script/docker-compose.yml`
- `app/app-oj/src/main/resources/application.yml`
- `app/app-oj/src/main/resources/application-dev.yml`
- `app/app-oj/src/main/resources/application-local.yml`
- `app/app-oj/src/main/resources/application-preview.yml`
- `app/app-oj/src/main/resources/application-prod.yml`
- `app/app-oj/src/main/resources/config/`

## 访问地址

默认部署完成后可访问：

- API：`http://localhost:7101`
- API 文档：`http://localhost:7101/doc.html`
- MinIO 控制台：`http://localhost:9001`

## 相关资源

- 根目录说明：[`../README.md`](../README.md)
- 前端工程：[`../oj-web/`](../oj-web/)
- 前端说明：[`../oj-web/README.md`](../oj-web/README.md)

## 兼容说明

- Java 包命名仍保留 `com.glowxq.*`，避免无关的大范围命名空间变更。
- Maven 坐标、数据库名、租户 ID、对象存储与镜像仓库标识保持原值，确保现有部署兼容。
- `GlowOJ` 旧题目来源值仍被接受，系统默认展示和新写入使用 `XiangLanOJ`。
