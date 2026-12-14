# 见理 · 成品课库

四年级数学（往后别的科目）的**机制实验成品课**都放在这里。
一节课 = 一个单文件 HTML：打开就能做实验，不联网、不装东西、离线可用。

## 目录结构

~~~
index.html      课程列表站
数学/           数学成品课（文件名带科目）
语文/ 科学/     别的科目（暂空）
~~~

## 一节课怎么自我介绍

每份课件在 <script id="seeli-meta"> 里声明身份：

~~~json
{"id":"u1-2-12","title":"余数不能丢","subject":"数学",
 "covers":["135 ÷ 40","397 ÷ 17"],"lib":"数学/见理-四年级-数学-余数不能丢.html"}
~~~

- **id** 用**题库关卡号**（学习站 lu8010252/math 的题库 id），两边共用一套编号：
  课件 id = 题库关卡号 = 学习站 labs/ 里的文件名
- **covers** 是这节课覆盖哪些题（按题干片段匹配）。学习站据此在错题本里给对应题目挂上「动手拆一拆」，
  题目换版搬家也照样对得上
- **lib** 写自己在课程库里的路径。学习站的同步脚本靠它对账，两边改漂移会被 CI 当场拦住

## 学习站里也有同一个目录页

课程同步到学习站（`lu8010252/math`）后，学习站会自己生成一张目录页 `/labs/`，
首页「🔬 见理实验库」卡片直接进它。所以**学习站用的课不需要另外部署这个站**——
两边内容同源（这里才是原件），要单独上线才需要下面的步骤。

## 怎么上线

站点是纯静态页面，用 nginx 托管，已经打成多平台镜像（linux/amd64 + linux/arm64）：

~~~bash
docker compose pull && docker compose up -d
~~~

镜像地址 ghcr.io/lu8010252/jianli:latest 已经写在 compose 里，默认对外端口 8080，
要改端口就改 compose 的 ports 那一行。CI 每次推代码都会重建并推这个镜像。

想在服务器上自己编译：

~~~bash
docker compose build && docker compose up -d
~~~

## 改了课之后怎么让学习站跟上

1. 推到这个仓库 → CI 自动重建站点镜像（amd64 + arm64）
2. 学习站 lu8010252/math 的 labs/ 是这里的**镜像**：
   - 兜底：学习站 CI 每半小时同步一次，最多 30 分钟内跟上
   - 想立刻：给本仓库加一个 PAT 密钥 MATH_REPO_TOKEN（对 lu8010252/math 有 contents: write 权限），
     之后推课会触发 Sync Courses To Learning Station 工作流直接推过去
3. 服务器上执行 docker compose pull && docker compose up -d 换新镜像
