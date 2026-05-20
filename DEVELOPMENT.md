# XiangLanOJ Development Guide

## 目标读者

这份文档面向日常参与 XiangLanOJ 开发的成员，重点说明：

- 本地开发入口
- 分支使用方式
- 命名规范
- 提交前检查

如果你只想快速了解分支流转，请先看 [`CONTRIBUTING.md`](./CONTRIBUTING.md)。

## 开发分支基线

日常开发统一以 `dev` 为基线。

开始开发前：

```bash
git checkout dev
git pull
git checkout -b feature/your-topic
```

不要直接基于 `main` 开发常规需求。

## 本地开发启动

### 1. 启动基础设施

```bash
./deploy.sh dev
```

### 2. 启动后端

```bash
cd xianglanoj-api
mvn clean package -DskipTests
mvn -pl app/app-oj spring-boot:run -Dspring-boot.run.profiles=dev
```

### 3. 启动前端

```bash
cd oj-web
pnpm install
pnpm dev
```

## 命名规范

### 分支命名

推荐使用以下格式：

- 新功能：`feature/<topic>`
- 缺陷修复：`fix/<topic>`
- 重构优化：`refactor/<topic>`
- 紧急修复：`hotfix/<topic>`
- 文档更新：`docs/<topic>`

示例：

- `feature/problem-editor`
- `fix/login-redirect`
- `refactor/tenant-switch`
- `hotfix/upload-timeout`
- `docs/deployment-guide`

### 分支命名建议

- 使用小写字母
- 单词之间使用短横线 `-`
- 名称尽量反映单一主题
- 不建议使用中文、空格、无意义缩写

### 提交命名

当前仓库已有历史更接近“英文自然描述”风格，推荐继续保持：

- `Update frontend branding and preserve legacy source compatibility`
- `Refresh root deployment docs and XiangLanOJ branding`
- `Document the main and dev branch workflow`

推荐规则：

- 使用英文
- 一条提交只描述一个明确主题
- 优先写“做了什么 + 为什么”
- 避免 `test`、`update`、`fix` 这类过度模糊的单词单独成句

### 文件与目录命名

### 前端

- Vue 组件文件：`PascalCase.vue`
  - 例如：`ProblemForm.vue`
- 组合函数 / 工具文件：`camelCase.ts`
  - 例如：`useMarkdownEditor.ts`
- 枚举、类型、业务模块名：保持现有项目风格，与所在目录一致

### 后端

- Java 类名：`PascalCase`
- 方法名 / 变量名：`camelCase`
- 包名：保留现有 `com.glowxq.*` 命名空间，暂不做大规模迁移

### 文档

- 仓库级文档：优先使用清晰、稳定的文件名
  - 例如：`README.md`
  - `CONTRIBUTING.md`
  - `DEVELOPMENT.md`
  - `RELEASE_v1.0.0.md`

## 提交前检查

### 前端

```bash
cd oj-web
npm run type-check
npm run build-only -- --mode=oj
```

### 后端（JDK 21）

```bash
cd xianglanoj-api
mvn -DskipTests compile
```

## 合并流程

### 常规开发

```text
feature/* -> dev -> main
fix/*     -> dev -> main
refactor/* -> dev -> main
```

### 紧急修复

如果是线上紧急问题：

```text
main -> hotfix/* -> main
                 -> dev
```

也就是：

1. 从 `main` 切 `hotfix/*`
2. 修复后先回 `main`
3. 再把相同修复同步回 `dev`

## 不建议的做法

- 不要在 `main` 上直接开发日常需求
- 不要把多个不相关主题混在一个功能分支里
- 不要使用没有语义的信息作为分支名或提交名
- 不要在未完成基本验证时直接从 `dev` 发布到 `main`

## 相关文档

- 仓库说明：[`README.md`](./README.md)
- 分支工作流：[`CONTRIBUTING.md`](./CONTRIBUTING.md)
- 当前正式版本说明：[`RELEASE_v1.0.0.md`](./RELEASE_v1.0.0.md)
