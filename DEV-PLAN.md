# DEV-PLAN.md — 爱尔兰钓鱼俱乐部平台

> 生成日期：2026-06-04
> 文档来源：市场调研报告（Angling Ireland、Fishbrain、Fishing Planet 等竞品分析）+ 用户需求对话

---

## 一、项目概述

**项目名称（暂定）：** CastIreland  
**定位：** 爱尔兰首个游戏化钓鱼会员平台  
**目标用户：** 爱尔兰本地钓鱼爱好者 + 来爱尔兰钓鱼的国际游客（含华人群体）  
**核心差异化：** 游戏化鱼册收集系统 + 会员制 + 旅行团变现，三件事同时做好  

---

## 二、HTML 原型页面清单（Phase 0 — 当前阶段）

| 文件 | 用途 | 语言 | 状态 |
|------|------|------|------|
| `pitch.html` | 项目销售提案（向最终客户展示价值与ROI） | 中文 | ✅ 待生成 |
| `index.html` | 网站首页 mockup | 英文 | ✅ 待生成 |
| `fish-codex.html` | 鱼册收集系统 mockup | 英文 | ✅ 待生成 |
| `membership.html` | 会员定价页 mockup | 英文 | ✅ 待生成 |

客户确认 HTML 视觉/功能范围后，进入 Phase 1 实际开发。

---

## 三、技术栈

| 层级 | 技术 |
|------|------|
| 框架 | Next.js 14（App Router） |
| 数据库 ORM | Prisma |
| 数据库 | PostgreSQL（Neon 云托管） |
| UI 样式 | Tailwind CSS |
| UI 组件 | shadcn/ui |
| 语言 | TypeScript |
| 文件存储 | Cloudflare R2（钓获照片） |
| 地图 | Mapbox GL JS |
| 认证 | NextAuth.js（支持 Google/Facebook 社交登录） |
| 邮件 | Resend |
| 支付 | Stripe（会员订阅） |
| 图表 | Recharts |

---

## 四、功能模块拆解（按开发优先级）

### Phase 1 — MVP（核心可用）约 8 周

#### M1. 认证系统
- 邮箱注册 + 登录
- Google / Facebook 社交登录
- JWT 会话管理
- 用户基本档案（头像、用户名、所在郡）

#### M2. 鱼种图鉴
- 135 种爱尔兰鱼种数据库（淡水 + 海水 + 洄游）
- 每种鱼：中英文名、拉丁名、描述、最佳钓季、推荐钓法、标本重量（ISFC 标准）
- 分类筛选（淡水/海水/洄游/稀有度）
- 搜索功能

#### M3. 钓获日志
- 上传钓获照片（自动压缩，Cloudflare R2 存储）
- 记录字段：鱼种、重量（kg）、长度（cm）、钓点位置、日期、使用钓具、天气条件
- 私密/公开切换
- 个人日志列表与统计

#### M4. 热门钓点地图
- Mapbox 交互地图
- 标注点：湖泊、河流、海岸钓点
- 每个钓点信息：推荐鱼种、最佳季节、许可证要求、难度评级、用户评分
- 用户可提交新钓点（审核后上线）

#### M5. 旅行团展示
- 旅行团卡片列表（图片、名称、时长、价格、名额、向导介绍）
- 详情页（行程、费用包含、注意事项）
- 联系/预订表单（邮件转发给向导）
- 管理员后台：增删改旅行团信息

#### M6. 基础会员系统
- 三级会员（Explorer / Angler / Master）
- Stripe 订阅集成（月付/年付）
- 会员权益门控（部分功能需付费）
- 会员到期提醒邮件

---

### Phase 2 — 游戏化系统（核心差异化）约 6 周

#### G1. 鱼册收集系统（Fish Codex）
- 每个会员独立鱼册进度
- 五个解锁状态：未发现（灰色剪影）→ 已见过 → 已钓获 → 达标鱼 → 纪录挑战者
- 上传钓获记录后自动触发解锁动画
- 收集进度统计：XX/135 种已解锁
- 鱼册完成度百分比展示

#### G2. 成就徽章系统
- 20 个初始成就（覆盖首次钓获、物种多样、尺寸挑战、地理探索、社区贡献等维度）
- 每个成就三阶段递进（铜/银/金）
- 解锁时推送通知 + 页面弹窗动画
- 成就展示在个人主页

#### G3. XP 积分系统
- 积分触发事件：上传钓获、解锁新鱼种、获得成就、撰写钓点评价、连续登录
- 积分公式：基础分（鱼重 g）× 稀有系数（1.0–3.0）× 季节加成
- 积分等级：10 个级别（Beginner → Legend）
- 年度积分重置（月度积分榜用，全年累计积分另存）

#### G4. 排行榜系统
- 五种榜单：物种多样榜、最大单鱼榜（按鱼种分类）、月度积分榜、本地郡榜、俱乐部内榜
- 月度榜每月 1 日自动重置
- 前 3 名特殊视觉标识（金银铜）
- 个人排名实时显示

---

### Phase 3 — 高级功能（付费会员专属）约 4 周

#### P1. 数据分析仪表板
- 个人钓获趋势图（月度/年度）
- 最佳钓鱼时段分析（结合历史钓获时间）
- 天气关联分析（哪种天气钓得最好）
- 鱼种分布热力图

#### P2. 高级地图功能
- 离线地图下载
- 私人钓点标记（仅自己可见）
- 钓点历史钓获数据叠加

#### P3. 俱乐部系统
- 创建/加入钓鱼俱乐部
- 俱乐部内排行榜
- 俱乐部成员管理
- 俱乐部活动/赛事公告

---

## 五、数据库 Schema 设计

```prisma
// 用户
model User {
  id            String   @id @default(cuid())
  email         String   @unique
  username      String   @unique
  displayName   String?
  avatarUrl     String?
  county        String?          // 所在郡
  bio           String?
  membershipTier MembershipTier  @default(EXPLORER)
  membershipExpiresAt DateTime?
  totalXP       Int      @default(0)
  createdAt     DateTime @default(now())
  
  catches       Catch[]
  achievements  UserAchievement[]
  codexEntries  CodexEntry[]
  subscriptions Subscription[]
}

enum MembershipTier {
  EXPLORER     // 免费
  ANGLER       // €45/年
  MASTER       // €99/年
}

// 鱼种图鉴
model FishSpecies {
  id              String   @id @default(cuid())
  nameEn          String   @unique
  nameZh          String?
  nameLatin       String
  category        FishCategory  // FRESHWATER / SALTWATER / MIGRATORY
  rarity          Int      // 1-5，稀有度系数
  specimenWeight  Float?   // 爱尔兰 ISFC 标本最低重量(kg)
  irishRecord     Float?   // 爱尔兰纪录重量(kg)
  description     String   @db.Text
  habitat         String
  bestSeason      String   // 最佳钓季
  techniques      String   // 推荐钓法
  imageUrl        String?
  isProtected     Boolean  @default(false)
  xpValue         Int      @default(100)  // 首次钓获获得的XP
  
  catches         Catch[]
  codexEntries    CodexEntry[]
}

// 钓获日志
model Catch {
  id          String   @id @default(cuid())
  userId      String
  speciesId   String
  weight      Float?   // kg
  length      Float?   // cm
  locationId  String?
  locationName String?
  latitude    Float?
  longitude   Float?
  caughtAt    DateTime
  photoUrls   String[]
  technique   String?
  weatherNote String?
  isPublic    Boolean  @default(true)
  xpEarned    Int      @default(0)
  createdAt   DateTime @default(now())
  
  user        User     @relation(fields: [userId], references: [id])
  species     FishSpecies @relation(fields: [speciesId], references: [id])
}

// 鱼册条目
model CodexEntry {
  id          String   @id @default(cuid())
  userId      String
  speciesId   String
  status      CodexStatus @default(SPOTTED)
  bestWeight  Float?
  firstCaughtAt DateTime?
  isSpecimen  Boolean  @default(false)  // 达到 ISFC 标本重量
  isRecord    Boolean  @default(false)  // 超越爱尔兰纪录
  
  user        User     @relation(fields: [userId], references: [id])
  species     FishSpecies @relation(fields: [speciesId], references: [id])
  @@unique([userId, speciesId])
}

enum CodexStatus {
  SPOTTED    // 已见过（其他人钓到）
  CAUGHT     // 已钓获
  SPECIMEN   // 达标（超 ISFC 标本重量）
  RECORD     // 纪录挑战者
}

// 成就定义
model Achievement {
  id          String   @id @default(cuid())
  slug        String   @unique
  nameEn      String
  nameZh      String
  description String
  category    String
  tier        AchievementTier  @default(BRONZE)
  condition   Json     // 触发条件 JSON
  xpReward    Int      @default(50)
  badgeImageUrl String?
  
  userAchievements UserAchievement[]
}

enum AchievementTier { BRONZE SILVER GOLD }

model UserAchievement {
  userId        String
  achievementId String
  earnedAt      DateTime @default(now())
  
  user          User     @relation(fields: [userId], references: [id])
  achievement   Achievement @relation(fields: [achievementId], references: [id])
  @@id([userId, achievementId])
}

// 钓点
model FishingLocation {
  id          String   @id @default(cuid())
  name        String
  county      String
  type        LocationType  // LAKE / RIVER / SEA_SHORE / SEA_BOAT
  latitude    Float
  longitude   Float
  description String?
  licenseRequired String?  // 许可证说明
  species     String[]     // 主要鱼种
  difficulty  Int      // 1-5
  rating      Float    @default(0)
  reviewCount Int      @default(0)
  isVerified  Boolean  @default(false)
  createdAt   DateTime @default(now())
}

// 旅行团
model FishingTour {
  id          String   @id @default(cuid())
  title       String
  description String   @db.Text
  county      String
  duration    String   // "半日 / 全日 / 3天"
  price       Float    // 每人基础价
  maxGuests   Int
  guideId     String?
  guideName   String
  guideContact String
  imageUrls   String[]
  targetSpecies String[]
  includes    String[]
  isActive    Boolean  @default(true)
  createdAt   DateTime @default(now())
}

// 订阅
model Subscription {
  id              String   @id @default(cuid())
  userId          String
  stripeSubId     String   @unique
  tier            MembershipTier
  status          String   // active / canceled / past_due
  currentPeriodStart DateTime
  currentPeriodEnd   DateTime
  
  user            User     @relation(fields: [userId], references: [id])
}
```

---

## 六、页面路由清单

### 公开页面
| 路由 | 说明 |
|------|------|
| `/` | 首页 |
| `/explore` | 探索（钓获动态流） |
| `/species` | 鱼种图鉴（公开浏览） |
| `/species/[slug]` | 鱼种详情页 |
| `/locations` | 钓点地图 |
| `/locations/[id]` | 钓点详情 |
| `/tours` | 旅行团列表 |
| `/tours/[id]` | 旅行团详情 |
| `/leaderboard` | 排行榜（公开查看） |
| `/membership` | 会员定价页 |
| `/auth/login` | 登录 |
| `/auth/register` | 注册 |

### 会员专属页面
| 路由 | 最低等级 | 说明 |
|------|----------|------|
| `/codex` | ANGLER | 我的鱼册 |
| `/catches/new` | ANGLER | 上传钓获 |
| `/catches` | ANGLER | 我的钓获记录 |
| `/achievements` | ANGLER | 我的成就 |
| `/profile` | EXPLORER | 个人主页 |
| `/analytics` | MASTER | 数据分析仪表板 |

### API 路由
| 路由 | 方法 | 说明 |
|------|------|------|
| `/api/auth/[...nextauth]` | * | NextAuth 处理 |
| `/api/catches` | GET/POST | 钓获记录列表/创建 |
| `/api/catches/[id]` | GET/PUT/DELETE | 钓获记录详情 |
| `/api/species` | GET | 鱼种列表 |
| `/api/species/[slug]` | GET | 鱼种详情 |
| `/api/codex` | GET | 我的鱼册 |
| `/api/leaderboard` | GET | 排行榜数据 |
| `/api/locations` | GET/POST | 钓点列表/提交 |
| `/api/tours` | GET | 旅行团列表 |
| `/api/tours/[id]/inquire` | POST | 旅行团询问 |
| `/api/subscriptions/checkout` | POST | Stripe 订阅创建 |
| `/api/webhooks/stripe` | POST | Stripe Webhook |
| `/api/upload` | POST | 图片上传（Cloudflare R2） |
| `/api/admin/*` | * | 管理员 API（需 ADMIN 角色） |

---

## 七、预计风险点

| 风险 | 概率 | 影响 | 应对方案 |
|------|------|------|----------|
| 鱼种图片版权 | 高 | 中 | 使用 Wikimedia Commons CC 授权图片，或委托插画师绘制 SVG |
| 地图 API 费用 | 中 | 中 | Mapbox 有免费额度（50K加载/月），低流量期无费用 |
| 用户上传的钓获真实性 | 中 | 低 | Phase 1 信任用户；Phase 2 可引入社区举报+审核机制 |
| Stripe 爱尔兰税务 | 中 | 高 | 需配置 VAT 23%（爱尔兰标准税率），Stripe 可自动处理 |
| 爱尔兰语本地化需求 | 低 | 低 | Phase 1 仅英文；如需 Irish 语，i18n 预留 |
| Fishing Planet 类似的游戏化体验期望过高 | 中 | 中 | 提前说明这是信息平台+轻度游戏化，非游戏 |

---

## 八、开发时间线（Phase 1+2）

```
Week 1-2   项目初始化、认证系统、基础数据库
Week 3-4   鱼种图鉴、钓获日志
Week 5-6   地图、旅行团展示
Week 7-8   会员系统、Stripe 集成、Phase 1 测试
Week 9-10  鱼册收集、成就系统
Week 11-12 XP 积分、排行榜
Week 13-14 数据仪表板、优化、Phase 2 测试
Week 15    上线准备、GCP Cloud Run 部署
```

---

## 九、待确认事项

1. **网站名称**：CastIreland（暂定）是否合适？
2. **部署目标**：GCP Cloud Run，需 Project ID 和 Region
3. **数据库**：Neon PostgreSQL（推荐）还是自托管？
4. **支付**：Stripe 账户是否已注册？需要爱尔兰公司主体
5. **鱼种图片**：自行准备还是由开发方采购/绘制？
6. **旅行团数据**：初始几条旅行团信息由谁提供？
7. **双语需求**：是否需要中英双语（面向华人游客）？
