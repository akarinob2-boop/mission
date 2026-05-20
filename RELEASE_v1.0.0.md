# XiangLanOJ v1.0.0 Release

## 版本信息

- 产品名称：XiangLanOJ
- 版本号：`v1.0.0`
- 仓库地址：<https://github.com/Xianglan-Development-Team/XiangLanOJ>

## 版本定位

`v1.0.0` 作为当前仓库的第一个正式版本基线，代表以下内容已经完成统一整理：

- 生产分支与开发分支结构明确化（`main` / `dev`）
- 仓库级品牌统一为 `XiangLanOJ`
- 后端目录迁移为 `xianglanoj-api`
- 前端品牌文案、仓库链接、包元数据完成统一
- `GlowOJ` 旧题目来源值兼容保留，新写入统一为 `XiangLanOJ`
- 根目录 README、后端 README、分支工作流文档已经补齐

## 本版本包含的核心内容

### 1. 仓库结构整理

- 根目录文档与部署文件已统一整理
- 后端工程目录已统一为 `xianglanoj-api/`
- 前端工程保持在 `oj-web/`

### 2. 品牌统一

- 页面标题、登录提示、页脚、首页欢迎文案已统一为 `XiangLanOJ`
- 仓库内 GitHub 链接已切换到新仓库地址
- 文档头图与 README 已统一品牌展示

### 3. 前端兼容与验证

- 前端类型检查通过
- 前端生产构建通过
- 旧 `GlowOJ` 来源值在前端展示/编辑链路中已归一化兼容

### 4. 后端兼容与验证

- 后端在 JDK 21 下完成 `mvn -DskipTests compile` 验证通过
- 后端题目来源枚举兼容旧 `GlowOJ` 值
- 语言模板查询兼容 `GlowOJ` / `XiangLanOJ` 双值读取

## 分支基线

当前仓库以以下两个分支作为长期环境分支：

- `main`：生产环境分支
- `dev`：开发环境分支

推荐流程：

```text
feature/* -> dev -> main
fix/*     -> dev -> main
refactor/* -> dev -> main
```

更详细的工作流说明请查看：

- [`CONTRIBUTING.md`](./CONTRIBUTING.md)
- [`DEVELOPMENT.md`](./DEVELOPMENT.md)

## 部署入口

### 根目录全栈部署

```bash
./deploy.sh
```

### All-in-One 单容器部署

```bash
./deploy-allinone.sh
```

### 后端子项目部署

```bash
cd xianglanoj-api/script
bash deploy.sh
```

## 已知兼容策略

- Java 包命名暂时保留 `com.glowxq.*`
- Maven `artifactId` 暂时保留旧值，以避免无关发布/依赖风险
- 数据库名、对象存储桶名、镜像仓库标识维持兼容值
- 历史 SQL 日志记录不做全量品牌重写

## 建议的后续版本方向

- `v1.0.x`：缺陷修复、部署稳定性增强、文档补充
- `v1.1.0`：新增功能或模块级能力增强
- `v2.0.0`：仅在存在不兼容变更时使用
