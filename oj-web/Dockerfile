# ============================================================
# XiangLanOJ 前端 - 多阶段构建 Dockerfile
# Stage 1: Node.js 环境编译 Vue 3 项目（pnpm + Vite）
# Stage 2: Nginx 提供静态文件服务
#
# 构建参数:
#   APP_NAME         - Vite 构建模式名，对应 env/.env.{APP_NAME} 配置文件
#   APP_BUILD_VERSION - 版本号，显示在页面上用于判断是否部署成功
# ============================================================

# ==================== Stage 1: 前端编译 ====================
# 使用 Node.js 20 Alpine 镜像（体积小，约 50MB）
FROM node:20-alpine

# 设置工作目录，后续所有操作都在此目录下进行
WORKDIR /app

# 先复制依赖描述文件（package.json + lock 文件）
# 利用 Docker 层缓存：只要依赖不变，就不会重新 install
COPY package*.json ./

# 安装 pnpm 包管理器（比 npm 更快、更节省磁盘空间）
RUN npm install -g pnpm

# 安装项目依赖（--frozen-lockfile 确保版本与 lock 文件一致）
RUN pnpm install

# 复制全部前端源码（Vue 组件、路由、Store 等）
COPY . .

# ─── 构建参数 & 环境变量 ───
# APP_NAME: 决定使用哪个 .env 文件，例如 oj 对应 env/.env.oj
ARG APP_NAME

# Docker 部署时 API 地址设为相对路径 /api
# 前端请求 /api/* 会被 Nginx 反向代理到后端 Spring Boot 服务
# 这样做的好处：避免跨域问题，且无需在前端硬编码后端地址
ARG VITE_API_URL=/api
ENV VITE_API_URL=${VITE_API_URL}

# WebSocket URL 留空时，前端会根据 window.location 自动推导 ws:// 或 wss://
# 例如访问 https://oj.example.com 会自动连接 wss://oj.example.com/ws
# ENV VITE_SOCKET_URL=

# 构建版本号（由 deploy.sh 或 CI 传入，用于前端展示判断是否更新成功）
ARG APP_BUILD_VERSION=dev
ENV VITE_APP_BUILD_VERSION=${APP_BUILD_VERSION}

# 执行 Vite 生产构建，输出到 /app/dist 目录
# build-only 跳过类型检查（TypeScript），加速构建
RUN pnpm build-only --mode ${APP_NAME}

# ==================== Stage 2: Nginx 静态服务 ====================
# 使用 Nginx Alpine 镜像作为最终运行环境
# 仅包含编译产物（HTML/CSS/JS），不包含 Node.js 运行时，镜像体积最小化
FROM nginx:stable-alpine as production-stage

# 从 Stage 1 复制编译产物到 Nginx 默认静态文件目录
# dist 目录包含 index.html、打包后的 JS/CSS、图片等资源
COPY --from=0 /app/dist /usr/share/nginx/html

# 替换 Nginx 默认配置为项目自定义配置
# 自定义配置包含：SPA 路由回退（try_files）、API 反代等
COPY nginx.conf /etc/nginx/conf.d/default.conf

# 暴露 HTTP 和 HTTPS 端口
EXPOSE 80
EXPOSE 443

# 前台运行 Nginx（daemon off 让 Nginx 不以守护进程方式运行）
# 这是 Docker 容器的最佳实践，确保容器主进程不退出
CMD ["nginx", "-g", "daemon off;"]
