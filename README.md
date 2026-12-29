# 学生个人博客系统

[99源码网 · 项目介绍](https://ym.maptoface.com/archives/56984)

博客前台提供文章浏览、图文详情与互动入口。服务端提供内容维护、分类管理和后台页面。前台使用 Vue 和 Vite，后端从 [cms.Application](server/src/main/java/cms/Application.java) 启动。

## 源码导航

| 位置 | 说明 |
| --- | --- |
| [前台工程](web/package.json) | 开发命令、依赖和构建入口 |
| [后台代码](server/src/main/java/cms) | 请求处理、内容服务与数据访问 |
| [服务配置](server/src/main/resources/application.yml) | 数据源、缓存、文件目录及端口 |
| [Maven 配置](server/pom.xml) | Java 版本、依赖坐标和本地依赖路径 |

## 构建前准备

使用 JDK 8、Maven 3 和 MySQL。源码包未附带二进制依赖。请按 POM 的 systemPath 从有权使用的发行包补齐 `server/lib/` 下的文件，缺失时 Maven 无法完成构建。

```text
IKAnalyzer6.0.jar
jai_codec-1.1.3.jar
jai_core-1.1.3.jar
queryUtil-9.3.8.jar
simpleimage-1.2.4.jar
spring-mobile-device-2.0.0.M3.jar
```

## 本地联调

1. 执行下方脚本，设置 `DB_USERNAME`、`DB_PASSWORD`、`JASYPT_ENCRYPTOR_PASSWORD`。为外部目录指定本机可写路径。默认关闭在线安装入口，公开包不包含原站的初始化记录、附件和账号。需要自行准备兼容版本的站点配置、管理员和分类数据。
2. 从 IDE 导入 `server/pom.xml`，启动 cms.Application，检查 8080 端口和数据源日志。
3. 在 `web/.env.development` 写入以下两行。后端地址保留末尾斜杠。在 `web` 下执行 `npm install` 和 `npm run dev`，浏览器打开 Vite 输出的本机地址。

```dotenv
ENV='development'
VITE_API_URL='http://localhost:8080/'
```

建议用本地测试文章验证列表、正文与评论。若图片无法显示，检查资源目录和前端请求地址。

## 数据库初始化

[数据库脚本](schema.sql) 包含 123 张表的结构。在 MySQL 客户端中从仓库根目录执行。

```sql
CREATE DATABASE tribune1 CHARACTER SET utf8mb4;
USE tribune1;
SOURCE schema.sql;
```

## 原项目运行截图

界面来自原系统。空库不含截图中的业务数据。

### 博客内容列表

![博客内容列表](docs/1.jpg)

### 图文详情

![图文详情](docs/2.jpg)

### 后台内容管理

![后台内容管理](docs/3.jpg)

### 图标和分类维护

![图标和分类维护](docs/4.jpg)

## 许可与验证范围

[MIT 许可](LICENSE) 仅适用于自有代码。第三方组件保留原有版权声明和许可。安装步骤根据源码整理，尚未完成完整部署联调。
