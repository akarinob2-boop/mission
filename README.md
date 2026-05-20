# XiangLanOJ

XiangLanOJ 是一个面向编程教学、练习与在线评测场景的全栈在线判题项目。当前仓库包含 Vue 3 前端、Java 21 / Spring Boot 3 后端、数据库初始化脚本，以及两套 Docker 部署方案。

仓库地址：<https://github.com/Xianglan-Development-Team/XiangLanOJ>

分支工作流说明：[`CONTRIBUTING.md`](./CONTRIBUTING.md)

开发文档：[`DEVELOPMENT.md`](./DEVELOPMENT.md)

正式版本说明：[`RELEASE_v1.0.0.md`](./RELEASE_v1.0.0.md)

## 技术栈

- 前端：Vue 3、TypeScript、Vite、Element Plus、Pinia
- 后端：Java 21、Spring Boot 3、MyBatis-Flex、Sa-Token
- 基础设施：MySQL 8、Redis 7、MinIO、Nginx、Docker
- 评测相关：go-judge、Sandbox 二进制、题目/语言模板初始化脚本

## 仓库结构

```text
.
├── .env.allinone               # All-in-One 部署配置模板实例
├── .env.example                # 全栈 Docker Compose 配置模板
├── deploy-allinone.sh          # All-in-One 单容器部署脚本
├── deploy.sh                   # 全栈 Docker Compose 部署脚本
├── docker-compose.yml          # 根目录全栈编排
├── Dockerfile.allinone         # All-in-One 镜像构建文件
├── docs/
│   ├── img/                    # 文档用图片资源
│   └── svg/                    # 文档用 SVG 资源（如 header.svg）
├── entrypoint.sh               # All-in-One 容器入口脚本
├── nginx.allinone.conf         # All-in-One Nginx 配置
├── nginx.deploy.conf           # 全栈部署 Nginx 配置
├── oj-web/                     # 前端工程
│   ├── env/                    # OJ 模式环境变量
│   ├── nginx/                  # 前端静态部署配置
│   ├── public/                 # 静态资源
│   ├── src/                    # 前端源码
│   ├── package.json
│   └── README.md
└── xianglanoj-api/             # 后端工程
    ├── app/
    │   └── app-oj/             # OJ 应用入口、Dockerfile、运行脚本
    ├── business/
    │   ├── business-oj/        # OJ 核心业务
    │   └── business-system/    # 系统管理业务
    ├── common/                 # 公共模块
    ├── dependencies/           # Maven 依赖管理
    ├── script/                 # 后端部署脚本与 init.sql
    ├── pom.xml
    └── README.md
```

## 部署模式

### 1. 根目录全栈部署

适用于本地或服务器直接启动完整服务栈：

```bash
./deploy.sh
```

相关文件：

- `deploy.sh`
- `docker-compose.yml`
- `.env.example`
- `nginx.deploy.conf`

### 2. All-in-One 单容器部署

适用于将前后端与基础设施打包为单个容器：

```bash
./deploy-allinone.sh
```

相关文件：

- `deploy-allinone.sh`
- `Dockerfile.allinone`
- `.env.allinone`
- `entrypoint.sh`
- `supervisord.conf`
- `nginx.allinone.conf`

### 3. 后端子项目部署

如果只关注后端工程，可使用：

```bash
cd xianglanoj-api/script
bash deploy.sh
```

## 本地开发

### 启动基础设施

```bash
./deploy.sh dev
```

### 启动后端

```bash
cd xianglanoj-api
mvn clean package -DskipTests
mvn -pl app/app-oj spring-boot:run -Dspring-boot.run.profiles=dev
```

### 启动前端

```bash
cd oj-web
pnpm install
pnpm dev
```

## 配置文件

### 根目录

- `.env.example`：全栈 Compose 部署变量模板
- `.env.allinone`：All-in-One 模式变量模板/实例
- `nginx.deploy.conf`：全栈前端反向代理配置
- `nginx.allinone.conf`：单容器模式 Nginx 配置

### 前端

- `oj-web/env/.env.oj`
- `oj-web/env/dev/.env.oj`
- `oj-web/nginx/default.conf`
- `oj-web/nginx.conf`

### 后端

- `xianglanoj-api/script/.env.example`
- `xianglanoj-api/script/init.sql`
- `xianglanoj-api/app/app-oj/src/main/resources/application.yml`
- `xianglanoj-api/app/app-oj/src/main/resources/application-*.yml`
- `xianglanoj-api/app/app-oj/src/main/resources/config/`

## 关键子项目与资源

- 前端工程：[`oj-web/`](./oj-web/)
- 后端工程：[`xianglanoj-api/`](./xianglanoj-api/)
- 后端说明：[`xianglanoj-api/README.md`](./xianglanoj-api/README.md)
- 前端说明：[`oj-web/README.md`](./oj-web/README.md)
- SVG 头图：[`docs/svg/header.svg`](./docs/svg/header.svg)
- 文档图片：[`docs/img/`](./docs/img/)

## 克隆仓库

```bash
git clone https://github.com/Xianglan-Development-Team/XiangLanOJ.git
cd XiangLanOJ
```
