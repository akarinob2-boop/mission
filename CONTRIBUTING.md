# Contributing to XiangLanOJ

本仓库当前采用双主分支工作流：

- `main`：生产分支，只保留可发布、可部署的稳定代码
- `dev`：开发分支，日常功能开发、修复和联调用这个分支集成

如果你需要更完整的开发入口、命名规范和提交前检查，请继续阅读：[`DEVELOPMENT.md`](./DEVELOPMENT.md)

当前正式版本说明：[`RELEASE_v1.0.0.md`](./RELEASE_v1.0.0.md)

## 分支策略

### 生产分支：`main`

- 不直接在 `main` 上开发新功能
- 只从 `dev` 合并经过验证的改动到 `main`
- `main` 用于生产环境发布

### 开发分支：`dev`

- 所有日常开发以 `dev` 为基线
- 新功能、缺陷修复、重构都先进入 `dev`
- `dev` 用于开发环境联调和阶段性集成

## 推荐开发流程

### 1. 从 `dev` 创建功能分支

建议命名：

- `feature/<name>`
- `fix/<name>`
- `refactor/<name>`

示例：

```bash
git checkout dev
git pull
git checkout -b feature/problem-editor
```

### 2. 在功能分支完成开发

提交前建议至少完成以下检查：

```bash
# 前端
cd oj-web
npm run type-check
npm run build-only -- --mode=oj

# 后端（JDK 21）
cd ../xianglanoj-api
mvn -DskipTests compile
```

### 3. 合并回 `dev`

- 功能开发完成后，先合并到 `dev`
- 多个功能先在 `dev` 汇总验证

### 4. 从 `dev` 发布到 `main`

- 当 `dev` 达到发布条件后，再合并到 `main`
- 发布顺序始终保持：`feature/* -> dev -> main`

## 本地常用分支操作

查看本地分支：

```bash
git branch
```

切换到开发分支：

```bash
git checkout dev
```

切换到生产分支：

```bash
git checkout main
```

## 额外说明

- 当前仓库目标是长期只保留两个核心环境分支：`main` 和 `dev`
- 临时分支在合并完成后应及时清理
- 如果需要做紧急线上修复，建议先从 `main` 切出 `hotfix/*`，修复后同步回 `main` 和 `dev`
