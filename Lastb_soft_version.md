"""
          $$\                 $$\ $$\                               
          $$ |                $$ |$$ |                              
 $$$$$$$\ $$$$$$$\   $$$$$$\  $$ |$$ | $$$$$$$\  $$$$$$\   $$$$$$$\ 
$$  _____|$$  __$$\ $$  __$$\ $$ |$$ |$$  _____|$$  __$$\ $$  _____|
\$$$$$$\  $$ |  $$ |$$$$$$$$ |$$ |$$ |\$$$$$$\  $$$$$$$$ |$$ /      
 \____$$\ $$ |  $$ |$$   ____|$$ |$$ | \____$$\ $$   ____|$$ |      
$$$$$$$  |$$ |  $$ |\$$$$$$$\ $$ |$$ |$$$$$$$  |\$$$$$$$\ \$$$$$$$\ 
\_______/ \__|  \__| \_______|\__|\__|\_______/  \_______| \_______|
                                                                    

"""
个人数字生存指南
基于信息安全和数据安全的思想减少上报敏感数据和保护自身避免算法收割
最好的重装系统方案，无需U盘，无广告，随时想装就装下载系统+重装到C盘即可
安装原版的是为了可以更新，但是更新可以走腾讯管家，且官方有时更新会出问题，所以我一般选无需更新的

一、首先核心是系统了，你是win10的话想上win11判断自己机器是否可以。
https://github.com/rcmaehl/WhyNotWin11/   WhyNotWin11.exe 2mB
结果例子你看看具体可以从以下几个关键项看出“支持”的证据：
架构（核心支持）：第一项“架构 (CPU + OS)”是绿勾，显示“64位 CPU + 64位系统”；第五项“支持 DirectX 12 与 WDDM”也是绿勾（WDDM 3），说明显卡和底层架构完全满足 Win11 运行。
性能与容量（富余）：内存大小（绿勾 128 GB）、可用磁盘容量（绿勾，7个磁盘满足）、CPU核心数（36核72线程）和主频（2300 MHz），实际性能非常强悍，跑系统毫无压力。
CPU 指令集（隐性支持）：虽然第三项“CPU 兼容性”是红叉（因为 Xeon E5-2699 v3 不在微软官方白名单），但结合你“已经是 Win11”的事实，说明它具备 SSE4.2 和 POPCNT 指令集，能过内核硬墙（这就是能装更高版本的关键）。
红叉代表“合规限制”而非“不能跑”：引导方式（Legacy）、磁盘分区（非 GPT）、安全启动（禁用）、TPM（禁用）这四个红叉，只是说明你当前是“绕过安装”状态，这些属于 BIOS/分区设置门槛，不是硬件性能不行。
总结来说：图上绿勾证明了你的硬件性能与架构完全支持，红叉只是官方白名单与安全启动门槛（你已绕过）。所以你才能顺利运行，且未来用 Rufus 等工具绕过仍可装 25H2/26H2

二、下载系统-本机安装EasyRC本地镜像重装这条线，全程不用U盘
1、下载系统
不忘初心 精简版，无更新版
https://www.423down.com/win11
https://appx64.com/os/
https://www.hybase.com/search.asp?m=2&word=%B2%BB%CD%FC%B3%F5%D0%C4
原版
https://www.yyczxt.com/
2、无需U盘，一键加载iso重装系统
从“不需要PE”这个需求出发，最推荐你使用 EasyRC 这款工具。它是一个免费、绿色的软件，可以直接在Windows系统里运行，避免了PE工具可能带来的广告捆绑问题。
⚙️ 工具推荐与对比
工具名称    核心优势    适用场景
EasyRC  操作简单，界面友好，社区普遍评价纯净。 用户口碑较好，是首选的“纯净版”重装工具。
EasyRC：本地运行 → 释放内置精简 PE 到硬盘保留区 → 重启进“本地 PE” → 调用 ISO 里的 install.wim 部署。支持你手头这个第三方 ISO（GHO/WIM/ESD/ISO 全吃），能勾选注入 Intel VMD/NVMe 驱动、关 BitLocker、装完永久暂停更新，且标准版 40MB、离线完整版 1GB，无广告无捆绑。
Hasleo WinToHDD 功能全面，支持“热克隆”系统，内置“创建多安装USB”等高级功能。   功能最全面，除了重装，还能克隆系统、创建多功能启动盘。
CoolReinstall   绿色版无需安装，可以在线下载系统，下载速度很快。    追求极致简便，或希望软件同时提供系统镜像下载的用户。
Ventoy  开源免费，兼容性强，支持多ISO并存。 手边有U盘，追求最通用、最灵活安装方式的用户。
3、EasyRC下载 EasyRCV3.8.13.0 30MB+，功能丰富，无广告，且可以在线安装系统。都是纯净系统 EasyRC.7z
https://firpe.cn/page-196
更新日志
https://firpe.cn/page-609
https://firpe.cn/
参考内容：
https://cloud.tencent.cn/developer/article/2662167?policyId=1004
https://cloud.tencent.cn/developer/article/2646514?policyId=1004

3、其他测试过，有广告 laomaotao 优启通，繁琐
其他方案
[Windows] 无需U盘重装系统工具 Hasleo WinToHDD v7.0.2.2 高级便携版
https://www.hybase.com/pc/windows/927.html
角色定位不同：专业工具 vs 一键型助手
Hasleo WinToHDD：更像一个轻量级的专业工作站。核心优势在于系统克隆，可将操作系统完整复制到新硬盘（如升级SSD），无需重装系统和软件。此外，还能制作多重安装USB启动盘，批量装机时非常方便。
EasyRC：专注于将重装流程封装得极度简单。其宣传的“一键重装”，是针对“普通用户”设计的，最大特点是支持在线重装，能直接下载系统镜像。
核心技术原理不同
两者实现“无需U盘”的路径不同。
Hasleo WinToHDD：采用硬盘直接安装技术。在当前系统中配置好后，软件会智能修改硬盘引导方式，重启后直接从硬盘上的镜像文件引导安装。
EasyRC：本质是PE内核重装。软件内置精简版WinPE环境，类似U盘PE的本地化变体。下载PE配置环境后重启进入，再调用安装程序完成部署，流程更接近传统PE

卸载工具
GeekUninstaller 选这个 
实测 GeekUninstaller 会速度快，支持win自带的插件卸载 7MB
1.6.0.200 
https://geekuninstaller.com/download

网络安全DNS解析安全
Zen 是一款适用于 Windows、macOS 和 Linux 的开源系统级广告拦截器和隐私保护程序。它的工作原理是设置一个代理，拦截来自所有应用程序的 HTTP 请求，并阻止那些投放广告、跟踪监控您的行为、恶意软件和其他不需要的内容的脚本。通过在系统级别运行，Zen 可以防御浏览器扩展无法防御的威胁，例如嵌入桌面应用程序和操作系统组件中的跟踪器。Zen 附带了许多预装的过滤器，而且还可以轻松添加主机文件和 EasyList 样式的过滤器，能够根据特定需求定制保护。
PS：为啥不用adguard，adguard卡网
https://github.com/anfragment/zen

\system_good\Zen.exe

其他增强自行下载
简易的防火墙前端。当你不希望某个“绿色”或“破解”软件有联网行为时，系统自带的防火墙管理太复杂。
https://www.binisoft.org/wfc
文件加密容器 (VeraCrypt)
理由：你的安全策略主要防御在线跟踪和恶意软件，但缺少对本地文件（如合同、证书、密钥、密码库）的静置数据保护。万一电脑丢失或硬盘被直接读取，这些文件就暴露了。
推荐工具：VeraCrypt (开源免费)
https://github.com/veracrypt/VeraCrypt
为了安全，在不同网站使用不同的强密码确实很麻烦。但如果在自己的服务器上部署Bitwarden密码管理器，整个过程就能变得丝滑: 自动生成并存储强密码，多设备同步，还能一键填充。更爽的是，它甚至支持 MFA(Multi-Factor Authentication) 多因素认证，安全性直接拉满
Bitwarden 其实就是一个密码管理器，和 Apple 自带的密码管理工具差不多，提供了密码托管、强密码生成功能。不同的是，Apple 自带的密码管理器，只能在它生态内使用，在 Android 和 Windows 上就很尴尬了，但是 Bitwarden 提供跨平台支持。
就我目前而言，我使用 Bitwarden 的主要原因是:
跨平台同步: 不止于 macOS 和 iOS，还支持 Android、浏览器插件和  Linux 等平台上同步；尤其是浏览器插件，利用快捷键一键填充密码，非常方便。
MFA 多因素认证: 以往的 MFA 都是第三方服务，比如 Google Authenticator，切换到 Bitwarden 后，配合多设备同步， MFA 登录终于不同找手机了。

隐私设置工具，W10Privacy，谨慎
https://www.ghxi.com/wx20260824.html
W10Privacy是一款专为Windows 10/11设计的隐私保护工具，可禁用系统后台数据上传、关闭遥测服务、管理应用权限（如麦克风、摄像头）、拦截大量追踪IP，还可卸载预装系统软件。支持一键配置与导出备份，有效防止微软收集用户行为数据，尤其适合追求隐私安全的用户。虽对性能影响不大，但能带来更强的数据控制感与心理安慰。
W10Privacy-v6.2.0.2-Chs

system_good目录下 任务栏固定 / 桌面快捷方式（Win10/Win11，无需管理员）
路径自适应：脚本在 D:\Program Files\system_good 时，软件根为 D:\Program Files\，自动解析同级子目录
Pin_system_good_to_taskbar.bat     批量固定任务栏
Create_desktop_shortcuts.bat       桌面创建 .lnk（含 OneDrive 桌面）
Pin_taskbar_targets.json           统一清单（改 default 组即可）
Pin_shortcut_common.ps1            公共模块（勿单独运行）

默认双击即处理（本机无对应 exe 则跳过）：
system_good — putty / VirtualDesktopSwitcher / WindowsBatchScriptManager / MediaManage / Keyvol
同级软件 — notepad++ / notepad-- / everything / SublimeText / EditPlus / CCleaner / 7-Zip / WinRAR / UltraEdit / CrystalDiskInfo / WinMemoryCleaner / NetTime / HiBit Startup Manager / PotPlayer
可选参数 — -IncludeOptional（Ditto、StartBack） -IncludeMaintenance（SmartDefrag）
任务栏专用 — -RestartExplorer（Win11 刷新图标） -PinMode FolderOnly（兼容性最好）
桌面专用 — -DesktopOnly（仅用户桌面，不含 OneDrive 路径）

AI装机必备列表
基于本地机器构建AI应用环境
ollama 显卡支持本地大模型
https://ollama.com/download


GithubWinDownTools 打开apps.json看下哪些需要开源下载，主要超过50MB以上的工具

谷歌浏览器 谷歌官方下载的，每次都会拉最新，且支持自动更新
ChromeSetup.exe
->测试用绿色版 但保存的登录信息没了
->使用开源下载器 下载后都不能用
->使用官方最好 适配最强 都可以保留
更新步骤：
打开Chrome，点击右上角三点菜单
选择帮助 > 关于Google Chrome
浏览器将自动检查并安装**143.0.7499.146+**版本
重新启动浏览器应用修复
Chrome必备插件 在底部

主力场景，涵盖办公，家用，个人，外部调用
notepad++、notepad--、SublimeText、Obsidian+CLI
https://www.423down.com/4966.html

编辑器
notepad++ 增加了实用插件，====官方版本直接覆盖====
https://github.com/notepad-plus-plus/notepad-plus-plus/releases/download/v8.9.9.1/npp.8.9.9.1.portable.x64.zip
https://gh-proxy.com/github.com/notepad-plus-plus/notepad-plus-plus/releases/download/v8.9.9.1/npp.8.9.9.1.portable.x64.zip

核心特点：免费开源、语法高亮、多标签编辑，便携免安装，插件扩展能力强，适配远程桌面使用需求
config.xml shortcuts.xml 去除空行 ctrl+k 设置了DirectWrite 默认搜索走chatgpt
Notepad++ 在向日葵远程桌面中显示空白主要是由于渲染引擎冲突导致，具体来说：
DirectWrite 渲染问题：Notepad++ 使用的 DirectWrite 文本渲染技术在远程连接环境下可能无法正确显示内容
无显示器 / 笔记本合盖：当远程主机未连接显示器或笔记本电脑合上盖子时，显卡会进入低负载模式，导致依赖 GPU 加速的应用 (如 Notepad++) 显示异常
分辨率 / 缩放不匹配：远程与本地设备的显示配置差异可能导致 UI 渲染错误
图形界面兼容性：向日葵在捕获和传输某些应用程序界面时可能存在兼容性问题
解决方案
1. 禁用 Notepad++ 的 DirectWrite（推荐）
在远程主机上打开 Notepad++（即使界面空白，可通过点击标题栏区域操作）
按Alt+P打开 "设置→首选项"
切换到 "常用 (MISC)" 选项卡
找到 "Use DirectWrite" 选项，取消勾选
点击 "确定" 并重启 Notepad++
自带插件和已经开发插件集合
https://github.com/bruderstein/PythonScript/releases
https://github.com/bruderstein/PythonScript/releases/download/v3.0.25/PythonScript_Full_3.0.25.0_x64.zip

notepad--
核心特点：体积更小、启动更快，支持语法高亮、代码折叠，低资源占用，操作逻辑贴合中文用户习惯
https://gitee.com/cxasm/notepad--/releases/download/v3.9.1/Notepad--v3.9.1-win10-portable.zip

EditPlus v6.1.939 汉化注册版
核心特点：汉化界面易操作，支持多窗口编辑、语法高亮、代码跳转，自带 FTP 上传，适配基础编程与文本处理
https://pan.quark.cn/s/d586d0925b85

EmEditor pro Version 21.5.2 注册版    目前最新版 的注册是未注册的EmEditor v26.2.1 绿色便携版 https://www.ghxi.com/emeditor.html
https://www.423down.com/7569.html
核心特点：支持超大文件（GB 级）快速打开，多光标编辑、正则表达式功能强大，可自定义界面与快捷键，兼容性强

SublimeText v4215 注册版
核心特点：启动秒开、低资源占用，支持多光标编辑、代码补全，插件库丰富可实现全功能拓展，跨平台适配 Windows/Mac/Linux
更新后报错的话，把这个文件夹删掉，\SublimeText\Data\Packages

UltraEdit 2026.0.0.23 64-bit  v33.0.0.23-x64 注册版  //目录里目前选这个
核心特点：支持十六进制编辑、大文件处理、代码高亮与折叠，自带文件对比、FTP/SFTP，兼容各类编程语言，专业级功能全覆盖
选 UltraEdit 注册版：
定位：全能文本 / 代码编辑器，主打高效编辑、大文件处理、多格式支持
你主要做文本编辑、代码查看、日志分析、配置修改
不需要编译、调试、项目管理
想要完整系统集成（文件关联、右键菜单）
选 UEStudio 绿色版：IDM UEStudio v25.2.0.24 x64 中文绿色版
https://appx64.com/uestudio https://7xiazai.lanzout.com/b0bwddqab
定位：UltraEdit 的增强 IDE 版，包含 UltraEdit 全部功能 + 完整开发工具链
你是开发者，需要写代码→编译→调试→版本控制一条龙
想要中文界面、便携免安装、不修改系统
需要智能提示、类浏览、工程构建等 IDE 功能

Typora(跨平台MarkDown编辑器) v1.14.18 中文绿色版 & 安装版
最新下载 https://www.gndown.com/5529.html
https://gndown.lanzoue.com/b00eh5pwid
https://typora.io/releases/all
Typora是一款主打所见即所得的跨平台 Markdown 编辑器，核心是无缝写作、实时渲染、极简界面，非常适合写笔记、技术文档、博客与论文
实时预览：Typora 提供实时的预览功能，在编写 Markdown 文档时，可以实时查看渲染后的效果。
简洁界面：Typora 的界面非常简洁，没有任何干扰性的元素，让用户可以专注于文档的创作。
导出多种格式：Typora 支持将 Markdown 文档导出为多种格式，包括HTML、PDF、Word、纯文本等。
文档目录：Typora 可以自动生成文档目录，方便用户快速定位和导航。
自定义样式：Typora 支持自定义样式，用户可以自定义主题、字体、字号等，以满足不同用户的需求。
软件特点
即时渲染：Typora 使用了一个所谓的 "所见即所得" 编辑器引擎，能够实时渲染 Markdown 文档的效果，用户可以随时查看所写内容的最终呈现效果。
无干扰模式：Typora 的界面非常简洁，没有任何菜单栏、工具栏等干扰元素，用户可以专注于内容的创作。
Markdown 扩展支持：Typora 支持一些扩展的 Markdown 语法，如表格、代码块、数学公式等，方便用户编写复杂的文档。
多平台支持：Typora 可以在 Windows、macOS 和 Linux 等主流操作系统上运行，适用于不同用户群体的需求。
跨平台同步：Typora 支持通过云存储同步 Markdown 文档，用户可以在不同的设备上无缝切换并编辑。
https://www.423down.com/15527.html
typora.7z  自带的1.14.18 

https://gndown.lanzoub.com/in0jA3puftud

ypora插件。功能增强工具 | Typora插件，用于提升功能的工具
https://github.com/obgnail/typora_plugin

替代Typora的开源marktext，测试更加丝滑就是比较大200MB，三端都支持，数据安全
https://marktext.me/
v0.19.1
https://github.com/marktext/marktext
https://github.com/marktext/marktext/releases/download/v0.19.1/marktext-win-x64-0.19.1.zip

文本编辑器完整信息表（2026）
工具  类型  开源 / 免费 便携  特色亮点  平台
Notepad++ 通用文本 / 代码 ✅开源免费 ✅便携 插件极多、中文强、轻量快  Windows
notepad-- 国产轻量文本  ✅开源免费 ✅便携 中文优化、跨平台、大文件  Win/Linux/ 国产系统
EditPlus  老牌文本 / HTML ❌收费 ✅可便携  FTP、语法高亮、稳定 Windows
EmEditor  大文件专业 免费版 / 收费  ✅便携 超大文件（GB 级）、CSV、极速 Windows
Sublime Text  全能轻量代码  收费（可试用） ✅便携 秒开、多光标、插件生态 全平台
UltraEdit 专业全能文本  收费  ✅便携 十六进制、文件对比、全功能 全平台
Typora  Markdown 所见即所得  收费  ✅便携 纯写作、美观、导出强  全平台
VS Code 全能代码 IDE  ✅免费 ❌非便携  插件宇宙、Git、终端、调试  全平台
Zed 现代高性能代码 ✅免费 ❌非便携  极快、AI、协作、Rust 编写  全平台
Mark Text Markdown 开源 ✅免费 ✅便携 Typora 平替、简洁、导出 全平台
Skylark 便携 + 十六进制 ✅免费 ✅单文件便携  单文件、十六进制、极速 Windows
RJ TextEd 前端专用  ✅免费 ✅便携 HTML/JS/CSS 专用、预览 Windows
知识管理（双链笔记）完整信息表（2026）
工具  开源  存储  编辑  图谱  同步  特色
Obsidian  ❌闭源 本地纯文件 文档 / 富文本  强 付费 / 第三方  插件极多、社区大
Logseq  ✅开源 本地文件  大纲 / 块级 中 Git / 网盘  日记、任务、免费
思源笔记  ✅开源 本地 + 云端 块 / 文档 + 大纲 中 官方 / WebDAV 国产、PDF 标注、数据库
Trilium ✅开源 本地 / 自建 层级 + 富文本  中 自建 / 文件 脚本、加密、技术向
Tangent ✅开源 本地文件  文档  滑页 + 地图 手动 / 网盘 极简、滑页、免费
Joplin  ✅开源 本地 + 加密 Markdown  弱 多网盘加密 端到端加密、剪藏
Anytype ✅开源 本地 P2P  对象 / 数据库  中 P2P 去中心化、无服务器
一句话总结
写代码、改文本、开日志 → 用上面 文本编辑器（Notepad++、VS Code、EmEditor 等）
记笔记、建知识库、双链图谱 → 用下面 知识管理工具（Obsidian、Logseq、思源 等）


压缩工具7z+Rar就是所有，朴实无华
7-Zip 26.06 压缩率很牛绕不开的好用
https://7-zip.org/download.html
核心特点：免费无广告，压缩率行业领先，支持极限压缩配置（L9、LZMA2、固实数据），适配多格式压缩 / 解压
压缩等级（L）：选择 9 -极限压缩
压缩方法 （M） * LZMA2
固实数据大小： 固实

解压缩 WinRAR v7.30 Beta3 烈火汉化版 中文注册版
https://appx64.com/winrar
https://www.423down.com/778.html
核心特点：汉化界面操作便捷，已注册无功能限制，支持多格式兼容，解压速度快，日常使用适配性高

其他自行下载
Bandizip 是一款可靠和快速的压缩软件，支持中文，它支持 WinZip、7-Zip 和 Winrar 以及其它压缩格式。它拥有非常快速的压缩和解压缩的算法，适用于多核心压缩、快速拖放、高速压缩等功能。
https://appx64.com/bandizip

当然还有其他选择 https://www.ghxi.com/bulkcrapuninstaller.html 体积有点大，需要.NET
HiBit Uninstaller 4.0.10 15MB
https://www.hibitsoft.ir/HiBitUninstaller/Changelog.txt
第一类：主打“卸载干净、深度扫描” (首选推荐)
这类工具的核心是卸载后用更激进的算法扫描注册表和硬盘，删除顽固残留。
软件  价格  优点  缺点  适合谁
Revo Uninstaller Pro    付费 (有免费版)   业界标杆，扫描引擎非常强大，提供多种扫描模式，还有猎人模式、浏览器扩展管理。  免费版功能受限 (如缺少强力扫描)。  追求极致干净的进阶用户，愿意付费。
Total Uninstall Professional    付费  特色是“安装监控”。先拍快照，再安装软件，卸载时精准还原所有改动，非常彻底。  界面稍显老旧，学习成本略高于Revo。 软件测试员、洁癖用户，需要100%回滚安装操作。
HiBit Uninstaller   免费  免费中的强者。功能接近Revo付费版，有强制卸载、安装监视器、浏览器管理、注册表清理等。    知名度稍低，界面相对朴素。   不想付费，但需要强力卸载功能的用户。
第二类：主打“轻巧便携、免费实用”
这类工具不追求最极致的深度，但胜在免费、小巧、够用。
软件  价格  优点  缺点  适合谁
Geek Uninstaller    免费  极致轻巧 (约3MB)，单文件免安装，响应快，卸载后能清除常见残留。  功能单一，不支持监控安装，清理深度不如Revo。    绝大多数普通用户，想简单干净地卸载软件。
Wise Program Uninstaller    免费  界面清爽友好，中文名“明智卸载”，支持安全卸载和强制卸载，有“卸载后寻找残留”功能。  深度扫描能力中等，比不上HiBit。  喜欢WiseCleaner产品风格的用户，求稳。
Uninstall Tool  付费/有旧版免费    历史悠久，启动速度快，可以卸载Windows商店应用，管理自启动项。  免费版较老，新版本主要功能需付费。   习惯用老牌工具的用户。
第三类：特定用途
软件  价格  优点  缺点  适合谁
Display Driver Uninstaller (DDU)    免费  显卡驱动卸载的王牌。能彻底清除N/A/I显卡的所有残留文件和注册表，解决驱动冲突问题。 不要用它卸载普通软件。界面简陋，只适合驱动。  需要更换显卡、更新驱动遇到问题、驱动冲突导致蓝屏的用户。
Bulk Crap Uninstaller (BCU) 免费  开源、批量卸载利器。可以一次勾选多个软件自动卸载，过滤能力强大。    界面复杂，选项较多，对新手不太友好。  软件收藏家、系统封装者，需要一次性清理大量无用软件。
IObit Uninstaller   免费增值    界面华丽，能强力卸载顽固软件、卸载浏览器插件，支持“安装监视器”。   IObit公司口碑一般 (曾有捆绑和争议行为)。    不太介意厂商背景，喜欢炫酷界面的用户。
O&O AppBuster   免费  专门针对Windows系统自带的预装应用 (App) 和现代应用，清理干净。  不能卸载传统的Win32软件 (如Office、QQ)。    想彻底精简Windows系统，卸载掉所有自带垃圾应用的用户。
总结：到底选哪个？
如果你只想装一个简单好用的免费工具：选 Geek Uninstaller。
如果你觉得Geek不够干净，又不想付费：选 HiBit Uninstaller。
如果你愿意花钱买最专业的体验：选 Revo Uninstaller Pro。
如果你要换显卡或解决驱动问题：选 Display Driver Uninstaller (DDU)。
如果你想连系统自带应用一起干掉：选 O&O AppBuster。
一句话
日常用 Geek Uninstaller；觉得不够干净就换 HiBit Uninstaller；再不满足就上付费的 Revo Uninstaller Pro。

硬盘分区 数据恢复 DiskGenius v6.2.0.1829 中文注册版
DiskGenius-Pro-v6.0.1.1645-x64-Chs
https://appx64.com/diskgenius
https://423down.lanzout.com/b0f3u4nyf#292a
为啥最终放进来，主要拿来恢复误删除文件，很好用


垃圾一键清理，非常棒，一键小白30G空间出来了
https://github.com/darkmatter2048/WindowsCleaner
Windows Cleaner——专治C盘爆红及各种不服


Wise Care 365 Pro (v8.0.6.734) 中文绿色版
WiseCare365 WiseCare365.7z Wise Care 365 Pro v8.0.6.734 免激活版 策略优化比较好
https://www.423down.com/3471.html
https://www.hybase.com/pc/windows/3471.html
适合定时计划C盘自动清理，就需要依赖杀毒软件来清理了
核心特点：绿色免装无残留，策略优化能力优异，一站式实现系统清理、垃圾删除、系统提速，功能全面且轻量化
首选 Wise Care 365，专门负责每周自动清理就够了。 CCleaner 保留手动使用即可，不要两款同时定时运行。这个选择主要是延续你现有工具，并不代表 Wise 的“策略优化”一定更安全。
你提供的是第三方绿色、免激活或注册版本，我没有验证这些安装包；下面按官方功能说明设置，具体按钮名称可能略有不同。
1．先设置清理范围
打开 菜单 → 设置 → 自定义体检，建议：
项目  设置
Windows 临时文件、临时垃圾   勾选，首次查看具体文件
浏览器缓存   可选；只清缓存
Cookie、登录会话、保存的密码、自动填充  不勾选
下载文件夹、回收站   先不勾选，自己手动清
注册表清理   不勾选
系统调优、安全策略修改 不纳入自动任务
系统还原点、驱动备份、更新回退文件   不自动清理
官方说明支持自定义体检项目，并可展开扫描结果查看或忽略具体项。Wise 官方说明
2．再开定时任务
在 电脑体检页面 → 计划任务 / 定期清理 中设置：
- 每周一次，选择电脑通常开着的时间，例如周六 12:30。
- 开启 静默模式。
- 关闭 清理后关机。
- 第一次先手动扫描、核对结果再清理，确认登录状态和常用软件正常后，再启用计划。
Wise 支持每天、每周、每月等计划及静默运行。官方设置指南
关闭休眠属于一次性设置，不用放进每周清理。 同样，虚拟内存、系统还原、安全防护也不要跟着“一键优化”一起关闭。
你的默认方案可以定为：Wise 每周清临时垃圾，其他优化按需手动操作。


系统工具
CCleaner Pro v6.41.0.11567-x64 注册版
核心特点：无强制安装杀毒软件，清洁优化功能有效，专业版功能全开，支持系统垃圾清理、注册表优化，避免 7.x 版本的隐私追踪、功能失效问题
7.X会强制安装杀毒才能开启其他功能不然只有两个，比较流氓，删掉还可以更新提醒，都怀疑要重装系统了
感兴趣https://www.123pan.com/s/A6cA-e9oJh
摘两段在俄罗斯repacks的网站里面的用机翻的话(都是同一个人的回复)，各位自行决定是否使用！
Автор: Rudgerok 作者: Rudgerok 27.12.2025 19:00
注意，v.7.x.x.x 会破坏你的 Windows，安装需自行承担风险！!!! 很多投诉，而且根本无法使用 (((((
他们破坏了程序的界面，而且还会追踪程序启动的 IP 地址，里面包含了信标和追踪器，这使得隐私变得毫无意义。清洁功能本身有 90%变得无效，很遗憾，使用这个程序 12 年后，我惊恐于会发生这样的事情。
CCleaner-v7.x-Patch.exe
接管激活验证通道,请用密钥激活永久订阅专业版
许可证密钥：EGYPT-EGYPT-EGYPT-EGYPT-EGYPT
使用说明：先点击Patch 然后进入软件设置界面
我的订阅-手动粘贴密钥激活（需保持联网状态)

SSD 固态硬盘优化工具 Abelssoft SSD Fresh 2026 v15.05.735821 中文版
Abelssoft SSD Fresh Plus最新版是一款专业强大的固态硬盘优化工具。Abelssoft SSD Fresh Plus官方版能够减少每个存储单位的访问次数，帮助用户延长固态硬盘的使用寿命。Abelssoft SSD Fresh Plus软件支持碎片整理、系统恢复、启动文件碎片整理等功能，用户可以轻松地对固态硬盘进行日常维护和清理。
SSDFresh.7z 提示：该软件需要 .NET Framework 环境才可以正常运行。
https://www.dayanzai.me/ssd-fresh.html
https://masuit.org/1924?t=0HNIV93LNR9TK
场景，目前大部分都是走固态硬盘，这个也有必要性进行优化
记得关闭自动升级，不然会自动升级，功能失效

Abelssoft旗下的，PCFresh.7z，发现异常很好用，推荐，一键优化，速度明显快了，也不会自动开启其他比如杀毒工具
Windows 系统优化 Abelssoft PC Fresh 2026 12.02.67017 中文
https://www.dayanzai.me/pc-fresh.html
PC Fresh”削减结束不必要的 Windows 服务，优化启动程序，并解决系统缓慢问题。此外，该软件还可以找到隐藏在系统中丢失的应用程序序号，并允许用户自定义 Windows 的各个方面。它还包括一个管理器 有效地分配文件关联（例如，使用写字板打开 .txt 文件）。
如果您的计算机速度很慢，PC Fresh 就是所需的补救措施。 该软件适用于需要对其操作系统有更多控制权但没有所需时间或意愿研究所有主题的每位 PC 用户。 该工具控制了 Windows，允许用户全面满足系统的需求。
一键模式会让你的电脑进入超速状态，一键关闭所有不必要的东西以获得最大速度。 我可以在安全和电动工具模块中找到更多选项和调整。 通过这些工具，用户可以对硬盘进行碎片整理、优化内存使用、分析存储空间以及显示系统信息。
支持的操作系统：Windows 11、Windows 10、Windows 8.1、Windows 7

cpu-z
https://www.cpuid.com/
cpu-z_3.02.1-cn

CrystalDiskInfo 硬盘检测工具 CrystalDiskInfo v9.9.2
https://www.423down.com/5432.html
核心特点：中文界面易操作，绿色免装，实时检测硬盘健康、温度、使用时长等关键数据，及时预警硬盘故障

Everything-1.5.0.1424b.x64.zip - ZIP 压缩文件, 解包大小为 6,463,818 字节
核心特点：检索速度极快，支持模糊搜索、精准匹配，轻量不占资源，适配大数量文件的快速查找
https://www.voidtools.com/forum/viewtopic.php?f=12&t=9787
https://www.voidtools.com/Everything-1.5.0.1423b.x64.zip

手机与电脑通过局域网直接传文件，减少用聊天软件中转敏感文档的步骤
无需云端即可分享文件。
快速、私密、离线。
面向所有人的开源跨平台文件共享。
https://github.com/localsend/localsend
跨平台
LocalSend 可用于 Windows、macOS、Linux、Android 和 iOS。
安全
端到端加密保证只有您与接收者能访问文件。
无需互联网
完全离线运行。数据永不离开您的局域网。
高速
以 WiFi 网络的最高速度传输文件，无带宽限制。


给文档、脚本、配置做定时加密快照，保留历史版本，支持恢复。备份目标最好放另一块磁盘或 NAS
https://kopia.io/docs/installation/

除了本地文件搜索还需要内容搜索，测试搜索内容很强
UltraSearch.rar
[Windows] UltraSearch v4.9.2.1207 高级便携版 [Hybase.com]黑域基地
https://www.hybase.com/pc/windows/821.html
https://www.jam-software.de/ultrasearch/changes.shtml
场景：日常搜索，支持几乎所有文档图片内容搜索
还有其他 anytxt searcher https://anytxt.net/download/
filelocator没更新了 https://www.mythicsoft.com/filelocatorlite/download/
一个公司下的 TreeSizePro.rar
TreeSize 是一款来自德国，拥有超过 25 年的历史的 Windows 免费磁盘硬盘空间分析 + 文件清理工具
[Windows] TreeSize Pro v9.8.0.2301 便携版 [Hybase.com]黑域基地
https://www.hybase.com/pc/windows/341.html
https://www.jam-software.de/treesize
场景：移动硬盘清理的时候特别有用，大问题分析
选择 WizTree，如果：你是一位个人用户，希望有一个完全免费、操作简单、速度快到飞起的工具来快速解决硬盘空间“爆红”的问题。
选择 TreeSize Pro，如果：你是需要处理复杂任务的IT 专业人士、高级用户或企业环境，需要生成专业报告、进行自动化管理、分析网络存储或云存储空间，这些是 WizTree 无法胜任的。

WinMemoryCleaner v3.0.8 内存整理
核心特点：体积小、启动快，一键整理内存，无后台驻留，有效释放闲置内存资源，适配日常内存优化
https://github.com/IgorMundstein/WinMemoryCleaner
https://github.com/IgorMundstein/WinMemoryCleaner/releases/download/3.0.8/WinMemoryCleaner.exe

HiBit Startup Manager v2.6.60 开机启动管理
核心特点：界面简洁操作直观，支持开机启动项的禁用、延迟、删除，精准管控开机加载程序，显著提升开机效率

NetTime v3.2.0.233 时间同步
https://www.timesynctool.com/
核心特点：体积小巧、同步速度快，精准校准系统时间，无广告无后台，适配各类网络环境下的时间同步需求

影音播放器 PotPlayer64 261123 Beta  64-bit  官网版
https://www.videohelp.com/software/PotPlayer
https://www.423down.com/3050.html
https://potplayer.tv/
史上最强大电脑多媒体播放器PotPlayer
已原生支持简体中文，内置强大解码器，启动速度快，播放过程稳定，对付高清大片无任何问题，对外挂字幕的支持很不错，普通用户无需装第三方解码器即可播放主流格式视频，支持BD和MKV等大视频文件流畅播放。
以下整合包选择，打包好的滤镜配置
PureCodec (完美解码) v2026.02.28 - 果核剥壳
https://www.ghxi.com/purecodec.html
下载：完美解码 PureCodec 最新版（果核剥壳 / 正规论坛）
安装 → 一路下一步 → 选择 PotPlayer 为默认播放器
安装完成直接打开视频，已经是最强画质配置
按 Tab 可看到：LAV 解码器 + madVR 渲染器，生效
路径绝对不能有中文 / 特殊字符，否则 madVR 必崩
其他选择
KMPlayer：一款来自韩国的老牌全能播放器，功能非常丰富，界面华丽。它原生支持 360° 视频、VR 内容和蓝光原盘，并且内置了多种音视频滤镜（如环绕声模拟），可玩性很高
https://www.kmplayer.com/home
移动端播放器
IOS
https://www.kmplayer.com/home#layer-ios
安卓端
https://github.com/anilbeesetti/nextplayer 速度可以慢速到0.2,最慢了
https://gh-proxy.com/github.com/anilbeesetti/nextplayer/releases/download/v0.16.3/nextplayer-v0.16.3-universal.apk
https://7xiazai.com/xplayer 效果也不错
https://7xiazai.com/nplayer
| 需求场景 | iOS 推荐 | Android 推荐 |
|----------|---------|-------------|
| **零成本·通吃格式·无广告** | VLC for iOS | VLC for Android |
| **最强字幕+手势操控** | nPlayer | MX Player |
| **NAS/海报墙/家庭影院感** | Infuse | Nova Video Player 或 Kodi |
| **国内网盘直挂** | VidHub | Kodi + Alist / 直接用各网盘官方App |
视频格式转换工具推荐：2026年最好用的免费格式转换软件
5款主流格式转换工具综合对比
软件  支持格式    批量转换    画质/压缩   上手难度    是否免费    推荐场景
HandBrake   几乎全部输入 → MP4/MKV    支持  ★★★★★（H.265）    ⭐⭐⭐（稍复杂）    完全免费    高质量压缩/归档
格式工厂    几乎全部 ↔ 几乎全部 支持  ★★★（可配置）    ⭐⭐⭐⭐⭐（极简单）  免费（含广告） 日常批量转换
VLC（内置转换）   几乎全部 → MP4/MKV等 不支持 ★★★ ⭐⭐⭐⭐（较简单）   完全免费    单文件快速转换
FFmpeg（命令行） 支持所有格式  支持  ★★★★★（最强）   ⭐（需学命令） 完全免费    开发者/高级用户
在线转换（CloudConvert等） 500+格式  有限制 ★★★ ⭐⭐⭐⭐⭐（无需安装） 免费版有次数限制    偶尔转换/临时使用



system_good目录下
gh-release-fetch
搜软件名自动下最新版，不用翻 GitHub Release、不用找链接
https://github.com/shellsec/gh-release-fetch/releases


娱乐至死-音乐电影游戏网盘学习资源破解资源IPTV资源

音乐资源
洛雪音乐指南
按设备查找客户端、配置音源订阅和搭建家庭播放服务。
https://shellsec.com/lx-music-guide/

音源更新 https://github.com/shellsec/lx-music-source
订阅地址更新 https://gh-proxy.com/raw.githubusercontent.com/shellsec/lx-music-source/master/sources.json

软件默认无音源，需自行添加：
基本设置——自定义源——在线导入（任选一个就行），打钩，显示[初始化成功]

洛雪增强版，重新二开增加订阅和自动音源检查报错切换
订阅清单：一个 JSON 链接包含多个音源，条目为 id、name、url，支持相对脚本地址。
自动切换：当前源失败后，按本地列表顺序尝试其他源。
失效恢复：所有源失败后检查订阅，有更新则再尝试一轮；更新失败保留原有音源。
1、PC端
落雪音乐 安装包，解压后251M超出大小了，更新安装到，Program Files\lx-music-desktop\ 即可
\lx-music-desktop\lxpy
https://github.com/shellsec/lxpy
手机网页遥控（推荐）
电脑和手机连同一 Wi-Fi / 局域网。对应系统的洛雪桌面端需要已安装，并在 设置 → 开放 API 勾选 启用开放 API 服务。
启动.bat即可
1、win版
https://github.com/shellsec/lx-music-desktop-auto-source
绿色
https://gh-proxy.com/https://github.com/shellsec/lx-music-desktop-auto-source/releases/download/v2.12.6/lx-music-desktop-v2.12.6-win_x64-green.7z
安装
https://gh-proxy.com/https://github.com/shellsec/lx-music-desktop-auto-source/releases/download/v2.12.6/lx-music-desktop-v2.12.6-x64-Setup.exe
mac版
https://gh-proxy.com/https://github.com/shellsec/lx-music-desktop-auto-source/releases/download/v2.12.6/lx-music-desktop-2.12.6-arm64.dmg

2、洛雪安卓端增强版 本仓库基于官方 lx-music-mobile v1.9.2
在保留上游完整历史的前提下，增加内置音源与播放失败自动切换，并调整若干开箱默认设置。
设置中的「快速添加自定义源」支持扫一扫、从图片识别和粘贴链接。识别后需选择「导入单个源」或「添加订阅清单」，确认地址及「添加后启用」选项，再点击确认添加。二维码须包含完整 HTTP / HTTPS 地址；仅从可信来源导入脚本。
https://github.com/shellsec/lx-music-mobile-auto-source
arm64-v8a（常见手机，优先）：
https://gh-proxy.com/https://github.com/shellsec/lx-music-mobile-auto-source/releases/download/v1.9.2/lx-music-mobile-v1.9.2-arm64-v8a.apk
armeabi-v7a（32 位设备）：
https://gh-proxy.com/https://github.com/shellsec/lx-music-mobile-auto-source/releases/download/v1.9.2/lx-music-mobile-v1.9.2-armeabi-v7a.apk
universal（通用包）：
https://gh-proxy.com/https://github.com/shellsec/lx-music-mobile-auto-source/releases/download/v1.9.2/lx-music-mobile-v1.9.2-universal.apk
3、洛雪增强墨水屏版 基于洛雪音乐移动版二次开发，针对墨水屏设备优化 导入自定义源、多源自动切换、订阅更新
https://github.com/shellsec/lx-music-eink

3、波乐音乐，支持Switch、PS4、PS5、Vita、Xbox、Linux掌机
Windows、macOS、Linux、Android、Android TV
https://github.com/shellsec/bolemusic

4、BoleServer ，在线听歌自建服务（内网），这就解决了ios/ipad/鸿蒙NEXT可以在线听了，一键安装，登陆修改密码，添加音源，听吧
方法1可以通过桌面端更方便地运行 BoleServer，支持 Windows、macOS 和 Linux
https://github.com/shellsec/boleserver/releases/latest
Windows
https://github.com/shellsec/boleserver/releases/download/v2.1.3-bole.1/BoleServer.2.1.3.x64.Portable.exe
macOS
https://github.com/shellsec/boleserver/releases/download/v2.1.3-bole.1/BoleServer.2.1.3.arm64.dmg
单窗口管理: 服务器管理与 Web 播放器合二为一，界面更统一
方法2服务端docker自建,需要自己的机器NAS，可以跑docker的设备都可以，比如NAS，N1，软路由和听歌看TV电影之类
https://github.com/shellsec/boleserver 
适用于已安装 Docker Engine 和 Docker Compose 插件的 Linux 服务器，支持 amd64 / arm64。首次启动需能访问选用的镜像下载地址。
国内加速一键安装（默认安装到 /opt/boleserver，脚本下载和镜像拉取均通过 gh-proxy.com）：
...
curl -fsSL https://gh-proxy.com/https://raw.githubusercontent.com/shellsec/boleserver/d2762bcfbc773a0baf81cbca5df1ba1bde2d7a29/deploy/install.sh -o /tmp/boleserver-install.sh && sudo env BOLE_IMAGE=gh-proxy.com/docker/ghcr.io/shellsec/boleserver:latest bash /tmp/boleserver-install.sh
...
已是 root 用户时去掉 sudo 即可。gh-proxy.com 为第三方加速服务；如无法访问或希望直连，使用下方官方命令。镜像加速地址会保存在安装目录的 .env，后续升级继续使用。
...
curl -fsSL https://raw.githubusercontent.com/shellsec/boleserver/main/deploy/install.sh -o /tmp/boleserver-install.sh && sudo bash /tmp/boleserver-install.sh
...
首次打开 http://服务器IP:9527/admin/，输入两次自己选择的管理员密码（8–128 位），保存后进入后台。没有默认管理密码，也不需要查找随机密码。 密码保存在挂载的 data/config.js，容器重启、升级后仍保留。已有部署继续使用原密码。
登录后可在「系统配置 → 管理员密码」修改密码，在「用户管理」添加同步用户。音源入口是「播放器 → 设置 → 系统 → 管理员登录 → 管理 / 添加 → 音源订阅清单」，填写 LX sources.json 地址并保存；也可上传音源脚本。
更多可以访问https://github.com/shellsec/boleserver

5. 洛雪系 Android TV（手机扫码填源，支持遥控器）
大屏听歌优先用专门的 TV 客户端，不要硬装手机版。
首选：
[LX Music TV](https://github.com/bmizhou/lx-music-tv)（⭐约 59）
基于洛雪思路做的 Android TV 版，遥控器焦点、大屏歌词、多平台搜索、音质选择、JS 音源导入都有。
下载：
[Releases](https://github.com/bmizhou/lx-music-tv/releases) → 选 universal（小米电视不少机型是 64 位芯片 + 32 位系统，arm64 易装失败）
最低约 Android 6（minSdk 23）
音源：设置里用 手机扫码 / Web 上传 导入 JS（遥控器打字很烦，扫码省事）
另有扫码把搜索词推到电视（搜索页二维码）
小米电视
装同一个 
[LX Music TV · universal](https://github.com/bmizhou/lx-music-tv/releases)。
设置 → 账号与安全 → 允许未知来源 → U 盘安装，或用小米投屏/传文件。新系统风险提示点继续即可，装完手机扫码导源。
极米投影
同样优先 
[LX Music TV · universal](https://github.com/bmizhou/lx-music-tv/releases)。近几年机型一般够 Android 6。U 盘或极米助手传 APK，先开未知来源，再扫码导源。

6、车载版本，放弃了
车载用的人很少。那个 Android Auto 改版只有 3 个星，4 月之后就没更新了
原因也简单：国内车机大多是厂商自己的系统，应用商店是封闭的，很多不让装 APK，Android Auto 在国内基本用不了。大部分人开车还是用手机连蓝牙或 CarPlay 放歌，所以手机版洛雪直接就能用。
其他车载端-蓝牙连接手机网页播放
智能音箱-小爱同学pro-蓝牙连接手机网页播放
可穿戴设备，不支持

7、鸿蒙NEXT
特点：去掉 AOSP、不兼容安卓 APK，App 必须是鸿蒙原生（ArkTS/ArkUI 重写）
纯血鸿蒙（HarmonyOS NEXT）：这个系统装不了安卓 APK，华为新机越来越多，算是一块空白，不过要写原生的 ArkTS，投入不小
[Adamaik/lxmusic-harmony](https://github.com/Adamaik/lxmusic-harmony)，12★，这周还在更新，目前最完整。能导入洛雪的 JS 音源，播放、缓存、下载和同步设置都做了。它没有发安装包，得用 DevEco Studio 配好自己的签名，自己编译安装

放弃的，走在线播放吧
iOS 和 iPad：不允许上架应用市场
洛雪没有官方的 iOS 版，人数却是最多的。可以靠 NAS 上的 lxserver 来补：iPhone 用音流这类 Subsonic 客户端连上 NAS 就能听，或者直接用网页播放器。前面搜到过几个第三方 iOS 同步客户端，但都很小，可以跟进看看
IOS版本现状
吾爱原帖 + 论坛登录下载楼主附件（最源头）
巨魔 TrollStore 用户：直接装 IPA，不掉的那种最舒服
无巨魔：Sideloadly + 个人 Apple ID 自签（7 天续签）
TestFlight：原帖之外有公众号放兑换码，但 TF 名额满就废
IOS版本-需要自签名
https://www.52pojie.cn/thread-2089652-1-7.html
https://macxk.lanzoub.com/ih2Bi3i2rgre
我的是13PM，IOS 18.2.1,整个过程不需要越狱。
iphone插电脑上个，打开爱思，
找到工具箱里面的IPA文件签名，
证书签名不行的 话，就试试APPLE ID签名，
按照教程签名，然后到爱思界面指定的路径，
把签好的IPA文件拖到iphone上，
打开苹果手机进入系统"设置-通用-VPN与设备管理"里面。
点击“企业级APP”,点击未信任的企业开发者。 点击“信任XXXX”XXXX为对应的企业开发者
按照iphone要求，重启机器，进入开发者模式，就可以了。
进入APP后，点设置，网上搜索一些公益的源，点击自定义源管理，添加新源，把链接复制进去，就可以听了。本地文件那个也可以，和这个在线源意思一样。
这个的PC版和安卓手机版就是洛雪音乐，LX MUSIC，网上很多版本，每个都可以。源在这些设备上通用。楼主的这个IPA，就是解决了洛雪在苹果上的使用问题，因为根据原来洛雪作者的声明，是不会推出IOS版本的APP的。
Lx Music v1.8.4iOS签名版
准备一个邮箱，进入网址 https://tfapps.store/?ref=AJMKRY5E 注册
注册好，申请洛雪测试 

其他的
无广畅听全球音乐 Spotify电脑版v1.2.88.483 纯净便携版  500MB大小 使用gmail登录
https://www.hybase.com/pc/windows/2845.html
https://pan.baidu.com/s/1SPYv_-wNq1rweMViBb-ljg?pwd=HyHy

https://github.com/javycoder/fnos_music_ext
飞牛 fnOS 官方音乐（trim.music）的增强扩展：不改官方程序，用代理把在线搜索/播放接到原生界面里。
lxserver    fnos_music_ext
跑在哪 任意 VPS / Docker 必须有飞牛 NAS + 官方飞牛音乐
形态  独立同步服务 + Web 播放器    FPK 扩展 / 脚本接管官方 Socket
听歌入口    浏览器 / Subsonic / LX 同步  飞牛音乐 Web / App
音源  自配 + 自定义脚本  网易 musicbox / musicdl / 洛雪 三选一
适合你：家里已经用飞牛、想继续用官方音乐壳。
不适合：只想给 iOS/波乐搭通用后端——那条还是 lxserver 更对。

汽水音乐看一下广告听歌
汽水音乐（字节跳动/抖音官方出品）有网页版直听 + iOS/macOS 原生 App，和你之前问的洛雪不同，它是正版授权平台，基础听歌免费（带广告），部分高音质/离线需会员。
汽水音乐各端入口
网页版（在线直听，免装）
https://music.douyin.com
抖音扫码登录，同步抖音收藏的 BGM，底部迷你播放器，电脑临时听歌最方便。
iOS / iPadOS / Mac App Store
https://apps.apple.com/cn/app/汽水音乐-抖音音乐版/id1605585211
认准开发者 Beijing Douyin Technology Co., Ltd.，iOS 需大陆区 Apple ID。
桌面客户端（Win/Mac dmg）
官网 https://www.qishui.com 或 https://music.douyin.com 页面底部 → "桌面端下载" → 选 macOS 版（.dmg）。





看视频，安卓平板类
https://www.pejdw.com/app/shipin/
安卓端，视频类app，可以直接下载和安装的，经常更新不错，无需跳网盘

电影资源，免费最新电影
https://appx64.com/tv
https://appx64.com/video/
https://www.hybase.com/shouji/android/
https://www.423down.com/apk

游戏资源
switch，PC，模拟器，PS等
https://www.gamer520.com
https://vip.gamers520.com
laoquzhang.com

网盘资源学习资源
大圣盘资源搜索
https://www.dashengpan.xyz/#/?code=ohGU$8s0t
N多夸克资源社区，注册也很简单更新很快
https://kuakezys.com/
夸克资源社（论坛式，分类清晰）
https://www.kuakezy.cc/
夸父资源社（影视+书+课程，部分需回帖）
https://www.kuafuzys.com/
夸客搜
https://www.kuakeso.net
爱盘搜（聚合夸克/百度/阿里，默认可切夸克）
https://aipanso.com/
海搜（多盘聚合，带链接有效性检测）
https://haisou.cc
盘搜搜 pansoso.com
超能搜 chaonengso.com
学霸盘 xuebapan.com（偏学习资料）
电子书籍

破解资源
# 破解社区
https://www.52pojie.cn
https://linux.do/
https://www.52pojie.cn/forum-2-1.html
https://www.52pojie.cn/forum-16-1.html
https://www.52pojie.cn/forum-24-1.html
https://www.hybase.com/
https://www.hybase.com/soft/newlist-1.html
https://www.jb51.net/softs/
https://kuakezys.com/
https://kuakezys.com/forum-11.htm
https://www.mefcl.com/
https://appx64.com
https://www.4mf.net/
https://www.ghxi.com
https://www.dayanzai.me/
https://masuit.org/
https://www.x6d.com/
https://www.423down.com/
https://www.pejdw.com/
https://www.lxapk.com/
https://www.wuleba.com/
https://www.dr-farfar.com/
https://www.puresys.net/
https://www.gndown.com/
https://www.ypojie.com/
https://www.wycad.com/
https://www.i3ai.com/
https://sysin.org
https://macked.app/
https://www.ifmac.cn/
https://cn-sec.com/

IPTV资源
# 全平台 IPTV播放器总表（全部只是播放器，**不含直播源**）
> 一句话推荐：**IPTV Smarters Pro** 是跨平台全能款；**TiviMate仅限安卓TV/FireTV**，电视端体验天花板；苹果生态优先 **GSE / APTV**；三星LG电视原生用 SS IPTV / IBO Player。

|平台|首选APP|备选|备注|
|---|---|---|---|
|Windows PC|IPTV Smarters Pro、MyIPTV Player（微软商店）|VLC、PotPlayer、Kodi|MyIPTV免费原生；VLC仅用来测试M3U流，EPG弱|
|macOS|IPTV Smarters Pro、APTV|GSE Smart IPTV、IINA、Kodi|APTV苹果全家桶同步EPG，App Store可下|
|Linux|Kodi、VLC|IPTV Smarters|适合软路由/服务器，一般用来做网关而非直接看|
|Android TV / FireTV / Google TV|**TiviMate（首选）**|IPTV Smarters Pro、Ott Navigator、Perfect Player|TiviMate无PC/苹果版，遥控器EPG体验最强，需要侧载APK|
|安卓手机|IPTV Smarters Pro、GSE|VLC|手机触屏操作，不推荐TiviMate（专为遥控器设计）|
|iPhone / iPad|GSE Smart IPTV、APTV|IPTV Smarters Pro|App Store直接安装，不用签名侧载|
|Apple TV（tvOS）|APTV、GSE Smart IPTV|IPTV Smarters Pro|原生tvOS界面，支持遥控器、EPG、画中画|
|三星Tizen智能电视|SS IPTV / IBO Player Pro|IPTV Smarters（部分机型）|不用盒子，电视应用商店直接装|
|LG webOS智能电视|SS IPTV / IBO Player Pro|Smart IPTV|老款LG优先SS IPTV|
|网页端（任意浏览器，免安装）|IPTV Smarters Web版|Web IPTV测试页|临时应急，电脑/平板浏览器直接打开 [https://iptvsmarters.com/webplayer|](https://iptvsmarters.com/webplayer|)
|树莓派|Kodi + IPTV Simple Client|VLC|适合做轻量播放/内网网关|

## ✅ 各平台播放器核心能力对比
1. **IPTV Smarters Pro【全屋统一方案首选】**
    ✅支持：Windows / Mac / Android / iOS / AppleTV / FireTV / Web网页
    ✅协议：M3U + Xtream账号 + EPG + VOD点播 + 回看
    ✅优点：**一套源，所有终端共用，界面统一**，新手最省心
    官网：iptvsmarters.com
2. **TiviMate【电视端天花板，仅限安卓TV系】**
    仅安卓TV/FireTV，**没有PC、iOS、Mac版本**；换台快，EPG节目表体验最好，支持多Playlist、回看、录制
    官网：tivimate.com
3. **GSE Smart IPTV【苹果生态主力】**
    iOS / iPadOS / AppleTV / Mac / 安卓；支持M3U/Xtream，苹果生态老牌稳定播放器
4. **APTV（苹果全家桶新选择）**
    iPhone/iPad/Mac/AppleTV/WatchOS，iCloud同步频道收藏、EPG，界面现代化，App Store直接搜
5. **SS IPTV / IBO Player**
    三星Tizen、LG webOS原生电视APP，**不用额外盒子**，老款智能电视救星
6. **Kodi【极客万能】**
    全平台，但需要装PVR IPTV Simple Client插件，设置繁琐，自由度最高

## 🧩 全屋统一部署架构（一套源，全终端访问）
> 适合：家里Windows、Mac、iPhone、安卓盒子、三星电视多设备一起用
1. 准备：M3U链接 / Xtream账号（仅播放器，不提供源）
2. 全部终端统一安装 **IPTV Smarters Pro**
3. 在所有设备填入同一套Playlist，EPG共用同一个XMLTV地址
4. 有线网络优先，路由器开启IGMP Proxy（如果你用运营商IPTV组播内网流）

## 📌 公用测试EPG & 海外公开M3U（仅用来测试播放器）
M3U：`[https://iptv-org.github.io/iptv/index.m3u](https://iptv-org.github.io/iptv/index.m3u)`
EPG：`[https://iptv-org.github.io/epg/guides.xml](https://iptv-org.github.io/epg/guides.xml)`
> 只有海外免费公开频道，**无国内央卫视**，仅测试播放器能否正常加载。

## ⚠️合规重申
所有上面这些**都只是播放器软件**，本身不带电视台直播流；私自使用无版权直播源存在违规风险。国内唯一合法IPTV是运营商专网IPTV（电信/移动/联通/广电）。

## 推荐两种落地路线
- 路线1【懒人全屋】：**IPTV Smarters Pro** 全平台统一，一套源，手机电脑电视全部用同一个APP
- 路线2【电视极致体验】：电视盒子用 **TiviMate**；手机/电脑/苹果设备用 **IPTV Smarters Pro**


传统键盘支持音量调节
Keyvol（极简专用工具） 1.1MB，已经在system_good里面
核心特点：仅 1.1MB，F10 静音 / F11 减音量 / F12 增音量，任务栏托盘隐藏，右键 EXIT 即可退出，适配临时音量调节、不想装大工具的场景
F10: 静音
F11: 减少音量
F12: 增大音量
特点：双击运行即生效，默认 F10 静音、F11 减、F12 加，任务栏托盘隐藏，退出右键点 EXIT
适合：不想装大工具、临时使用的场景
Keyvol 是Windows 平台极简音量控制小工具，这里提供安全获取途径、使用方法与替代方案，确保你快速上手一键音量控制。
一、 官方 / 可靠下载地址（按安全优先级）
吾爱破解论坛原帖（开发者发布）（最安全，免费无捆绑）
链接：https://www.52pojie.cn/thread-965894-1-1.html
说明：这是 Keyvol 开发者首发的帖子，可下载纯净版，无广告无捆绑

[Windows] XYplorer_28.30.2900_Portable 高级便携版 [Hybase.com]黑域基地
XYplorer.rar 很好用，就放在 D:\Program Files\XYplorer ，文件统一管理
https://www.hybase.com/pc/windows/2818.html
XYplorer 是一款有很多人推荐的经典的替代微软 Windows 系统内置资源管理器的多功能增强文件管理软件，特色是支持多面板/多窗格分栏显示和操作，以及多标签页切换等...
所以无论是浏览文件列表、文件内容预览、批量重命名，还是文件搜索、过滤和分类都能做到非常的高效和顺手。
测试后这样不会注册失败
拉这个 到任务栏 D:\Program Files\XYplorer\XYplorerPortable.exe ，不然会注册失效，也不要替换系统里的
XYplorer 右键打开 CMD/PowerShell 完整 4 种方案
方案 1：自带快捷键（最快，无需配置）
XY 内置命令：在此处打开命令提示符
快捷键：Ctrl + Alt + P 直接在当前目录弹出 CMD
调用脚本：地址栏输入 ::OpenCommandPromptHere 回车
方案 2：空白区域右键菜单添加终端（推荐，XY 内部右键）
XY 可以自定义文件列表空白处右键菜单，直接出现「打开 CMD/PowerShell」
步骤
顶部菜单 Tools(工具) → Configuration(配置) → Mouse(鼠标) → Custom Context Menu(自定义右键菜单)
下拉选择：Background (right-click empty list space)（空白区域右键）
编辑菜单文本，粘贴以下两行：
plaintext
&打开CMD此处|::OpenCommandPromptHere
&打开PowerShell此处|::run "powershell.exe -noexit -Command Set-Location ""<curpath>"""
确定保存，现在在文件夹空白处右键，直接出现两个终端选项

IObit SmartDefrag(智能磁盘整理) SmartDefrag_12.0.0.536_Single.zip - 果核剥壳 磁盘比较多碎片会导致运行慢磁盘问题
https://www.423down.com/10540.html
https://www.ghxi.com/iobitsmartdefrag.html
https://pan.quark.cn/s/5ba02216002d


场景，对wx，qq，qq管家的截图过于依赖，这其实不对的，因为他们会自动OCR上传内容
主动 OCR = 必上传
只要你点「提取文字」「识字」「翻译」，截图内容一定会传到腾讯服务器
敏感信息（密码、密钥、合同、身份证、涉密内容）绝对不能用内置 OCR
默认行为≠安全
纯截图虽然不上传，但截图文件存在本地，易被其他软件 / 病毒读取
微信 / QQ 截图默认保存到公共目录，易被同步盘、备份工具自动上传
隐私政策有保留空间
腾讯协议：为安全 / 合规 / 改进服务，可依法留存或配合司法调取
技术上：云端有短暂缓存、日志可能留存特征
PixPin 完全是你要找的「隐私安全型截图工具」—— 它的 OCR 100% 本地离线处理，不会上传任何截图内容到云端
PixPin 默认设置下使用快捷键Ctrl + 1可以触发截图 Ctrl + 2贴图
自行下载，超过50MB,无法同步试过压缩了
https://down.pixpin.cn/PixPin_cn_zh-cn_3.2.3.1.exe
https://pixpin.cn/
录屏功能演示
录屏截图长截图
录制带有标注的视频或 GIF。
拼接长页面、聊天或文档。
快速捕捉窗口、区域或屏幕。
FastStonecapture 付费
https://www.423down.com/6666.html
https://www.ghxi.com/faststone.html
简单且漂亮的跨平台截图软件 v5.3.0 缺点是文件大有点可以ocr识别
https://github.com/XMuli/SunnyCapturer/releases
snipaste.com
https://www.snipaste.com/index.html
5款录屏软件综合对比
软件  直播支持    画质上限    有无水印    资源占用    上手难度    是否免费    推荐指数
OBS Studio  支持  无上限 无水印 中等  ⭐⭐⭐（较复杂）    完全免费    ⭐⭐⭐⭐⭐
EV录屏    支持  1080p   无水印 低   ⭐⭐⭐⭐⭐（极简单）  免费版可用   ⭐⭐⭐⭐⭐
Win+G 游戏栏   不支持 1080p/60fps 无水印 极低  ⭐⭐⭐⭐⭐（系统自带） 系统自带    ⭐⭐⭐⭐
ShareX  不支持 无上限 无水印 低   ⭐⭐⭐（功能多较复杂） 完全免费    ⭐⭐⭐⭐
Bandicam    不支持 4K/120fps   免费版有水印  极低  ⭐⭐⭐⭐⭐（简单）   免费版有限制  ⭐⭐⭐⭐


MediaManage，对比其他工具不是15M就是40M太大了，这个才1.5m速度很快
核心特点：支持按类型 / 格式筛选图片 / 视频，可复制 / 移动文件，按年 / 年月自动分类归档，设来源 / 目标 / 未处理目录，操作简单高效
文件批量整理工具的操作界面，其核心功能是对媒体文件进行分类归档，具体模块及用途如下：
路径配置区
支持设置待整理文件的来源（待整理目录）、整理后的存储位置（整理后目录）、未处理文件的存放路径（未处理目录），通过 “浏览” 按钮选择对应文件夹。
文件筛选区
可按类型（图片、视频、所有文件）或指定格式（当前显示为 MOV）限定待整理的文件范围，实现精准筛选。
操作方式区
提供 “复制”“移动” 两种处理模式，分别对应文件保留原位置、从原位置转移至目标目录的操作逻辑。
归档规则区
支持按 “年 / 月” 或 “年” 的时间维度创建目标文件夹，实现文件按时间维度自动分类存储。
操作控制区
通过 “开始整理” 执行归档任务，“中止” 暂停操作，同时提供 “使用说明” 查看操作指引。
这类工具主要用于高效管理零散的媒体文件（如照片、视频），简化手动分类的工作量，常见于个人文件整理、媒体素材管理等场景。

wiztree(磁盘分析工具) v4.27 便携修改版 - 果核剥壳
WizTree是Windows下的高速磁盘分析工具，可快速定位大文件及文件夹。更新包括用户授权许可去除捐赠提示、新增MFT扫描选项（可选）、修复多驱动器扫描问题、优化大文件夹处理速度等。现支持Windows XP/2000/2003，改进了资源管理器集成与MFT扫描速度。


看图软件XnView MP 1.9.9 
核心特点：支持 100 + 原生图片格式，装插件拓展至 500 种，自带 30 + 滤镜可编辑，支持批量格式转换、制作 GIF、生成网页，鼠标右键可加图片预览功能，界面排版友好，操作便捷
XnView是一款非常棒的看图软件，毫不逊色于ACDSee。自身支持100多种图片格式，安装插件后支持图片格式近500种。XnView除了一般的查看、浏览、幻灯显示等功能外，还自带多种滤镜，方便编辑修改；支持150种图片格式， 除一般的查看、浏览、幻灯显示等功能外，还自带30多面滤镜，方便编辑修改； 可以批量转换文件格式，创建缩略图并生成网页，还可自己制作GIF， 小巧实用。 新增Xnview Shell Extension下载，可为您的鼠标右键增加图片预览功能
看了下，发现XnViewMP果然比XnView好用多了，界面排版更易于使用，收藏、分类标签以文字竖排在左侧，操作更方便；全屏预览有了漂亮的按键，自动展示好像用了类似滚石效果，在右侧弹出详细数据（滚石是上下左右都会弹出操作表的）；快捷键也有了很大的修改，过去下一图片用空格，现在改用鼠标滚轮；信息框和预览框并排在下，过去是只显示预览框；定义类别右键可方便设置。
https://www.423down.com/4522.html
企业许可证注册信息：
ghpym.com
3927163917
ghpym.com
3927163917
果核剥壳
4186592124


查找重复文件 Duplicate Cleaner Pro v5.21.2 绿色便携版注册版不要更新 Duplicate.7z
核心特点：精准扫描删除各类重复文件，释放磁盘空间，绿色便携无残留，切记不要更新
https://appx64.com/duplicatecleaner
https://www.dayanzai.me/duplicate-cleaner.html
https://www.digitalvolcano.co.uk/dcchangelog.html

putty Release 0.84 https://www.chiark.greenend.org.uk/~sgtatham/putty/latest.html
核心特点：支持 ML-KEM 后量子密钥交换算法，Unicode 支持优化，免费无广告，轻量实用，是远程连接必备工具
上面那个临时可以用，但是日常运维服务器还是需要专业管理
MobaXterm 综合远程工具 汉化版 最新版 26.3
MobaXterm_cn.zip
MobaXterm 是一款功能强大的终端模拟器和远程管理工具，专为 Windows 用户设计。 它集成了多种网络工具，包括 SSH、X11 服务器、RDP、VNC、FTP 和 SFTP，提供了一个便捷的界面来管理远程服务器和本地文件。 MobaXterm 还支持多标签页操作，允许用户同时连接多个会话，并提供丰富的插件和自定义选项，使其成为开发人员和系统管理员的理想选择。
这里是 MobaXterm 便携版的汉化版，仅是做了汉化，无其他修改，无任何病毒、木马、后门。
本人仅是对软件进行汉化，不对软件的功能和使用负责，请合法使用该软件。
部分杀毒软件会报毒，请自行决定是否要使用。同时杀毒软件可能会拦截部分组件，有些界面和组件无法打开时，需要注意。
下载源和证书生成
https://github.com/wzsx150/MobaXterm_CN
https://github.com/zarfadev/MobaXterm-Keygen
生成 https://moba-xterm-keygen.vercel.app
WIN服务器管理我用这个MstscManager，保存密码和加密存储，就上传了，需要装.NET
https://github.com/GMYXDS/MstscManager
其他的Termius 9.37.5 PRO 最新破解版（高颜值的SSH终端软件）
https://www.wuleba.com/2844.html

日常默认 清风输入法 WindInput-Setup-0.127.0 直接走加速下载\gh-release-fetch\GHReleaseFetch.exe
所有方案（五笔 86 / 全拼 / 双拼 / 五笔拼音混输）都打包在本地，不依赖联网
轻量、快速、可定制的开源中文输入法。 五笔、全拼、双拼与混输——词库、按键、外观，全部由你定义。
目前使用清风，功能比较傻瓜，默认是五笔，安装后选输入方式即可
https://windinput.com/
https://github.com/huanfeng/WindInput

小狼毫比较繁琐，还要自己导入词库，功能还比较原始
本地输入法最终推荐
- 日常主力：墨奇（关云功能） 或 清风  https://windinput.com/download
- 隐私/涉密：小狼毫 + 白霜  
- 语音：VocoType  
- 手机：Android → XIMEI比厂商输入法安全 https://ime.ximei.me/；iOS/macOS → 系统自带  
- 永远别装：搜狗 / 百度 / QQ / 微信输入法  

Windows 本地输入法三条线分开写，不跳步、不假设你会 Rime、不假设你会编译。
Windows 本地输入法 · 保姆级部署（小狼毫 + 白霜）
0. 先说结论（照这个选就行）
• 不想碰配置 → 装 墨奇（自带白霜，关掉 AI 就能用）
• 要最硬核 / 零联网 / 全开源可审计 → 小狼毫 + 白霜
- 五笔 / 码表 / 按窗口独立状态 / 图形化 → 清风
• 语音输入 → VocoType（本地模型，首次联网下模型，之后拔网用）
⚠️ 小狼毫 和 墨奇 不要同时启用（都是 Rime 前端，会抢 TSF，候选窗乱跳）
1. 通用前置（做一次）
1.1 清掉搜狗/百度/QQ 输入法残留
• 控制面板 → 程序和功能 → 卸载搜狗/百度/QQ/微信输入法
• 搜狗残留清理（可选）：
  • https://www.52pojie.cn/thread-2117089-1-1.html
  - 蓝奏：https://wwbmt.lanzouu.com/b00hrvbmej 密码 52pj
1.2 重置 Windows 语言列表（防输入法错乱）
以管理员打开 PowerShell：
Set-WinUserLanguageList -LanguageList en-US -Force
然后：
• 设置 → 时间和语言 → 语言和区域
• 英语(美国) → 选项 → 键盘 → 添加键盘 → 美式键盘 (US QWERTY)
• 高级键盘设置 → 替代默认输入法 → 英语(美国) - 美式键盘
✅ 任务栏显示 ENG / US 就算地基干净了。
2. 方案 A：小狼毫 + 白霜（最硬核）
2.1 装小狼毫
1. 打开 https://rime.im/
2. 下载 Weasel 安装包（.exe）
3. 右键 → 以管理员身份运行
4. 一路下一步
5. 装完任务栏右下角出现 小狼毫图标 ✅
6. Win+空格 切到 Rime → 按 Ctrl+\ 或 F4` 能弹方案菜单 ✅
弹不出菜单 = 没装好 / 没切到 Rime，先别往下走。
2.2 装白霜词库（推荐）或雾凇（二选一）
方式一：git（会更新，推荐）
打开 PowerShell：
cd "$env:APPDATA\Rime"
git clone --depth 1 https://github.com/gaboolic/rime-frost Rime-frost
然后把 Rime-frost 里的文件复制到 %APPDATA%\Rime\ 根目录（别套两层文件夹）。
方式二：下载 ZIP（不会 git 用这个）
1. https://github.com/gaboolic/rime-frost → Code → Download ZIP
2. 解压
3. 把里面文件复制到：
   C:\Users\你的用户名\AppData\Roaming\Rime\
   
4. 正确结构应该是：
   Rime\
   ├── default.yaml
   ├── weasel.yaml
   ├── rime_frost.schema.yaml
   ├── frost/  （词库、lua、dict 等）
   └── ...
   

❌ 常见错误：解压出 rime-frost\rime-frost\... 两层目录 → 方案不显示
2.3 启用白霜
1. 右键小狼毫图标 → 输入法设定
2. 方案列表里勾：
   - ✅ 白霜拼音
   • （可选）小鹤双拼 / 微软双拼 / 自然码双拼
3. 确定
4. 右键小狼毫 → 重新部署
5. F4 → 切到「白霜拼音」
✅ 打 nihao 出「你好」、shijie 出「世界」= 成功
2.4 更新白霜
cd "$env:APPDATA\Rime\Rime-frost"
git pull
# 再复制回 %APPDATA%\Rime\ 根目录 → 重新部署

3. 方案 B：清风 WindInput（五笔/码表/省事）
3.1 装
1. https://github.com/huanfeng/WindInput
2. 进 Releases → 下 Windows 安装包（.exe）
3. 双击安装
   > SmartScreen 拦 → 「更多信息 → 仍要运行」
4. 装完切到「清风」就能打
3.2 特点
• Rust 写的，轻、快、零联网
• 五笔 / 码表友好
- 按窗口独立状态（A 窗口中文，B 窗口英文，不串）
• 图形化设置，不像 Rime 要改 yaml
✅ 不想学 yaml 的人，直接选这个
4. 方案 C：墨奇（拼音开箱 + 可选 AI）
4.1 装
1. https://github.com/gaboolic/moqi-im-windows
2. Releases 里下 moqi-im-windows-setup.exe
   （别自己跑 CMake/VS2022，那是源码构建，普通用户不需要）
3. 安装 → 切到「墨奇」→ 默认就是白霜拼音
✅ 不用碰 %APPDATA%\Rime，不用重新部署
4.2 关掉隐私相关功能（重点）
设置 / 托盘菜单里把这几个关了：
• ❌ AI 联想（或填自己的 key 才开）
• ❌ WebDAV 同步
• ❌ 云剪贴板
• ❌ 任意“上传词库 / 用户画像 / 云词频”
墨奇本地输入本身没问题，问题只在“原生带云功能”，关掉就回到本地输入法水准。
4.3 和谁冲突
• ❌ 和小狼毫同时启用 → 候选窗打架
• ✅ 和 VocoType 不冲突（VocoType 是全局快捷键灌字）
5. 语音输入：VocoType（本地）
1. 下：https://vocotype.com/ 或 release 里的 VocoType_Windows.exe
2. 安装
3. 首次启动 → 自动下 paraformer 模型（这次要联网）
   模型位置：
   C:\Users\Administrator\.cache\modelscope\hub\models\iic\speech_paraformer-...
4. 下完之后：
   • 按 F2 → 说话 → 文字进当前光标位置
   • 拔掉网线也能用
5. 设置里确认：
   • 不登录账号
   • 不上传音频
   • 不启用“AI 云端优化”
   ✅ 法律文书 / 代码口述 / 长文写作 都很香
6. 排错速查
现象 原因 解决
小狼毫切过去还是英文 方案没选拼音 F4 → 白霜/雾凇拼音
方案菜单里没白霜 解压套娃 / 没重新部署 检查 %APPDATA%\Rime 层级 → 重新部署
部署完词很傻 用的是默认朙月拼音 确认勾了白霜并重新部署
墨奇和白霜都装了很乱 两个 Rime 前端抢 卸掉小狼毫或卸掉墨奇
VocoType 按 F2 没反应 模型没下完 / 快捷键被占 看托盘、看模型目录
银行网站报证书错 Zen 在解密 HTTPS Zen 里加域名绕过

https://www.423down.com/16859.html
开始菜单工具StartAllBack 3.9.29中文直装版
Win11StartAllBack.exe
https://www.423down.com/12420.html
https://appx64.lanzout.com/b546490
https://www.7xiazai.com/startallback
技巧设置，样式默认，图标大小 小，图标边距 超小，这样看得到所有和资源占用少（好像是）
隐藏任务栏位置 底部 ，合并任务栏按钮 从不合并

startback_aio.zip 开始菜单 默认这个即可，通用，都用win11了，不保留
startback_aio_1.0.139 包含 StartIsBack 和 StartAllBack
https://www.423down.com/5573.html
核心特点：修复 / 增强 Win10/11 开始菜单功能，整合两款经典开始菜单工具，单文件包便捷使用


stopupdates10portable
Version: 4.7.2025.0424 (Date: 04/24/2025 - April 24 2025)
Windows 11 24H2 is supported!
核心特点：一键禁用 Win10/11 自动更新，避免更新卡顿 / 占用资源，便携版无残留，适配最新 Win11 24H2 版本

Win11Debloat.zip Win11Debloat-2026.05.11
# 一键卸载 90+ 款 Windows 11 预装软件
默认模式-选项去掉-在应用更改前创建系统还原点(推荐)-下一步即可
原版 https://github.com/Raphire/Win11Debloat
汉化版 https://github.com/scavin/Win11Debloat

离线KMS激活工具 HEU KMS Activator v63.4 绿色版
https://github.com/zbezj/HEU_KMS_Activator/releases/download/63.4.0/HEU_KMS_Activator_v63.4.0.rar
核心特点：离线激活无需联网，绿色无捆绑，功能稳定，适配各类 Windows 和 Office 版本
https://github.com/zbezj/HEU_KMS_Activator

微软常用运行库合集 2026.10.14.zip 组件可选,经常有奇怪的问题疑难杂症
https://www.423down.com/9655.html
https://www.7xiazai.com/msvc
https://www.lanzout.com/b554791
原作者
https://wwa.lanzout.com/b0b8rs19a#9527

WindowsBatchScriptManager v1.1.1
一个轻量级的 Windows 脚本管理器，支持统一管理批处理、Python、Node.js、PowerShell 等多种脚本类型，提供执行历史、异常通知、定时任务等高级功能。
配置文件为WindowsBatchScriptManager_scripts.json，避免和config.json冲突
**WindowsBatchScriptManager** (Windows批处理脚本管理器) 是一个专为 Windows 设计的脚本管理工具，帮助开发者和管理员集中管理各种类型的脚本，避免反复手动操作。
目前10mb，带了托盘功能的话会飞到30MB,索性去掉了
更新增加 批量编辑，清除无效项，支持拖拽进去
在 Windows 下集中管理多个批处理脚本（`.bat` / `.cmd`）及 Python、Node.js、PowerShell 等脚本，避免反复手动点开、查路径、起停与重启。**macOS / Linux** 下同样可用（`python3 main.py`），脚本类型以 Shell / Python / Node 等为主。
### 功能
- **统一管理**：添加、编辑、删除脚本；支持多种脚本类型：
  - **批处理**：`.bat`、`.cmd`
  - **Python**：`.py`
  - **Node.js**：`.js`、`.mjs`、`.cjs`、`.ts`、`.jsx`、`.tsx`
  - **PowerShell**：`.ps1`
  - **VBScript**：`.vbs`
  - **JScript**：`.js`、`.jse`（优先识别为 Node.js）
  - **WSF**：`.wsf`
  - **Shell**：`.sh`（Git Bash/WSL）
- **启动 / 停止 / 重启**：对选中项一键操作；停止时会结束进程树（含子进程）
- **路径与工作目录**：每条记录可设置脚本路径和工作目录，配置保存到 `config.json`，下次打开自动加载
- **状态与 PID**：表格显示运行状态、主进程 PID；定时刷新间隔可在菜单「设置」→「刷新间隔」选择 2/4/8 秒，可「暂停刷新」/「恢复刷新」；路径不存在的项状态列显示「路径无效」
- **运行中接管**：列表中已有、但从外部（如 CMD、资源管理器）启动的脚本（含 .exe），会在刷新时按路径自动匹配并显示为「运行中」，无需再点「启动」；需 `psutil`
- **端口识别**：自动显示该进程树正在监听的端口（依赖 `psutil`，无则用 `netstat -ano` 降级）
- **页面标题**：表格「标题」列自动获取 Web 服务的页面标题（后台异步获取，不阻塞 UI）
- **点击访问**：工具栏「访问」或右键「访问 :端口」、弹窗内「:端口」按钮，在浏览器打开 `http://localhost:端口`
- **进程查看与资源监控**：选中运行中的项，点「端口/进程」可查看主进程及子进程的 PID、名称、路径、CPU%、内存 MB（需 `psutil`）
- **扫描运行中**：识别**系统当前正在运行**的脚本进程（从命令行解析脚本路径），可「加入管理器」或「全部加入」纳入管理，也可「结束选中」
- **全部启动 / 全部停止**：一键启动或停止列表中所有项
- **停止软件外所有批处理**：停止系统中所有正在运行的批处理脚本（包括列表中的和列表外的）
- **复制**：克隆选中项（名称加「(副本)」），可再编辑后用作变体
- **指定解释器**：
  - **Python**：可填 `py -3.11`、解释器路径等，留空即用当前 Python
  - **Node.js**：可填 `node`、`node.exe` 或路径，留空即用 `node`
  - **Shell**：可填 `bash`、`sh` 或路径，留空即用 `bash`
- **崩溃自动重启（保活）**：编辑时勾选「崩溃后自动重启(保活)」，进程异常退出时每隔几秒自动重新启动（在编辑弹窗中设置，表格不显示）
- **运行时长与退出码**：进程退出时捕获取消码和运行约 X 秒，状态栏显示；**启动后很快退出**时约 1.5 秒后同样提示
- **记录输出到 logs/**：Python、Node.js、PowerShell 可勾选「启动时记录输出到 logs/」，stdout/stderr 写入 `logs/`；退出时若有保存则提示路径，**启动后很快退出**时可弹窗展示最近输出
- **分组/标签**：编辑时可设置「分组/标签」（如：项目A、监控、API等），表格显示分组列；表格上方可「筛选分组」快速过滤
- **关键词搜索与定位**：筛选行可输入「关键词」，点「定位」跳转到第一个匹配项（ID/名称/分组/路径/工作目录），点「下一个」继续查找下一项；支持回车触发定位
- **IP地址显示**：筛选行显示本地IP（点击复制）；第三行「停止软件外所有批处理」右侧显示外网IP，点击可复制；本地 IP 与外网 IP 均在主循环启动后异步加载，不阻塞启动；外网 IP 会先判断是否联网，未联网则直接显示「无法获取」；筛选行支持横向滚动，内容较多时可拖动查看
- **首页**：菜单栏「首页」在浏览器打开项目 GitHub 页面（https://github.com/shellsec/WindowsBatchScriptManager）
- **导出/导入配置**：工具栏「导出配置」备份到文件，「导入配置」支持合并或替换，便于迁移和备份
- **定时任务**：支持每天、每小时、每分钟、每周、每月的定时启动/重启/停止
- **执行历史记录**：自动记录每个脚本的启动/停止时间、运行时长、退出码；查看历史统计（成功率、平均运行时长）；工具栏「执行历史」查看
- **异常通知**：脚本异常退出时自动弹窗提醒；支持 Webhook 通知（GET/POST），可配置通知条件（退出码非0、快速退出等）；工具栏「通知配置」设置
- **批量编辑**：选中多个脚本，工具栏「批量编辑」可批量修改分组、解释器、定时任务、保活、日志输出等
- **添加/编辑弹窗**：统一表单填名称、路径、工作目录、分组、解释器（Python/Node.js/Shell）、保活、记录输出（Python/Node.js/PowerShell）、定时任务；路径与工作目录可「浏览」选择；根据脚本类型自动显示/隐藏相应选项
- **右键菜单**：支持打开文件、打开目录、访问端口等快捷操作

场景：开机启动了很多AI工具和各种，个个都想抢快捷键，还有些写了定时注册快捷键，导致互相抢占冲突，按键盘失灵，还要重启机器才行，直接全部禁用保留基本复制粘贴
AutoHotkey (AHK) 是一款 Windows 平台下免费、开源的自动化脚本语言与工具，核心用于自定义热键、文本替换、模拟键鼠操作，从而自动化各种重复任务，大幅提升操作效率。
https://www.autohotkey.com/
https://www.autohotkey.com/download/ahk-v2.exe
禁用多余快捷键.ahk  保留：Ctrl+C/V/X/Z/A/S 等所有正常编辑快捷键
其他热键自行定义
一、核心功能与用途
自定义热键 (Hotkeys)
为键盘、鼠标、游戏手柄绑定任意快捷键，快速启动程序、控制窗口、执行命令。
# = Win 键，^ = Ctrl，! = Alt，+ = Shift
示例：#s::Run, ms-settings: （按 Win+S 打开系统设置）
文本替换 (Hotstrings)
输入缩写自动展开为长文本（自动补全 / 快速输入）。
示例：::addr::广东省深圳市南山区
输入 addr 后自动替换为完整地址
键鼠模拟与自动化
自动点击、移动鼠标、发送按键，用于自动填表、游戏辅助、批量操作。
窗口与系统控制
一键置顶、透明化、调整窗口大小、关机 / 重启等。
编译为 EXE
脚本可打包成独立 EXE，在未装 AHK 的电脑上运行。
适用场景
办公：快速输入、填表、批量重命名、窗口整理。
写作 / 编码：代码片段、常用短语、符号快捷输入。
游戏：简单连点、宏（注意：部分游戏反作弊可能检测）。
系统优化：自定义快捷键、修复键盘坏键、效率增强。


本地自行建站同步-web文件服务器-开源安全-多平台支持 copyparty v1.20.26
https://github.com/9001/copyparty
https://gh-proxy.com/github.com/9001/copyparty/releases/latest/download/copyparty.exe

核心特点：单文件便携开源文件服务器，支持多协议跨平台，提供断点续传、文件去重、媒体管理等
增加 gohttpserver 界面简洁 1.3.0
https://github.com/codeskyblue/gohttpserver/releases
# Windows
gohttpserver.exe --port 8080 --upload --delete
# Linux/macOS
./gohttpserver --port 8080 --upload --delete
具体目录，上传删除和用户，主要修改fapiao，不支持：重命名、移动、剪切、粘贴，比如按创建时间目录来管理
gohttpserver.exe -r ./fapiao --port 8 --upload --delete --auth-type http --auth-http fapiao:fapiao


下载工具：
常用运行库
https://www.ghxi.com/yxkhj.html
微软常用运行库合集 2026.10.14.zip
https://www.7xiazai.com/msvc
https://www.lanzout.com/b554791
运行库 Microsoft .NET Frameworkv4.8
https://www.lanzout.com/iSlcx4p6mli  
运行库 Microsoft .NET Framework v9.0.9 官方离线安装包
https://www.7xiazai.com/donet9
https://www.lanzout.com/b719085

https://www.ghxi.com/?s=%E8%BF%90%E8%A1%8C
https://www.ghxi.com/dotnet.html
https://www.ghxi.com/visualcppredist.html
元宝需要组件Microsoft Edge WebView2
https://www.423down.com/16774.html
https://developer.microsoft.com/zh-cn/microsoft-edge/webview2
Microsoft Edge v149.0.4022.62 离线安装包 - 果核剥壳
https://www.ghxi.com/microsoftedge.html




python版本
最快”的 CPython 的确是 3.14，但**“最快 + 最稳定”** 目前仍是 Python 3.11.x
版本  相对 3.14 慢多少 备注  
3.9 ≈ 55 % 慢  老 LTS，仅用于 legacy  
3.10  ≈ 43 % 慢  已过半年维护期 
3.11  ≈ 9 % 慢 2022-10 发布，两年大规模验证  
3.12  ≈ 18 % 慢  新语法多，部分库滞后  
3.13  ≈ 22 % 慢  引入 JIT/FT，但单线程反而略慢  
3.14  基准 1× 当前 CPython 最快，但 2025-10 才发，生态适配中  
Python 版本选择：稳定性与组件支持分析
从你提供的 Python 官方下载页面信息来看，结合稳定性和组件兼容性两大核心需求，我为你梳理出最适合的版本选择方案：
1. 首选推荐：Python 3.12.x（以 3.12.10 为例）
稳定性：3.12 系列是目前官方维护的稳定版，bug 修复和安全更新持续跟进，且经过了大量生产环境验证。
组件支持：
主流第三方库（如 pandas、numpy、Django、Flask、requests 等）均已完全适配 3.12。
兼容绝大多数企业级组件和工具链（如 PyTorch 2.2+、TensorFlow 2.15+、Poetry、Pipenv 等）。
适配性：仅不支持 Windows 7 及更早系统，适合现代 Windows 10/11、macOS、Linux 环境。
https://www.423down.com/14557.html
2. 兼容优先：Python 3.11.x（以 3.11.9 为例）
稳定性：3.11 是 LTS 级别的稳定版本，官方长期维护，bug 少、运行稳定。
组件支持：
对老旧库 / 组件的兼容性最佳（比如部分未及时更新的企业内部组件、小众库）。
是目前工业界使用最广泛的版本之一，几乎无组件兼容问题。
适配性：同样不支持 Windows 7，但适配所有主流开发 / 生产环境。
3. 最新稳定版：Python 3.14.3（谨慎选择）
稳定性：作为最新正式版，功能最新，但部分边缘场景的 bug 可能尚未完全修复。
组件支持：
主流库已适配，但少数小众 / 老旧组件可能存在兼容性问题。
适合尝新或对新特性有明确需求的场景，不建议生产环境直接使用。
4. 不推荐版本
Python 2.7.x：已完全停止维护，无安全更新，绝大多数新组件不再支持。
Python 3.9 及更早：虽稳定但逐渐被淘汰，部分新库（如新版 FastAPI）已不再适配。
预发布版（3.15.0a6 等）：仅用于测试，存在大量未修复的 bug，绝对禁止生产环境使用。
总结
生产环境首选：Python 3.11.x（兼容性天花板）或 3.12.x（平衡新特性与稳定性）。
组件兼容核心原则：优先选择发布超过 6 个月的稳定版，避开最新大版本（如 3.14）和预发布版。
特殊场景：若需兼容 Windows 7，需降级到 Python 3.8.10（最后支持 Win7 的版本），但需承担安全风险

https://www.python.org/downloads/windows/
3.10
https://www.python.org/ftp/python/3.10.11/python-3.10.11-amd64.exe
3.11
https://www.python.org/downloads/release/python-31114/
https://www.python.org/ftp/python/3.11.9/python-3.11.9-amd64.exe


# 复制黏贴粘贴版，同步工具
目前首选 uniclipboard 直接走加速下载\gh-release-fetch\GHReleaseFetch.exe
安装后记得去掉自动更新，不然老自动更新
https://www.uniclipboard.app/zh
https://github.com/UniClipboard/UniClipboard
作者 https://www.z2blog.com/
目前使用这个，体验感更加好，关键解决了老机器显卡显示问题
开源、端到端加密的通用剪贴板。文本、图片、文件在 Mac、Windows、Linux、iPhone 与 Android 之间实时同步——无需账号，也不经过任何第三方服务器。
全平台支持 https://github.com/UniClipboard/UniClipboard/releases

D:\Program Files\UniClipboard 这个是可以自动更新的 
https://release.uniclipboard.app/artifacts/v0.19.4/UniClipboard_0.19.4_x64-setup.exe

这个便携式解压就可以用
https://github.com/UniClipboard/UniClipboard/releases/download/v0.19.4/UniClipboard_0.19.4_x64-portable.zip
其他版本 Mac、Windows、Linux、iPhone 与 Android
https://www.uniclipboard.app/zh/download


FastCopy(文件快速复制备份工具) v5.11.3 pro中文单文件版
https://fastcopy.net.cn/
VIP免费版特点描述
- 翻译所有日语为简体中文
- 更改程序的显示字体为微软雅黑
- 免许可证密钥，解除专业版，可用完美验证模式(PRO特权) (5.0)
- 修复站点许可、汉化乱码，修正原版无法在PE下运行的问题(5.0)
+ 去检测升级提示弹窗、去帮助和设置检查更新，去帮助无用菜单
因v5.1.1 汉化非标资源会造成复制大文件崩溃，所以仅汉化标准资源
另外，不汉化非标资源也能解决汉化版默认日志中的文件名乱码问题
其它说明
1、不要勾选日志设置使用UTF-8错误日志项，否则日志中出现部分汉字显示乱码的问题
2、此工具为原生绿色版，将主程序 FastCopy.exe 复制出来直接使用就是免安装绿色版
3、doc目录是安装程序 setup.exe 依赖的，如果缺少doc中某个文件，将无法安装到系统程序文件夹。如不安装可删doc
4、用汉化的 v4.22 的 setup.exe 替换了新版的 setup.exe，解决了 v5.0 之后的新版双击 setup.exe 无法进行安装的问题
更新说明
v5.11.3
* 交换源目录 ⇔ 目标目录功能现已支持多文件操作。
* 修复了在移动文件过程中，若网络驱动器断开可能导致任务无法完成的问题。
* 多项稳定性改进。


crosspaste.com这个网络老是出现问题，放弃，crosspaste 159MB，一个uniclipboard 20MB
# 局域网 + 注重隐私：选 CrossPaste 或 DecentPaste，P2P 传输无服务器记录
# 跨网络 + 自建服务器：选 SyncClipboard，Docker 部署便捷
# 全平台 + 全格式：选 ClipShare，移动端适配优秀
# Windows 为主 + 历史管理：选 Ditto，功能成熟稳定
# 极简需求：选 ClipSync 或 clipboard-bridge，资源占用低
https://crosspaste.com/
/crosspaste/crosspaste-desktop
最新版
https://gh-proxy.com/github.com/CrossPaste/crosspaste-desktop/releases/download/2.0.0.2192/crosspaste-2.0.0-2192-windows-amd64.zip
https://gh-proxy.com/github.com/CrossPaste/crosspaste-desktop/releases/download/1.2.9.2059/crosspaste-1.2.9-2059-windows-amd64.zip
老机器稳定版本（集成显卡，GT740，k6000之类）
https://gh-proxy.com/github.com/CrossPaste/crosspaste-desktop/releases/download/1.2.4.1778/crosspaste-1.2.4-1778-windows-amd64.zip

Ditto 3.25.113.0 剪贴板历史管理神器，支持搜索、分组、快捷键，绿色版可用 4.8MB
https://github.com/sabrogden/Ditto
核心特点：记录所有剪贴板内容，支持搜索、分组、快捷键调用，可保存文本 / 图片 / HTML 等格式，轻量无捆绑
https://github.com/sabrogden/Ditto/releases/download/3.25.113.0/DittoPortable_3_25_113_0.zip

迅雷 Thunder v12.4.4.3740 去广告绿色精简版
迅雷12正式版(Thunder)采用了扁平化设计界面,全新升级了极速下载引擎,增加了离线下载加速,云盘空间扩容至12TB超级会员专属特权,增强了云盘在线播放器能力,此外,增加了磁力链接在线解析,资源嗅探等功能插件
https://www.7xiazai.com/xunlei12
比特彗星 BitComet v2.18 解锁全功能豪华版
https://www.7xiazai.com/bitcomet
BT下载 qBittorrent v5.1.2 增强便携版
https://www.7xiazai.com/qbittorrent


InstallDefenderUI(第三方Microsoft Defender增强工具) v1.34 - 果核剥壳
https://www.ghxi.com/defenderui.html
DefenderUI是一款完全免费的Microsoft Defender配置工具，提供全新UI，提升Microsoft Defender的可用性，解锁隐藏的安全功能。支持推荐、交互式、攻击性、默认四种配置文件，用户可随时切换。兼容Win10和Win11，界面语言支持简体中文。软件特点包括解锁Microsoft Defender隐藏功能，提供不同安全级别的配置文件，适合不同用户。


IObit系列
IObit SmartDefrag(智能磁盘整理) 
https://www.ghxi.com/iobitsmartdefrag.html
https://pan.quark.cn/s/5ba02216002d
IObit Uninstaller Pro v15.1.0.1 便携修改版 - 果核剥壳
https://www.ghxi.com/iobituninstaller.html
https://pan.quark.cn/s/9fabb65b4e56
IObit Driver Booster Pro(驱动管理) v13.0.0.143 便携修改版 - 果核剥壳
https://www.423down.com/10421.html
https://www.ghxi.com/iobitdriverbooster.html
IObit Malware Fighter Pro(安全软件)8.2.0.691 激活版 - 果核剥壳
https://www.ghxi.com/iobitmalwarefighterpro.html
Advanced SystemCare v19.0.1.158 修改版 - 果核剥壳
https://www.423down.com/13777.html
https://www.ghxi.com/advancedsystemcareultimate.html
https://pan.quark.cn/s/b115278d6ba4

notepad++\plugins\Config\PythonScript\scripts
ASCII艺术字生成器.py → ascii_art_generator.py
生成随机字符串.py → generate_random_string.py
时间戳转换.py → timestamp_convert.py
文字格式转换.py → text_format_convert.py
摩斯密码编码解码.py → morse_code.py
保存选中内容.py → save_selected_text.py
JSON格式化.py → format_json.py
XML格式化.py → format_xml.py
SQL格式化.py → format_sql.py
提取URL和邮箱.py → extract_urls_emails.py
提取电话号码.py → extract_phone_numbers.py
提取IP地址.py → extract_ip_addresses.py
AI代码审查.py → ai_code_review.py
AI文本分析.py → ai_text_analyze.py
AI文本总结.py → ai_text_summarize.py
AI文本翻译.py → ai_text_translate.py


下载大小比较
https://gh-proxy.com/github.com/microsoft/PowerToys/releases/download/v0.96.1/PowerToysUserSetup-0.96.1-x64.exe  300MB
https://www.autohotkey.com/download/ahk-v2.exe 2.9MB
整理了Windows、Mac、跨平台的键盘快捷键自定义工具，附核心功能、优缺点和适用场景，方便你直接选型落地。
一、 Windows 平台工具
AutoHotkey（免费开源，强推荐）
核心功能：通过脚本编写实现全局快捷键、文本替换、窗口控制、宏命令等；支持条件判断、循环等复杂逻辑，可自定义几乎所有按键组合。
适用人群：有编程基础、需要高度定制化的用户（如批量执行工作流、游戏按键映射）。
优缺点：功能极强，免费无广告；但上手有门槛，需学习脚本语法。
官网：https://www.autohotkey.com/
PowerToys（微软官方，免费） 文件300MB
核心功能：微软推出的系统增强工具，内置 Keyboard Manager 模块，支持按键重映射和快捷键自定义；界面简洁，无需脚本，一键生效。
适用人群：普通用户、不想折腾的微软生态用户，适合快速替换冲突快捷键。
优缺点：官方工具，兼容性强、安全无风险；功能相对基础，无复杂宏和条件逻辑。
官网：https://github.com/microsoft/PowerToys
SharpKeys（免费开源，极简）
核心功能：专注于硬件级按键映射（如将 Caps Lock 改为 Ctrl、禁用某个按键），通过修改注册表实现，无需后台运行。
适用人群：仅需简单按键替换，追求轻量无后台的用户。
优缺点：体积小、无性能占用；不支持组合快捷键和宏。
官网：https://github.com/randyrants/sharpkeys
二、 Mac 平台工具
Karabiner-Elements（免费开源，Mac 首选）
核心功能：Mac 平台最强大的按键自定义工具，支持全局快捷键、按键重映射、复杂规则配置；可区分不同设备（如外接键盘单独设置），兼容最新 macOS。
适用人群：Mac 用户中需要深度定制快捷键、解决键盘布局问题的用户。
优缺点：功能全面，兼容性强；配置界面稍复杂，需花时间熟悉。
官网：https://karabiner-elements.pqrs.org/
BetterTouchTool（付费，全能增强）
核心功能：不仅支持键盘快捷键自定义，还能绑定触控板、鼠标、触摸屏手势；可实现窗口管理、宏命令、文本替换等。
适用人群：追求一站式设备控制，愿意付费的 Mac 高级用户。
优缺点：功能覆盖全，界面友好；需付费（有试用）。
官网：https://folivora.ai/
macOS 系统自带（免费，零成本）
操作路径：系统设置 → 键盘 → 键盘快捷键；支持修改系统自带功能的快捷键（如文件操作、窗口切换），但仅能修改预设项，无法自定义全新组合。
适用人群：普通用户，无需额外安装工具，快速调整常用系统快捷键。
三、 跨平台工具（Windows/Mac/Linux）
Keyboard Maestro（付费，Mac 优先，跨平台兼容）
核心功能：主打可视化宏编辑，支持快捷键触发宏、窗口操作、文本处理、网络请求等；界面拖拽式配置，无需编程基础。
适用人群：需要批量执行工作流，且希望可视化操作的用户。
优缺点：易用性强，宏功能丰富；仅付费版功能完整，Linux 端兼容性略弱。
官网：https://www.keyboardmaestro.com/
Xnee（免费开源，Linux 优先）
核心功能：跨平台的宏录制与播放工具，支持键盘和鼠标动作录制，可自定义快捷键触发宏；Linux 系统原生支持度高。
适用人群：Linux 用户、需要简单宏功能的跨平台用户。
优缺点：免费开源，跨平台；界面较简陋，无可视化配置。
官网：https://xnee.wordpress.com/
需求场景  推荐工具
Windows 系统，免费 + 深度定制 + 脚本 AutoHotkey
Windows 系统，官方工具 + 简单快捷键 / 按键替换  PowerToys
Mac 系统，免费 + 深度按键 / 快捷键定制  Karabiner-Elements
跨平台，可视化宏 + 快捷键，愿意付费 Keyboard Maestro
仅替换单个按键（如禁用 Caps Lock）  SharpKeys（Windows）/ Karabiner-Elements（Mac）

万年历、节气、法定节假日调休、天气、日程
一、接管任务栏时钟 + 农历（对标优效日历）
UpCalendar（Gitee，C#/WPF/.NET 8，单文件绿色版）
https://gitee.com/yxp1108/up-calendar
WinCal（GitHub，MIT，原作者 ha0719；scavin 的 fork 增加了 Emoji 国旗）
https://github.com/ha0719/WinCal
https://github.com/scavin/WinCal
WinCalendar（GitHub，Win11 磨砂 UI，低层鼠标钩子拦截）
https://github.com/normally4680/WinCalendar
二、独立万年历（不替换任务栏）
FluentCalendar（GitHub，WinUI3，万年历/黄历/调休）
https://github.com/HappyMax0/FluentCalendar
微软商店版：https://apps.microsoft.com/detail/9nbdv523ltzn


优效日历
https://www.yxcal.com/
东莞市优效网络科技有限公司
免费基础功能 + 付费高级会员的模式，价格随渠道和档位有差异：
官方/主流渠道价格（Windows 版）
档位
价格
1 年高级会员
¥88～99（软购商城标价 ¥88，原价 ¥99）
终身高级会员（买断）
¥299～358；软购商城终身版 ¥358，历史促销曾有 ¥299、券后 ¥258
软件内直接购买有时会显示"原价 ¥399、限时特惠 ¥299"之类，第三方正版商城（软购等）常有 30～40 元优惠券，实际到手价以结账页为准。
手机版（iOS / App Store）内购定价
月度会员 ¥18
年度会员 ¥98
三年会员 ¥198
终身会员 ¥398～428
（App Store 与 PC 端价格独立，手机端略贵一点。）
免费版能干什么、付费解锁什么
免费就够用：万年历、公历农历、二十四节气、法定节假日"加班/调休"标注、抢票提醒、排班、天气、翻页时钟、番茄钟、日期计算、任务栏时钟替换——也就是你前面想解决的"看万年历 + 顶掉系统时钟"，免费版全部满足。
付费才解锁：
PC 与手机云端同步（多端互通）
无限制多端提醒（微信/手机推送）
全部桌面小组件、第三方日历（Outlook/钉钉等）双向同步
AI 智能捕捉日程、AI 生成日报周报
高级提醒、久坐提醒等进阶工具
优效日历是一款围绕时间管理和个人效率打造的综合日历应用，涵盖日历查询、日程安排、待办管理、便签记录、习惯追踪、排班助手、课程表和 AI 智能助手。

【专业日历与日期工具】
支持公历与农历联动显示，内置法定节假日、调休安排、节气、宜忌等信息，配合黄历详情、吉日查询和日期计算工具，日常查看和查询更顺手。

【日程安排与提醒】
支持日 / 三日 / 周 / 月 / 年多种日历视图，可为日程设置重复规则和自定义提醒。支持连接 iCloud、Outlook、QQ 邮箱、企业微信、钉钉、飞书、腾讯会议日历及 CalDAV 等外部日历账户，把各处安排统一在一起管理。

【待办与任务管理】
提供今天、星标、收集箱等快速视图，支持四象限、看板、清单、标签和优先级分组，还支持子任务和循环任务，适合工作与生活的双线管理需求。

【便签与习惯追踪】
便签支持富文本编辑、颜色标记和标签整理；追踪模块支持打卡和数值记录，配合图表与热力图，帮你量化自己的进步和积累。

【生日、纪念日与倒数日】
支持记录亲友生日、重要纪念日和关键倒计时，自动计算距今天数、周年和剩余天数，并可设置提醒，不再错过重要时刻。

【AI 智能助手】
支持文字、语音和图片多种方式输入，可快速创建日程和待办、查询安排、规划行程，还能帮你做节假日拼假攻略、日程冲突检查和工作总结。

【主屏幕小组件】
支持在主屏幕和锁屏页放置日历、待办、近期事件、纪念日、倒数日等多种小组件样式，重要信息随时可见，不必打开应用。

【跨平台同步协同】
支持 iOS、Windows、macOS 等多端使用，日程、待办、便签和追踪记录均可在设备间保持同步，电脑和手机上的安排始终一致。

---

【优效日历使用协议】
https://www.yxcal.com/about/agreement.html
【优效日历隐私政策】
https://www.yxcal.com/about/privacy.html



文件强制解锁删除工具
查看谁占用了本地文件或文件夹，解除占用，然后删除。
https://github.com/shellsec/ffrm

传统键盘支持音量调节
Keyvol（极简专用工具） 1.1MB，已经在system_good里面
F10: 静音
F11: 减少音量
F12: 增大音量
特点：双击运行即生效，默认 F10 静音、F11 减、F12 加，任务栏托盘隐藏，退出右键点 EXIT
适合：不想装大工具、临时使用的场景
Keyvol 是Windows 平台极简音量控制小工具，这里提供安全获取途径、使用方法与替代方案，确保你快速上手一键音量控制。
一、 官方 / 可靠下载地址（按安全优先级）
吾爱破解论坛原帖（开发者发布）（最安全，免费无捆绑）
链接：https://www.52pojie.cn/thread-965894-1-1.html
说明：这是 Keyvol 开发者首发的帖子，可下载纯净版，无广告无捆绑

按系统快速选：Windows 用 PowerToys（官方免费、零门槛），Mac 用 Karabiner-Elements（免费开源、功能强），追求极简可选专用小工具（如 Keyvol）。下面是分平台的具体方案与 SOP。
一、 Windows 平台（首选 PowerToys）
1. 微软官方 PowerToys（最推荐）
优势：官方免费、安全无风险、无需脚本、设置即用，还能管理其他快捷键冲突
一键音量映射方案：
功能  推荐映射键 对应系统功能
静音 / 取消静音 F10 Volume Mute
音量减小  F11 Volume Down
音量增大  F12 Volume Up
设置 SOP（3 步到位）：
安装：官网 https://github.com/microsoft/PowerToys 下载安装并启动
打开：PowerToys 设置 → 左侧菜单选择 Keyboard Manager → 开启右侧开关
映射：点击 Remap a shortcut → 按以下步骤配置（以 F10 静音为例）：
按 Type shortcut → 按下 F10 → 确定
按 Type shortcut → 点击下拉菜单选 Volume Mute → 确定
点击 OK 保存，立即生效
2. 备选方案（按需求选择）
AutoHotkey（适合需要 OSD 或进阶功能）
脚本示例（保存为.ahk文件运行）：
autohotkey
F10::Send {Volume_Mute}      ; F10静音
F11::Send {Volume_Down 4}    ; F11音量减4%
F12::Send {Volume_Up 4}      ; F12音量加4%
优势：可添加音量条显示（OSD），支持连续按快速调节
官网：https://www.autohotkey.com/
Keyvol（极简专用工具）
特点：双击运行即生效，默认 F10 静音、F11 减、F12 加，任务栏托盘隐藏，退出右键点 EXIT
适合：不想装大工具、临时使用的场景
二、 Mac 平台（首选 Karabiner-Elements）
Karabiner-Elements（免费开源，Mac 首选）
优势：Mac 平台最强大的按键映射工具，可区分不同键盘设备单独设置，兼容最新 macOS
一键音量设置 SOP：
安装：官网 https://karabiner-elements.pqrs.org/ 下载安装并授权
配置：打开 Karabiner-Elements → 切换到 Complex Modifications 标签
添加规则：
点击 Add rule → 搜索框输入 volume
找到 Change F10/F11/F12 to volume controls → 点击 Enable
立即生效，无需重启
备选：系统自带（基础版）
路径：系统设置 → 键盘 → 键盘快捷键 → 声音 → 可修改默认快捷键，但无法映射单键（只能改组合键）
三、 跨平台极简方案（适合临时 / 轻量使用）
Volume Keys（Windows）：运行即用，支持屏幕音量显示，自定义热键，开机自启
VolumeEasy（Windows）：模拟多媒体键盘，支持一键静音、音量调节和媒体控制
四、 选型速查表（按优先级）
使用场景  最佳工具  核心优势
Windows 用户，追求稳定官方方案 PowerToys 零风险、易设置、功能全
Windows 用户，需要 OSD 音量条 AutoHotkey  可自定义显示效果，进阶功能强
Mac 用户  Karabiner-Elements  免费、功能强、设备独立设置
临时使用，不想装复杂软件  Keyvol（Windows） 极简、双击即用、无后台负担
五、 避坑与优化建议
冲突处理：先关闭其他可能占用 F10-F12 的软件（如某些编辑器、游戏）
反馈优化：建议开启系统音量反馈（Windows：设置→声音→高级→勾选 "播放 Windows 启动声音" 旁的反馈选项）
进阶需求：若需要长按连续调节，AutoHotkey 脚本可添加定时器逻辑，实现按住不放快速增减音量


VirtualDesktopSwitcher 1.4.0
Windows 10/11 虚拟桌面快速切换和指示工具 / Virtual Desktop Switcher and Indicator for Windows 10/11
https://github.com/choyy/VirtualDesktopSwitcher
https://github.com/choyy/VirtualDesktopSwitcher/releases/download/1.4.0/VirtualDesktopSwitcher.exe
创建新桌面 Win + Ctrl + D  点击任务栏的"任务视图"图标(也可用 Win + Tab 调出) ，再点击"新建桌面"
🎯 快速切换  Win + Ctrl + ← / →  点击任务栏的"任务视图"图标，再点击特定的桌面缩略图
关闭桌面  Win + Ctrl + F4 在任务视图中，将鼠标悬停在桌面缩略图上，点击右上角的 "X" 
把运行中的程序移到另一个虚拟窗口，很轻松就能搞定。
任务视图拖拽法
这是最直观的方法，很适合整理少量窗口。
进入任务视图：按 Win + Tab 打开任务视图。
拖拽窗口：在当前桌面的区域里，用鼠标左键按住你想要移动的程序窗口（缩略图）。
释放窗口：把窗口拖拽到屏幕底部或顶部的目标桌面缩略图上，然后松开鼠标。程序就会被完整地移动到那个桌面了。


[Windows] 电脑屏幕护眼神器 CareUEyes Pro v2.6.3.2 高级便携版 屏幕亮度对比度调节+番茄钟倒计时 5MB
CareUEyes Pro是一款非常好用的专业电脑护眼工具，软件小巧，界面简单，它可以自动过滤电脑屏幕的蓝光，让屏幕显示更加的不伤眼，更加舒适，有效保护你的眼睛，可以自定义调节屏幕的色调，从温暖到不太温暖，可以自由调节，还可以调节屏幕的亮度，调整亮度适合你的眼睛，观看屏幕更加舒适，支持多种使用场景的选择。包括办公、智能、游戏、电影、夜晚、阅读和编辑等多种应用场景类型，根据你的使用场景选择合适的色温，对眼睛更加友好，对于长期办公的朋友可以选择办公模式进行使用，支持定时器，可以自动提醒用户休息，每隔一段时间提醒你休息，可以设置休息的时间，间隔时间，还可以设置随机的锁屏壁纸，支持热键操作，快捷键操作更加方便。
CareUEyes是一款非常有用的眼部护理软件，它可以帮助您减轻眼睛疲劳并让您的眼睛休息。PC屏幕亮度设置不当是造成眼睛疲劳的主要原因之一，因为它包含蓝光。但是，使用此软件，您现在可以通过在屏幕上应用蓝光滤镜来摆脱那些蓝光。
CareUEyes_Pro.zip 
https://care-eyes.com/
https://www.hybase.com/pc/windows/468.html
https://pan.baidu.com/s/1cjM01BMDNxoI-u801enSyg?pwd=HyHy
购买渠道    授权类型    价格  备注
数码荔枝    终身授权    98 元    中国特惠价，原价 254 元，一次购买终身使用
Steam 平台    终身授权    90 元    中文界面，自动更新，支持家庭共享
第三方优惠   终身授权    88 元    部分合作渠道提供的额外优惠价
功能介绍：
1，预防眼睛拉伤
监视器一直发出蓝光，但蓝光是一种波长短、能量高、易于闪烁的光，容易引起眼睛疲劳。CareUEyes 是 PC 的蓝光滤镜，它通过调整色温来过滤蓝光，颜色温度越低，屏幕发出的蓝光就越少。
2，减少眼痛
太亮或太黑的屏幕亮度会导致眼睛刺激。CareUEyes 自动调整屏幕亮度，与您所环绕的亮度大致相同。CareUEyes 在没有 PWM 的情况下调整亮度，避免引起闪烁问题。
3，减少视力问题
实验室研究表明，过多接触蓝光会损害视网膜细胞。这可能导致视力问题，如与年龄相关的黄斑变性。使用 CareUEyes 来减少蓝光可以减少视力问题。
4，改善睡眠
夜间的蓝光可以抑制褪黑激素的产生，并导致睡眠问题。如果你有睡眠问题的历史，你可以使用CareUEyes来尽量减少夜间的蓝光。
5，用于 PC 的蓝光过滤器
8 种眼睛保护模式预设，用于 Windows 自动过滤蓝光并控制亮度。您还可以手动设置屏幕的颜色温度和亮度，以减少眼睛疲劳。
6，日出/日落模式
您可以在选项中启用日出/日落功能，为白天和黑夜设置不同的颜色温度和屏幕亮度。CareUEyes 会根据日出和日落时间自动切换设置。
7，定时器
使用 20-20-20 规则预防眼睛疲劳：每 20 分钟，查看 20 英尺外的东西 20 秒，CareUEyes 计时器会智能地提醒您休息一下。
这个软件有一个缺点，不管是什么截图软件，截图的时候都是护眼的颜色，我添加了规则也不顶用，只要失去焦点就不行，解决方案如下：
选项->显示
启动高级颜色API（关闭）：
涉及专业知识，软件默认是低级颜色 API。这里应用官方解读原话：高级颜色 API 主要是为了解决某些用户没有安装显卡驱动或者显卡驱动太旧导致色温调节无效的问题，高级颜色 API 的唯一缺点是会引起截图变黄，但是它能解决游戏全屏色温调节无效的问题（在普通模式下游戏会覆盖 CareUEyes 的颜色设置）。启用高级颜色 API 后 word 上边编辑选项选择时会出现闪烁情况，故，无特殊原因还是建议不勾选。
启动软件鼠标光标：
此处是设置鼠标光标是否开启护眼效果，觉得鼠标光标没有随屏幕调节亮度而启用此选项，但是启用此选项可能会造成在某些全屏软件例如游戏中无法看到鼠标光标的问题，故建议按照默认不勾选即可。
使用更宽的色温范围：
显示中冷色和暖色的色温更广，个人觉得没有必要，推荐不勾选。
保持窗口背景色为绿色：
一般是使编辑器的编辑窗口背景色变为绿色，对减缓眼部疲劳有一定的效果，可按个人需要进行设置。

其他开源 比较大45M,功能实际体验测试过一般
LightBulb是一款能够帮助缓解因长时间盯着电脑屏幕而产生的眼睛疲劳的应用程序。它会随着一天的时间变化自动调整显示颜色的色调：在下午时让屏幕呈现冷蓝色，而在夜晚则转为暖黄色。其目的就是让屏幕的颜色与周围环境的照明条件相匹配——白天适应阳光光线，夜晚则适应人造光源。LightBulb对系统性能的影响极小，同时还提供了多种自定义设置选项。
https://gh-proxy.com/github.com/Tyrrrz/LightBulb/releases/download/2.7.1/LightBulb.win-x64.zip
广泛的自定义选项：LightBulb 提供了丰富的自定义选项，允许用户根据个人喜好和需要调整屏幕亮度和色温，提供了灵活性和个性化的体验。
基于位置的日出和日落时间：LightBulb 可以根据用户所在位置自动计算日出和日落时间，并相应地调整屏幕亮度和色温，使屏幕适应室内外环境的变化，帮助减少眼睛疲劳。
手动设置日出和日落时间：除了自动计算，LightBulb 还提供了手动设置日出和日落时间的选项，用户可以根据自己的需要进行精确的调整。
针对色敏应用程序的白名单：LightBulb 允许用户创建白名单，将某些特定的色敏应用程序排除在亮度和色温调整的范围之外，确保这些应用程序在使用时保持原始的颜色设置。
全局热键实时调整：LightBulb 提供了全局热键，使用户能够在使用过程中快速、方便地调整屏幕亮度和色温，无需离开正在进行的任务。
平滑的伽马过渡：LightBulb 实现了平滑的伽马过渡，避免了屏幕亮度和色温的突然变化，提供更加舒适和自然的视觉体验。
最小化的性能影响：LightBulb 的设计注重性能优化，以确保在运行时对计算机资源的消耗最小化，不会显著影响其他任务的运行。

PasteEx.v1.1.9.1.zip
https://github.com/huiyadanli/PasteEx
Paste As File 把剪贴板的内容直接粘贴为文件
用 PasteEx（一键搞定）下载 PasteEx（免费、绿色）
安装 / 解压后运行一次，它会自动加到右键菜单。
先复制一大段文字（Ctrl+C）
在文件夹空白处 → 右键 → Paste As File

AltSnap 能让小白按住键盘 Alt 键 + 鼠标左键​ 随便拖窗口任意地方来移动或自动排成九宫格，不用非得去点最顶上那条细长的标题栏
AltSnap1.68-x64-inst  190K 非常实用必备
https://github.com/RamonUnch/AltSnap

让电脑桌面壁纸自己换：必应每日一图 + Windows 聚焦双图源，4K 原图。下载一个 exe 双击就用，不用安装、不要管理员权限，后台换图不闪窗。
https://github.com/kele551/ms-wallpaper-assistant
https://github.com/kele551/ms-wallpaper-assistant/releases/download/v2.0.7/MSWallpaperAssistant-v2.0.7.zip
微软壁纸助手.exe
它做三件事:
1. 每天把「必应每日一图」存下来, 并设成桌面壁纸
2. 每半小时换一张「Windows 聚焦」壁纸, 不重复
3. 几天没开机也不漏图, 错过的必应壁纸会自动补齐
图片全部存在你自己电脑上, 不会上传到任何服务器。
壁纸你随时可以自己删、自己挪到别处, 删了不影响它继续换图。




TODO工具
https://github.com/super-productivity/super-productivity
Super Productivity 是一款开源、免费的高级待办事项工具，集成了时间分配、时间跟踪、番茄钟等功能，支持与 Jira、GitLab、GitHub 等日常工具集成。
它提供直观的任务管理界面，支持项目分类、标签管理、时间跟踪等核心功能，同时具备 Jira、GitHub 等第三方服务集成能力。
Super Productivity 支持多平台使用，包括 Windows、Mac、Linux、网页端及移动端，全平台可用。所有功能完全免费无限制，深受用户青睐
Super Productivity 有 iOS 原生 App，iPhone / iPad / 甚至 Mac（Apple Silicon/Intel 通用）都能装，要求 iOS/iPadOS 14.0+。
App Store 搜「Super Productivity」，开发者 Johannes Millan，MIT 开源，声明零数据采集
https://super-productivity.com/
摩擦更小。流动更顺畅。
从“要做”
到真正完成。
任务清单仅仅是个开始。给你的工作一个计划，给你的注意力一个归宿，给你的一天一个终点
数据在德国
https://sync.super-productivity.com/
邮件验证码
一次性动态-6位
SuperSync:设置密码
SuperSync在数据离开您的设备前使用密码加密，使您的私人数据几乎不可能被滥用或泄露。在所有设备上使用相同的密码。忘记的密码可以通过覆盖远程数据来重置。
要添加其他设备，请在那里打开 Super Productivity，选择同步，再选择登录，并输入您的加密密码。
默认情况下，任务数据会存储在本地。可选的同步功能则可将数据存储在您所选择的服务提供商处；Super Sync则使用德国的服务器来存储数据。此外，各种集成工具和插件也能将数据发送到您启用的服务中。
该应用可以在离线状态下使用吗？
任务、计时器和笔记在本地运行。如需多设备访问，可选择同步至 Dropbox、WebDAV（包括 Nextcloud）或 Super Sync。
功能  说明
任务管理    项目分类、子任务、标签、优先级
时间追踪    统计每个任务实际消耗的时间
番茄钟 专注工作、定时休息
每日计划    安排当天任务及预计耗时
工作统计    分析时间分配和工作效率
第三方集成   GitHub、GitLab、Jira 等
数据同步    支持 WebDAV 等同步方式
本地运行    无需强制注册账号，注重隐私
跨平台 Windows、macOS、Linux、Web、Android

AirBeep 是一款由开发者 LinkPass 开发的 iOS 工具，可一键静音 iPhone 通话录音时的系统提示音，支持 iOS 18.1 至 27.2 系统版本，无需越狱即可使用。
核心功能与工作原理
一键静音录音提示音：点击主按钮后自动读取系统提示音文件，先备份原始音频，再用等长静音文件替换，实现类似安卓的静默录音效果 。
备份与恢复机制：首次操作自动备份原始提示音至本地，后续可随时一键恢复原音，备份文件永不被覆盖 。
写入校验保障：每次写入后回读验证，若校验失败会提示"已写入但未经校验"，并支持手动确认状态 。
系统文件替换原理：针对 3 个系统提示音文件进行等长静音替换（StartDisclosureWithTone.m4a、StartDisclosure.caf、StopDisclosure.caf），时长不变但内容为空，系统照常播放却听不见 。
https://github.com/LinkPass888/AirBeep
https://github.com/jiutinglifeng/airbeep-calltone-research
https://github.com/chrisacd980/airbeep-checklist-skill

远程控制
1网易UU首选 真4K、真免费、真好用
https://uuyc.163.com/
维度  UU 远程的位置
免费力度   真 4K/144Hz、4:4:4 真彩、不限时长、不限设备、无广告，免费版基本等于别人的付费版
画质和跟手  多篇实测延迟 8～20ms，4K 视频满帧，代码和文字最锐利
文件传输   不限速、断点续传，实测比向日葵免费版快一个数量级
跨端 Win/Mac/iOS/安卓/TV/掌机都覆盖，Mac 被控也补齐了，移动端主控体验是三家里最顺的
出身 网易游戏加速团队那套串流技术平移过来的，底层是强项
2向日葵
# 远程控制软件全景对比（2026 年 10 月）
---

## 一、总表：12 款按"真实边界"分档

| 软件 | 免费档核心限制 | 付费档价格 | 强项 | 硬伤 | 定位 |
|---|---|---|---|---|---|
| **网易 UU 远程** | 全功能免费：4K/144Hz、真彩、不限时长次数设备、传文件不限速 | 个人版免费，只有企业版收费 | 画质延迟双第一、无广告、文件传输、副屏/端口映射 | Linux 不支持；安全配置偏基础；弱网有掉链子反馈 | **画质党的免费天花板** |
| **向日葵** | 不限时长次数；画质/带宽/传文件被压；广告多 | 瓜子 158/年，超级 298/年 | 远程开机生态、功能最全、稳 | 免费版糊+慢+弹窗；同账号静默接入要注意 | **"电脑关着也能连"的首选** |
| **ToDesk** | 配额制，见下 | 专业 158/年，游戏 298/年 | 国内自建节点+P2P，直连延迟极低；Linux 好 | 配额一砍再砍，超限直接废；海外弱 | **轻度/临时党，高频就得付费** |
| **RustDesk** | 开源免费，公共节点共享带宽 | 自建 0 元；Pro 按量 | 数据自控、可审计、LDAP/SSO | 公共节点烂；自建要 Docker+服务器 | **技术控/隐私优先** |
| **Parsec** | 个人免费，1080p/60，单会话；4:4:4 要 Warp $9.99/月 | Warp $9.99/月 | 编码延迟全场最低（~8ms），手柄/压感笔 | 国内吃国际链路；几乎没办公功能 | **游戏串流专精** |
| **Windows RDP（mstsc）** | 系统自带，0 元 | 0 | 真原生桌面、多屏、剪贴板、磁盘映射 | **被控端必须专业版/企业版/教育版**，家庭版压根没这功能；要公网 IP 或 VPN | **专业版用户的最优解，不用装软件** |
| **AnyDesk** | 个人非商用，连接频繁会被判商用 | 个人档约 €20/月起 | 窄带/跨国抗丢包神器；3MB 单文件绿色版 | 国内晚高峰绕路、掉帧；商用检测烦 | **连海外/应急的最后一根线** |
| **TeamViewer** | 3 台设备，商用检测极严，常被掐到 2 分钟 | 贵 | 跨国老牌、企业级 | 个人误判商用是常态；国内慢 | **外企合规场景** |
| **DeskIn** | 1080P/30，3 台设备 | 性能版付费 | 参数漂亮，国产新秀 | 实测延迟约 90ms，和标称差距大 | 观望 |
| **Splashtop** | 基本只有付费 | 订阅制 | 4:4:4、绘图板/USB 重定向 | 贵，通用功能不突出 | **设计师/剪辑/动画** |
| **Chrome 远程桌面** | 完全免费、不限时 | 0 | 只要有 Chrome + 谷歌账号，零安装 | 功能极简、没文件传输深度、国内偶尔抽 | **临时救急** |
| **飞书 / 钉钉 / 腾讯会议** | 免费 | 0 | 屏幕共享、协作 | **只能看不能控**，碰不到那台电脑 | 不是远控，别混着比 |

官方与实测来源：UU 、ToDesk 定价页 、免费配额 、向日葵 、Parsec 、RustDesk 、RDP 家庭版限制 、DeskIn/Splashtop/AnyDesk 、协作套件 。

> ⚠️ 有几组数字互相矛盾，我按"官方页面优先、实测取区间"处理：
> - ToDesk 免费配额：官网定价页**没写小时/次数**，只写"普通节点+1080P/30帧+100 台"；**80h/200次**来自 2026 年 2 月后的媒体盘点 ，也有自媒体说 120h/300次 。升专业版后官网明确写"不限时不限次"，所以配额这把刀确实存在，只是具体数字会动。
> - 延迟数字各家测出来差好几倍（比如向日葵有人说 55ms、有人说 260ms），取决于局域网还是跨运营商。**别看绝对值，看相对排序**：UU/ToDesk 直连最快 → RDP 原生 → 向日葵免费档偏糊 → AnyDesk 国内绕路。

---

## 二、按你的真实场景直接抄答案

| 你的情况 | 选哪个 | 理由 |
|---|---|---|
| 家里千兆 + 要 4K、传大文件、剪片修图、远程玩 PC 游戏 | **UU 远程** | 免费就给满血，付费档在它这儿没意义 |
| 家里多台电脑、**电脑休眠了也要能连上** | **向日葵 + C1Pro 开机插座** | 这条链只有向日葵闭环得最顺 |
| 主力向日葵，想再备一条线 | **UU 远程**（你现在的方案，不用改） | 一个偏"稳"，一个偏"快"，互补 |
| Win11 专业版、都在自己内网/有 VPN | **直接用 mstsc** | 0 元、原生、最跟手，比所有第三方都干净；家庭版就算了 |
| 连海外 VPS、外企总部、出差酒店烂网 | **AnyDesk** 或 **Parsec** | DeskRT / P2P 直连在丢包下不散架 |
| 公司代码、客户数据，**不想过任何第三方服务器** | **RustDesk 自建** | 一台轻量云服务器 + Docker，三行命令，流量自己说了算 |
| 帮家人临时修电脑、对方连软件都不会装 | **Chrome 远程桌面** 或 UU 的免注册协助码 | 零门槛 |
| 数位板压感、调色、动画制作 | **Splashtop** | 4:4:4 + USB 重定向是刚需 |

---

## 三、几个容易被坑的点

1. **免费额度陷阱**：ToDesk 是配额制，向日葵是限速制，UU 目前是"无限制制"。按"会不会突然不能用"排序：**UU > 向日葵 > ToDesk**。
2. **商业检测**：TeamViewer、AnyDesk 都会判你"像在工作"，连自家两台电脑也可能中招。个人用就别碰这俩当主力。
3. **Windows 家庭版**：设置里找不到远程桌面开关不是你菜，是版本天花板 。要么升级专业版，要么用第三方（RustDesk、向日葵、UU 都行）。
4. **安全习惯**：向日葵同账号远控可能**无弹窗静默接入**，公共电脑记得退出账号；UU 有防窥模式和"客户端锁定"，建议开着 。
5. **下载渠道**：RustDesk 认准 `rustdesk.com`，官方说其他域名都是假的 ；国产三家的"破解版/绿色版"别用，远控软件一旦被人掺东西就是全盘裸奔。

---

## 四、给你的最终建议（不折腾版）

> **向日葵（主力，加个 C1Pro 解决开机）+ UU 远程（B 方案，画质和传文件）**
>
> 这两只就够了。Win 专业版机器再补一个 **mstsc** 当内网秘密武器；真要数据不出门，再上 **RustDesk 自建**。





密码破解工具
真能吃显卡的压缩包密码恢复工具，主要分两条路：免费开源的命令行派（hashcat 是标杆） 和 Windows GUI 商业派（Accent/PassFab/Passware 这类）。ARCHPR 零售版之所以被嫌弃，就是因为它 GPU 调用浅，下面这几个才是真·GPU 加速。
🥇 Hashcat —— GPU 密码恢复的标杆
开源免费，支持 300+ 算法，RAR5（-m 13000）/ ZIP AES（-m 13600）/ RAR3（-m 12500）全齐，CUDA + OpenCL 双引擎，NVIDIA/AMD 都能挂，速度比 ARCHPR 零售版高一到两个数量级。
典型流程（Windows 举例）：
# 1. 提哈希（用 John the Ripper 附带的 rar2john/zip2john）
rar2john secret.rar > rar_hash.txt
zip2john "文件.zip" > zip_hash.txt
# 2. GPU 字典攻击
hashcat.exe -m 13000 -a 0 rar_hash.txt rockyou.txt -O -w 3
# 3. 掩码攻击（记得后四位是数字）
hashcat.exe -m 13600 -a 3 zip_hash.txt ?u?l?l?l?d?d?d?d
关键参数：
• -m 13000 = RAR5，-m 13600 = ZIP AES（PKZIP Compressed 也可能是 17200/17225，看 zip2john 输出的前缀定）
• -a 0 字典 / -a 3 掩码 / -a 6 字典+掩码
• -w 3/4 拉满 GPU 工作负载（4 会影响前台流畅度）
• -O 内核优化，RAR5/ZIP-AES 必加，否则速度打骨折
• hashcat -I 先验 GPU 是否被识别，看不到就是驱动/CUDA 没装对
💡 速度量级参考：RTX 4090 跑 RAR5（PBKDF2-HMAC-SHA256 × 262144 轮）大约 10 万 H/s 级别，8 位复杂密码纯暴力仍要按月算，但字典+规则能压到分钟级。这活 ARCHPR 零售版 CPU 跑是几千 H/s，差几十倍。
🥈 John the Ripper（Jumbo 版）—— 半 GPU
Hashcat 的"老对手"，RAR5/ZIP-AES 的 GPU 支持不如 hashcat 深，但好处是自带 rar2john / zip2john 提哈希，很多人是 JtR 提 hash + hashcat 跑 GPU 的组合拳。如果你已经装了 Jumbo，懒得另下 hashcat 也可以直接 --fork 多 GPU，但速度确实差一截。
🪟 Windows GUI 向（不想碰命令行）
工具 GPU 支持格式 备注
Accent RAR Password Recovery Pro ✅ CUDA/OpenCL RAR3 / RAR5 全支持 俄系老牌，GUI 比 ARCHPR 良心，RAR 专用
PassFab for ZIP ✅ GPU + 多核 CPU ZIP / AES-ZIP 界面傻瓜化，三步走，但只管 ZIP 不管 RAR
Passware Kit Forensic ✅ 强 GPU + 分布式 几乎全格式（ZIP/RAR/7Z/Office/PDF…） 取证级，贵（千美元级），企业/警队用，个人一般不买
Accent ZIP Password Recovery ✅ GPU ZIP 全系 Accent 家的 ZIP 版，跟上面 RAR 版是兄弟
这些 GUI 工具的 GPU 加速是真·调用显卡（不像 ARCHPR 零售版那样敷衍），但算法内核优化还是 hashcat 最深——同样一张 4090，hashcat 跑 RAR5 比 Accent 还能再快个 20-30%，只是 Accent/PassFab 不用写命令。
🎯 怎么选
• RAR5 / ZIP-AES + 愿意敲命令 → 直接 hashcat，免费 + 最快，没对手
• RAR5 + 怕命令行、要 GUI → Accent RAR Pro，俄系那个，比 ARCHPR 强
• ZIP 忘了密码、要最省事 → PassFab for ZIP 或 Accent ZIP 版，下一步下一步
• 企业取证预算、全格式通吃 → Passware Kit Forensic
• macOS 用户 → hashcat 照样跑（OpenCL），别碰 GPUZipCracker 那种只支持传统 ZIP 不支 AES 的玩具
⚠️ 不管哪个工具，RAR5/ZIP-AES 的瓶颈不在显卡而在 PBKDF2 的 26 万轮迭代——8 位复杂密码纯暴力，4090 也得按月算。所以 GPU 工具只是把"几个月"压成"几天/几小时"，真要快还是得靠字典 + 规则（best64.rule 之类）或者你有已知明文线索。
你那个包是 RAR 还是 ZIP？RAR5 还是老 RAR3？密码有没有任何线索（位数、是否含数字/年份/键盘规律）？说一下我能给你直接配 -m 值和攻击策略，不用自己试参数。
以下是各款 GPU 加速压缩包密码恢复工具 的官方/权威下载地址，按之前介绍的顺序排列：
1. Hashcat（免费开源 · GPU 标杆）
• 官网主页：https://hashcat.net/hashcat/
• 直接下载（v7.1.2，含 Windows 版）：https://hashcat.net/hashcat/
• GitHub 仓库：https://github.com/hashcat/hashcat
• 安装说明：下载 7z 包解压即用，无需安装；hashcat -I 验 GPU 识别
💡 认准 hashcat.net 域名，这是唯一官网。
2. John the Ripper Jumbo（免费开源 · 半 GPU）
• 官网主页：https://www.openwall.com/john/
• Windows 64 位二进制（1.9.0-jumbo-1）：https://github.com/openwall/john-packages/releases/latest
• GitHub 仓库：https://github.com/openwall/john
页面提供 x64/x86 两种 zip 包，下载解压后 run\john.exe 即可运行。
3. Accent RAR Password Recovery（RAR 专用 · GUI）
• 官网主页：https://passcovery.com/products/accentrpr.htm
• 中文下载中心：https://accent-rar-password-recovery.apsgo.cn
• 免费演示版：官网首页直接下载，限制为"只显示密码前两位 + 单次最长 30 分钟"
支持 RAR3/RAR5，CUDA + OpenCL 全系显卡加速。
4. Accent ZIP Password Recovery（ZIP 专用 · GUI）
• 官网主页：https://passcovery.com/products/accentzpr.htm
• 中文下载中心：https://accent-zip-password-recovery.apsgo.com/zh-cn
• 免费演示版：同上，限制同 RAR 版
支持经典 ZIP 加密 + WinZip AES（.zipx），GPU 加速。
5. PassFab for ZIP（ZIP 专用 · 傻瓜化 GUI）
• 国际官网：https://www.passfab.com/products/passfab_for_zip.html
• 中文官网：https://www.passfab.cn/
纯 GUI 下一步式操作，GPU 加速，适合不想碰命令行的用户。
6. Passware Kit Forensic（取证级 · 全格式）
• 官网主页：https://www.passware.com/
• Forensic 版介绍页：https://www.passware.com/kit-forensic/
企业/取证预算才考虑，支持 400+ 文件类型，GPU 分布式，千美元级授权。
⚠️ 下载安全提醒
• 只从官网下载，不要搜"破解版/绿色版"，这类工具是捆绑重灾区
• Hashcat / JtR 是开源项目，完全免费，看到收费的"hashcat 下载站"都是镜像或骗局
• Accent 系列、先下免费演示版试跑，确认能识别你的包、显卡被调用后再购买
• 使用前提是你有权恢复该压缩包密码，仅用于自己遗忘密码的合法场景
需要的话，告诉我你的包是 RAR 还是 ZIP、RAR5 还是老 RAR3、显卡型号，我能帮你选最合适的工具并配好攻击参数，不用自己踩坑。



端口映射
frp：「我内网有服务，借公网服务器让别人能访问」→ 中心化反向代理。
frpmgr：「我在 Windows 上不想敲命令用 frp」→ frp 客户端的 Windows 皮肤。
gost：「我要把流量用各种姿势（代理链/隧道/转发）搬来搬去」→ 瑞士军刀式隧道器，不限定穿透场景
https://github.com/fatedier/frp v0.71.0
https://github.com/koho/frpmgr   frpmgr-1.27.2-x64
https://github.com/ginuerzh/gost  v2.12.0
遇到进程关不掉处理下
taskkill /F /IM frpmgr.exe
成功: 已终止进程 "frpmgr.exe"，其 PID 为 15308。
亲测免费稳定-第三方端口映射服务
维度  SakuraFrp   StarryFrp   cpolar  网云穿
免费带宽    10 MiBps    8 Mbps  1 Mbps  1 Mbps（试用3M）
免费隧道数   2   5(未实名)/10(实名)   4   1
月流量 5GiB+签到 签到获取    不限  不限
实名成本    1 元 2 元 否   否
建站(国内)  需备案 需备案 需备案 需备案
建站(海外节点)    看节点 香港节点可   无海外免费   无
适用  个人穿透/RDP/MC 多隧道/MC/轻站   开发调试/临时演示   长期挂 1 个服务
就推荐这个，主要10M速度也快，还带https加密
Sakura Frp-可建站-绑定域名-需要实名1块
https://www.natfrp.com
https://www.natfrp.com/user/
https://doc.natfrp.com/launcher/usage.html
普通用户
隧道限速 10 Mibps
隧道数量 2 条
每月流量 5 GiB

IOS
https://github.com/YiHoooong/AirliftSilence
一键开关 iPhone 的「通话录音」提示音（"本次通话正在被录音"） 27.0.1已经测试成功，ios18测试成功ios27.2多名网友报告失效，想用这个功能的尽量别更新

===================
最终选择指南（针对你外贸/跨境场景）
📊 Clash客户端汇总
客户端 维护  Windows macOS Android iOS Linux 仓库  教程
FlClash 🟢 ✅ ✅ ✅ ❌ ✅ 官方  前往
Clash Verge Rev 🟢 ✅ ✅ ❌ ❌ ✅ 官方  前往
ClashMi 🟢 ✅ ✅ ✅ ✅ ✅ 官方  前往
Hiddify Next  🟢 ✅ ✅ ✅ ✅ ✅ 官方  前往
Clash Meta for Android  🟢 ❌ ❌ ✅ ❌ ❌ 官方  前往
Clash Verge 🔴 ✅ ✅ ❌ ❌ ✅ 备份  前往
Clash for Windows 🔴 ✅ ✅ ❌ ❌ ❌ 备份  前往
ClashX  🔴 ❌ ✅ ❌ ❌ ❌ 备份  前往
ClashX Pro  🔴 ❌ ✅ ❌ ❌ ❌ 备份  前往
Clash for Android 🔴 ❌ ❌ ✅ ❌ ❌ 备份  前往
Karing  🟢 ✅ ✅ ✅ ✅ ✅ 官方  前往
Clash Nyanpasu  🟢 ✅ ✅ ❌ ❌ ❌ 官方  前往
Clash-Party 🟢 ✅ ✅ ❌ ❌ ❌ 官方  前往
Surge for iOS 🟢 ❌ ❌ ❌ ✅ ❌ 商店  前往
V2rayN  🟢 ✅ ✅ ❌ ❌ ❌ 官方  前往
Shadowrocket  🟢 ❌ ❌ ❌ ✅ ❌ 商店  前往
Windows：Clash-verge-rev、Clash-Party、FlClash、V2rayN
Mac：Clash-Party和Clash-verge-rev的Mac版本、FlClash
IOS：免费：ClashLite、ClashMi、Egern；付费：小火箭Shadowrocket（最常见）、QuantumultX、Stash、Loon 安卓：ClashMetaforAndroid、FlClash、Surfboard、V2rayNG(不支持Anytls)
Linux：Shell clash（命令行）、Mihomo-Party、clash-verge-rev和FLClash的Linux版本
路由器：OpenWRT的OpenClash、PassWall、梅林Clash
不少机场改用了Anytls协议，只有部分客户端支持，使用前记得确认是否支持，并升级到最新版本。
https://github.com/clashbk/clash
https://www.ermao.net/
https://www.ermao.net/blog/freeappleid/
2026最新免费美区Apple ID共享账号 | Shadowrocket/小火箭下载 | iOS美区账号每日更新
适用场景与受众人群分析
基于长期的测试评估，免费共享Apple ID提供了便捷的临时跨区体验，但也伴随着稳定性的牺牲：
适用人群：仅需单次或偶尔下载境外特有应用（如 Shadowrocket、Clash Mi、TikTok、ChatGPT、Potatso Lite），不打算在 App 内进行购汇或长期订阅的用户。通过共享账号，可实现“即下即走”的零成本需求。
https://www.423down.com/12155.html
不适宜人群：重度依赖海外 iOS 软件生态、需要频繁更新已下载的 App，或有应用内购买（In-App Purchase）需求的使用者。客观结论上，由于共享账号随时面临风控封堵，我们更建议此类受众直接注册属于自己的专属外区 Apple ID，以获取数据隔离的安全保障与应用的长久使用权。

场景一：绝大多数用户（90%的情况） → 首选 V2rayN (Windows) / v2rayNG (Android)
理由：协议支持最全、节点兼容性最好、自带测速和订阅更新、操作简单。对于外贸多节点切换、快速测速选优的需求非常友好。
无需考虑Clash，因为V2rayN的“智能分流+自定义路由”已满足99%的分流需求。
场景二：特殊需求 → 选 Clash 衍生版（如Clash Verge Rev, CMFA）
条件：你已有大量、复杂的Clash配置文件（比如自写了几百行规则，设置了多个代理组做不同策略），迁移到V2rayN格式成本太高。
注意：务必选择 带Meta内核 的版本（如Clash Verge Rev、CMFA），这样才能支持VLESS等新协议。
场景三：已经不推荐的情况 → 原版 Clash for Windows
完全不要选。你资料中的链接 Clash.for.Windows.Setup.latest.exe 是一个过时的、不再维护的版本。用它你会遇到新节点无法连接的问题。
外贸 / 跨境场景选型建议
1. 选 V2rayN 7.19.4 的情况（推荐）
用新机场 / 新节点（VLESS、Reality、Hysteria2 等）
外贸高频切换节点、需要快速测速 / 自动更新
长期稳定使用、看重安全更新与兼容性
多设备 / 多平台统一配置（V2rayN 跨 Win/macOS/Linux）
科学 出国 Windows V2rayN 外贸 跨境 7.23.2
https://appx64.com/v2n
https://github.com/2dust/v2rayN/releases
https://github.com/2dust/v2rayN/releases/download/7.23.2/v2rayN-windows-64.zip
https://gh-proxy.com/github.com/2dust/v2rayN/releases/download/7.23.2/v2rayN-windows-64.zip

Android
https://github.com/2dust/v2rayNg
https://github.com/2dust/v2rayNG/releases/download/2.2.6/v2rayNG_2.2.6_universal.apk
https://gh-proxy.com/github.com/2dust/v2rayNG/releases/download/2.2.6/v2rayNG_2.2.6_universal.apk

Iphone-ios/macairpro笔记本-shadowrocket
https://apps.apple.com/hk/app/shadowrocket/id932747118
https://github.com/2dust/v2rayN/releases
https://github.com/2dust/v2rayN/releases/download/7.23.2/v2rayN-macos-64.dmg
https://gh-proxy.com/github.com/2dust/v2rayN/releases/download/7.23.2/v2rayN-macos-64.dmg
macOS
非zip格式包为安装版，存储文件位置为系统规定的用户文件中
支持的系统版本
macOS 12+
macOS x64
v2rayN-macos-64.zip 执行：chmod +x v2rayN 普通用户运行 ./v2rayN
v2rayN-macos-64.dmg 由于安装包没有签名，会提示应用已损坏；安装后需要运行：xattr -cr /Applications/v2rayN.app
macOS arm64
v2rayN-macos-arm64.zip 执行：chmod +x v2rayN 普通用户运行 ./v2rayN
v2rayN-macos-arm64.dmg 由于安装包没有签名，会提示应用已损坏；安装后需要运行：xattr -cr /Applications/v2rayN.app

Windows/Linux/Mac 安装 Clash Verge
https://www.ermao.net/article/0gematwc/
https://github.com/clash-verge-rev/clash-verge-rev

2. 选 Clash for Windows 的情况（仅特殊）
已有大量 Clash 规则 / 配置，不想迁移
仅用旧协议（Shadowsocks、VMess），无新节点需求
短期过渡，后续计划换 V2rayN 或 Clash Verge Rev
核心功能对比
1. 协议支持（外贸 / 跨境关键）
Clash for Windows
支持：Shadowsocks、VMess、Trojan、Snell、Socks5、HTTP (S)Clash for Windows
不支持：VLESS、Reality、Hysteria2 等新协议
问题：新机场 / 新节点常不兼容，易连不上
V2rayN 7.23.2
全兼容：VMess、VLESS、Trojan、Shadowsocks、Hysteria2、Tuic、Socks5 等
优势：适配绝大多数现代机场配置，新协议 / 新节点兼容性极强
2. 规则与分流（外贸多场景必备）
Clash for Windows
规则系统成熟：域名 / IP / 进程 / GeoIP 分流、代理组（负载均衡 / 自动 fallback）Clash for Windows
适合：复杂规则、精细化分流
局限：规则文件格式与 V2Ray 不互通，迁移麻烦
V2rayN 7.23.2
模式：全局 / PAC / 智能分流、自定义路由、TUN 模式
优势：一键导入订阅、自动更新节点、延迟 / 速度测试
适合：外贸高频切换节点、快速测速选优

目前主流Clash for Windows 客户端
https://dl.ppbox.xyz/ssr/Clash.for.Windows.Setup.latest.exe

Android 科学 出国 机票 白猫CMFA v2.11.24
https://appx64.com/clashmeta
https://github.com/MetaCubeX/ClashMetaForAndroid/releases
https://gh-proxy.com/github.com/MetaCubeX/ClashMetaForAndroid/releases/download/v2.11.27/cmfa-2.11.27-meta-universal-release.apk

https://github.com/MetaCubeX/ClashX.Meta


《中华人民共和国计算机信息网络国际联网管理暂行规定》中规定：
“计算机信息网络直接进行国际联网，必须使用邮电部国家公用电信网提供的国际出入口信道。任何单位和个人不得自行建立或者使用其他信道进行国际联网。”
如违反上述规定，公安机关会责令停止联网，给予警告，可以并处15000元以下的罚款；有违法所得的，没收违法所得。
免责声明
根据《中华人民共和国电信条例》和《中国人民共和国刑法》等相关法律规定，未取得《增值电信业务经营许可证》的情况下，提供代理服务，属于非法行为！此工具本身无任何代理节点服务，仅供个人学习或学术研究，严禁涉嫌违反法律规定的非法用途，否则责任应由软件开发者和违规使用者承担，本站特此说明！
===================

gh加速下载插件
https://chromewebstore.google.com/detail/github-accelerator-github/bcbnfbcmbcoogjihnoediilgpfohkdef?hl=zh-CN&utm_source=ext_sidebar

一、Chrome通用必备（所有人必装）
1. uBlock Origin（广告拦截 + 隐私保护）
功能：拦截网页广告、弹窗、恶意脚本，比 AdBlock 更轻量、无隐私追踪
地址：https://chrome.google.com/webstore/detail/ublock-origin/cjpalhdlnbpafiamejdnhcphjbkeiagm
优势：开源免费、占用内存低、支持自定义规则
2. OneTab（标签页管理）
功能：一键合并所有标签页为列表，释放内存，避免标签页爆炸
地址：https://chrome.google.com/webstore/detail/onetab/chphlpgkkbolifaimnlloiipkdnihall
优势：免费、无广告、支持导出 / 恢复标签页
3. 沉浸式翻译（网页翻译）
功能：双语对照翻译，支持 PDF、视频字幕，适配 99% 网站
地址：https://chrome.google.com/webstore/detail/immersive-translate/bpoadfkcbjbfhfodiogcnhhhpibjhbnh
优势：翻译质量高、无广告、支持多翻译源
4. Bitwarden（密码管理）
功能：跨设备存储密码、自动填充、生成强密码，免费版足够日常
地址：https://chrome.google.com/webstore/detail/bitwarden-free-password-m/nngceckbapebfimnlniiiahkandclblb
优势：开源、安全、无订阅陷阱
| 你的使用方式 | 更适合 |
|---|---|
| 主要在电脑使用，希望密码库自己保管 | **KeePassXC** |
| 手机、电脑经常切换，希望同步省心 | **Bitwarden** |
二、效率办公（打工人 / 学生党）
1. Tampermonkey（油猴脚本）
功能：安装用户脚本，实现网页增强（去广告、自动签到、视频倍速等）
地址：https://chrome.google.com/webstore/detail/tampermonkey/dhdgffkkebhmkfjojejmpbldmpobfkfo
优势：脚本生态丰富、免费、支持自定义
2. Infinity 新标签页（Pro）
功能：自定义新标签页，添加常用网站、壁纸、待办，多端同步
地址：https://chrome.google.com/webstore/detail/infinity-new-tab-pro/nnnkddnnlpamobajfibdffclclhbfnjc
优势：颜值高、功能全、无广告
3. Notion Web Clipper（网页剪藏）
功能：一键保存网页内容到 Notion，支持格式化、去广告
地址：https://chrome.google.com/webstore/detail/notion-web-clipper/knheggckgoiihginacbkhaalnibhilkk
优势：同步快、适配 Notion 所有功能
4. GlobalSpeed（视频倍速）
功能：所有网页视频（B 站、YouTube、网课）自定义倍速（0.25–16x）
地址：https://chrome.google.com/webstore/detail/globalspeed-video-speed-c/fpdnjdlbdmifoocedhkighhlbcidfill
优势：免费、无广告、支持快捷键
三、开发调试（前端 / 技术人员）
1. React Developer Tools（React 调试）
功能：调试 React 组件，查看 props/state、性能分析
地址：https://chrome.google.com/webstore/detail/react-developer-tools/fmkadmapgofadopljbjfkapdkoienihi
优势：官方出品、免费、适配 React 18+
2. Vue.js devtools（Vue 调试）
功能：Vue 组件调试、状态追踪、性能监控
地址：https://chrome.google.com/webstore/detail/vuejs-devtools/nhdogjmejiglipccpnnnanhbledajbpd
优势：官方维护、支持 Vue 2/3
3. Lighthouse（性能审计）
https://www.423down.com/9379.html
功能：Google 官方工具，检测网页性能、SEO、可访问性
地址：https://chrome.google.com/webstore/detail/lighthouse/blipmdconlkpinefehnmjammfjpmpbjk
优势：权威、免费、生成可执行优化报告
4. Wappalyzer（技术栈识别）
功能：一键识别网站技术栈（框架、CMS、服务器、数据库）
地址：https://chrome.google.com/webstore/detail/wappalyzer-technology-pro/gppongmhjkpfnbhagpmjfkannfbllamg
优势：免费、数据全、适合技术调研
5. CSS Peeper（样式查看）
功能：无需开发者工具，一键查看网页颜色、字体、尺寸
地址：https://chrome.google.com/webstore/detail/css-peeper/mbnbehikldjhnfehhnaidhjhoofhcehp
优势：轻量、直观、适合设计还原
四、隐私安全（保护个人数据）
1. Privacy Badger（反追踪）
功能：自动阻止第三方追踪器，保护浏览隐私
地址：https://chrome.google.com/webstore/detail/privacy-badger/pkehgijcmpdhfbdbbnkijodmdjhbjlgp
优势：EFF 出品、开源、免费
2. DuckDuckGo Privacy Essentials
功能：隐私搜索 + 广告拦截 + 追踪防护，一站式隐私保护
地址：https://chrome.google.com/webstore/detail/duckduckgo-privacy-essent/bkdgflcldnnnapblkhphbgpggdiikppg
优势：界面简洁、功能全面
五、内容增强（阅读 / 视频 / 知识）
1. Dark Reader（夜间模式）
功能：全局网页暗黑模式，护眼、减少蓝光
地址：https://chrome.google.com/webstore/detail/dark-reader/eimadpbcbfnmbkopoojfekhnkhdbieeh
优势：免费、无广告、支持自定义亮度 / 对比度
2. GoFullPage（长截图）
功能：一键截取完整网页长图，支持标注、导出
地址：https://chrome.google.com/webstore/detail/gofullpage-full-page-scre/fdpohaocaechififmbbbbbknoalclacl
优势：免费版够用、操作简单
3. 豆包（AI 助手）
功能：网页翻译、文章总结、问答、生词本，字节官方出品
地址：https://chrome.google.com/webstore/detail/doubao-ai-assistant/ojllmjkmjkepdijhoojdojkdfohbdgmm
优势：免费、无广告、适配中文场景
安装与使用提示
官方商店：https://chrome.google.com/webstore（需科学上网）
国内备用：https://chrome.zzzmh.cn（无需科学上网，下载 crx 手动安装）
安装后：在 Chrome 右上角「拼图图标」管理插件，按需启用 / 禁用
原则：插件越少越好，只装常用的，避免占用内存



破解社区
https://www.52pojie.cn
https://www.52pojie.cn/forum-2-1.html
https://www.52pojie.cn/forum-16-1.html
https://www.52pojie.cn/forum-24-1.html
https://www.7xiazai.com
https://www.ghxi.com
https://www.dayanzai.me/
全网免费影视APP合集
https://www.7xiazai.com/tv
Android 酷我音乐
https://www.7xiazai.com/kuwo-apk
/sjshb57/NewLcgR
编辑软件
/notepad-plus-plus/notepad-plus-plus
/cxasm/notepad--
/zufuliu/notepad4
/Jeric-X/SyncClipboard
/dail8859/NotepadNext
https://www.ghxi.com/emeditor.html
https://pan.lanzoub.com/b0aexwn6j
https://www.ghxi.com/editplus.html
https://pan.quark.cn/s/d586d0925b85#/list/share
https://www.ghxi.com/sublimetext4.html
https://pan.quark.cn/s/5a4ee0ab7c79#/list/share
https://code.visualstudio.com/
https://code.visualstudio.com/updates
/pbek/QOwnNotes
https://typora.io/releases/all
https://wwqw.lanzouu.com/iMota30qwwod
/codexu/note-gen
/obsidianmd/obsidian-releases
Sogou搜狗拼音输入法
https://www.7xiazai.com/sogoupy
https://www.lanzout.com/b473311
WinRAR
https://www.7xiazai.com/winrar
开源笔记，自建笔记
/laurent22/joplin
/siyuan-note/siyuan
/TriliumNext/Trilium
/logseq/logseq
硬盘检测工具 CrystalDiskInfo
https://www.lanzout.com/b0bwusbbe
傲软录屏 ApowerREC 录屏软件 Bandicam
https://www.7xiazai.com/apowerrec
https://7xiazai.lanzouw.com/b009ua2kh
https://www.7xiazai.com/bandicam
https://7xiazai.lanzout.com/b009ua6of
谷歌浏览器 Google Chrome
https://www.423down.com/3310.html
https://www.7xiazai.com/chrome
https://www.7xiazai.com/firefox
https://www.microsoft.com/en-us/edge/download
https://www.7xiazai.com/software/
https://www.7xiazai.com/os/
https://www.kxdw.com/soft/
https://www.7xiazai.com/app/
https://www.kxdw.com/games/
https://www.kxdw.com/android/azrj.html
数据库管理系统
/HeidiSQL/HeidiSQL
/dbeaver/dbeaver
Navicat Premium Lite(数据库管理) 
https://www.ghxi.com/navicatlite.html
navicat16/17 mac版无限重置试用期脚本
/shellsec/navicat_for_mac_reset
Thunder 迅雷下载 idm BT下载bitcomet
https://www.7xiazai.com/xunlei12
https://www.7xiazai.com/bitcomet
https://www.7xiazai.com/idm
FlashFXP下载 
https://www.7xiazai.com/flashfxp
/IgorMundstein/WinMemoryCleaner
系统清理CCleaner Pro
https://www.7xiazai.com/ccleaner
开机启动管理
https://www.hibitsoft.ir/
时间同步
http://www.timesynctool.com/
同步备份 Goodsync2go
https://www.7xiazai.com/goodsync
文件对比 Beyond Compare 
https://www.423down.com/2107.html
https://www.7xiazai.com/beyondcompare
向日葵远程控制
https://sunlogin.oray.com/download
https://www.todesk.com/download.html
https://anydesk.com/zhs/
https://rustdesk.com/zh-cn/
/rustdesk/rustdesk
/rustdesk/rustdesk-server
AI开发工具，python，AIAPP
https://www.cursor.com/cn
https://www.trae.com.cn/
https://www.trae.ai  CodeBuddy开发
https://www.python.org/downloads/
https://cherry-ai.com/
https://chatboxai.app/zh
https://www.doubao.com/
https://kimi.moonshot.cn
https://www.n.cn/
网盘，迅雷下载
https://pan.baidu.com/disk/main
https://ai.quark.cn/
https://www.alipan.com/
https://www.xunlei.com/
/pppscn/SmsForwarder
终端管理工具
https://www.chiark.greenend.org.uk/~sgtatham/putty/latest.html
https://www.7xiazai.com/winscp
远程连接 NetSarang Xshell
https://www.423down.com/10045.html
https://www.7xiazai.com/xshell
/microsoft/terminal
/GMYXDS/MstscManager
/RipplePiam/MobaXterm-Chinese-Simplified
/bostrot/wsl2-distro-manager
chrome浏览器升级
/libsgh/chrome_updater
/henrypp/memreduct
/Archeb/opentrace
文档内容搜索工具 everything
https://www.7xiazai.com/everything
https://anytxt.net/
https://www.voidtools.com/forum/
https://www.dayanzai.me/filelocator.html
https://www.dayanzai.me/quick-search.html
查找重复文件 Duplicate Cleaner Pro
https://www.7xiazai.com/duplicatecleaner
影刀RPA自动化
https://www.yingdao.com/client-download/
https://www.bazhuayu.com/
自动鼠标
/taojy123/KeymouseGo
/microsoft/PowerToys
zTasker 一键式效率倍增器
https://www.everauto.net/cn/index.html
科学上网
https://x-expressway.com/auth/login
浏览器代理端口插件
SwitchyOmega 插件
/FelisCatus/SwitchyOmega/releases
分身APP
https://www.iofomo.com/
https://www.7xiazai.com/xiaoxfenshen
Adobe Photoshop 2025
https://www.423down.com/16475.html
https://www.7xiazai.com/photoshop2025
PC虚拟机，模拟器
https://www.virtualbox.org/wiki/Downloads
https://www.ghxi.com/virtualbox.html
https://download.virtualbox.org/virtualbox/7.2.10/VirtualBox-7.2.10-174163-Win.exe
https://www.ghxi.com/?s=VMware
https://www.7xiazai.com/ldplayer
https://www.ghxi.com/mumumnq.html
https://www.macwk.com/soft/parallels-desktop
易语言社区
https://www.eyuyan.la/
https://bbs.125.la/
WinHex中文破解版
https://www.423down.com/995.html
https://www.7xiazai.com/winhex
教育类破解
https://www.kxdw.com/android/95499.html
https://www.kxdw.com/android/jyxx.html
https://s.kxdw.com/index.php?modelid=12&q=%E6%B4%AA%E6%81%A9
https://www.kxdw.com/android/yemy.html
https://www.ypojie.com/app/page/15
https://www.7xiazai.com/mediaapp/
MACOS，苹果系统，苹果软件
https://www.macwk.com/
https://sysin.org/
https://www.macapp.so/
https://www.macmj.com/
https://www.emshenghuo.com/
https://otmac.cn
https://www.kkmac.com/
/QiuChenly/InjectLib
复制黏贴版
/hluk/CopyQ
/PasteBar/PasteBarApp
一键重装系统，重装系统
https://www.423down.com/win11
普通用户 / 办公 / 挂机：Win11 LTSC2024 纯净版
老电脑 / 老游戏 / 怕折腾：Win10 LTSC 2021 精简版
新硬件 / 3A 大作 / 追求帧率：Win11 25H2 优化版
https://yyczxt.com/
https://rufus.ie/zh/
/pbatard/rufus/
https://www.laomaotao.net/
/ventoy/Ventoy
系统工具，菜单工具，停止更新，开发组件，开机启动，内存清理
https://www.7xiazai.com/startallback
https://greatis.com/stopupdates10/download.htm
http://www.greatissoftware.com/stopupdates10.zip
KMS激活
https://www.7xiazai.com/heu-kms
关闭自带杀毒软件
https://www.ghxi.com/defenderui.html
https://www.ghxi.com/defenderjcgb.html
驱动人生海外版
https://www.lanzout.com/b510453
杀毒电脑管家，软件安装，元宝
https://guanjia.qq.com/
https://guanjia.qq.com/page/product_download.html
火绒
https://www.huorong.cn/person
微信回撤补丁
/huiyadanli/RevokeMsgPatcher
元宝需要组件Microsoft Edge WebView2
https://developer.microsoft.com/zh-cn/microsoft-edge/webview2
SoftGitUp是一个跨平台的软件同步工具
/shellsec/softgitup
软件卸载
/Klocman/Bulk-Crap-Uninstaller
WPS Office 2023 v12.8.2.21555 专业增强版 永久激活
https://appx64.com/wps-office-2023



# [2026-05-14] Microsoft .NET Runtime(.NET8.0) v8.0.26
https://www.423down.com/15626.html
# [2026-05-12] 微信PC版 (WeChat)  4.1.9.35.0 多开防撤回版
https://www.423down.com/8718.html
# [2026-05-12] 微信电脑版(WeChat) v4.1.9.35.0 官方正式版
https://www.423down.com/12027.html
# [2026-05-12] ES文件浏览器APP_v4.4.3.6 去广告破解VIP版
https://www.423down.com/6011.html
# [2026-05-12] 电影天堂APP(高清影视软件)v2.1.0.0去广告版
https://www.423down.com/8121.html
# [2026-05-12] 橘汁视频APP(高清影视软件)v3.0.1.6去广告版
https://www.423down.com/15180.html
# [2026-05-12] Mozilla Firefox(火狐浏览器)v150.0.3 正式版
https://www.423down.com/2469.html
# [2026-05-12] FileZilla Free v3.70.5 /  PRO v3.70.5 破解版
https://www.423down.com/10189.html
# [2026-05-12] 系统监控工具 Process Monitor v4.02 汉化版
https://www.423down.com/13008.html
# [2026-05-11] 系统启动项管理工具Autoruns_v14.20 汉化版
https://www.423down.com/2701.html
# [2026-05-11] Google Play(谷歌商店APP) v51.3.24 官方版
https://www.423down.com/1279.html
# [2026-05-11] GKD跳广告APP(安卓跳过广告)v1.12.0Beta9
https://www.423down.com/17084.html
# [2026-05-11] 红果短剧APP(红果免费短剧) v7.1.9.69 VIP版
https://www.423down.com/16823.html
# [2026-05-11] 扫描全能王APP(CamScanner)v7.16.5解锁版
https://www.423down.com/8129.html
# [2026-05-11] 开发助手app(安卓逆向分析)v9.3.0解锁专业版
https://www.423down.com/10212.html
# [2026-05-11] YY语音PC客户端 v9.55.0.0 去广告绿色纯净版
https://www.423down.com/58.html
# [2026-05-10] 360安全浏览器16 v16.1.6018.0去广告绿色版
https://www.423down.com/16617.html
# [2026-05-10] KMS_VL_ALL_AIO中文版(KMS激活工具)V55
https://www.423down.com/6259.html
# [2026-05-09] 不忘初心 Win11 v25H2(26200.8328)游戏版
https://www.423down.com/16862.html
# [2026-05-09] 不忘初心 Win11 v25H2(26200.8328)精简版
https://www.423down.com/16861.html
# [2026-05-09] WinRAR(注册商业版)v7.22 Final 中文特别版
https://www.423down.com/2996.html
# [2026-05-09] PhotoDirector v17.4.1707.0 相片大师2026
https://www.423down.com/16865.html
# [2026-05-09] 雷电模拟器9(64) v9.5.13.0 去广告绿色纯净版
https://www.423down.com/14102.html
# [2026-05-09] 完美解码(高清影音解码包)2026.05.08 最新版
https://www.423down.com/10813.html
# [2026-05-08] 进程管理工具Process Explorer 17.12 汉化版
https://www.423down.com/2455.html
# [2026-05-08] Topaz Video(Ai视频修复软件) v1.5.0 破解版
https://www.423down.com/16837.html
# [2026-05-08] Topaz Gigapixel(AI图像放大)v1.2.0.0破解版
https://www.423down.com/16844.html
# [2026-05-08] Photoshop 2026 v27.6.0.11中文绿色便携版
https://www.423down.com/16873.html
# [2026-05-08] Adobe Illustrator 2026 v30.4.0.226 特别版
https://www.423down.com/16869.html
# [2026-05-08] AnyDesk远程工具免费版v9.7.3.0 中文绿色版
https://www.423down.com/3324.html
# [2026-05-08] Microsoft Edge v148.0.3967.54绿色便携版
https://www.423down.com/12265.html
# [2026-05-08] Microsoft Edge v148.0.3967.54官方正式版
https://www.423down.com/9450.html
# [2026-05-08] Windows 11 26H1 Build 28000.1896 RTM
https://www.423down.com/17004.html
# [2026-05-08] 不忘初心 Win7 SP1 7601.28117 美化精简版
https://www.423down.com/15607.html
# [2026-05-08] 不忘初心 Win7 SP1 7601.28117 纯净精简版
https://www.423down.com/12304.html
# [2026-05-07] Total Commander中文增强版v11.57 正式版
https://www.423down.com/9503.html
# [2026-05-07] 万兴pdf绿色便携版PDFelement Pro 12.1.17
https://www.423down.com/15462.html
# [2026-05-07] 万兴pdf中文破解版PDFelement Pro 12.1.17
https://www.423down.com/15460.html
# [2026-05-07] Foobar2000汉化版(高保真音频播放器)2.25.8
https://www.423down.com/1967.html
# [2026-05-07] 4DDiG DLL Fixer(Dll修复工具)v1.0.8 破解版
https://www.423down.com/17079.html
# [2026-05-07] Yamicsoft Windows Manager 2.3.7 破解版
https://www.423down.com/15884.html
# [2026-05-07] 123云盘PC版客户端 v3.1.5.0_屏蔽更新绿色版
https://www.423down.com/14661.html
# [2026-05-07] 夸克网盘PC版客户端 v3.1.4.0 屏蔽更新绿色版
https://www.423down.com/17076.html
# [2026-05-06] Windows 11 25H2 Build 26200.8328 RTM
https://www.423down.com/16516.html
# [2026-05-06] Windows 11 LTSC 2024 Build 26200.8328
https://www.423down.com/16515.html
# [2026-05-06] Adobe Media Encoder 2026(26.2.2)特别版
https://www.423down.com/16929.html
# [2026-05-06] Adobe Premiere 2026 (v26.2.2.3.0) 特别版
https://www.423down.com/16932.html
# [2026-05-06] Google Chrome v148.0.7778.97绿色便携版
https://www.423down.com/791.html
# [2026-05-06] VueScan Professional 9.8.53.18绿色便携版
https://www.423down.com/15205.html
# [2026-05-06] 3DMark解锁企业版(显卡测试软件)2.32.8853
https://www.423down.com/11529.html
# [2026-05-05] zRenamer批量改名工具中文版 v2.0.0 绿色版
https://www.423down.com/16755.html
# [2026-05-05] IsMyHdOK中文版(硬盘基准测试工具)v4.45.0
https://www.423down.com/10509.html
# [2026-05-05] 小修 Win11 v25H2(26200.8328)稳定极限版
https://www.423down.com/15354.html
# [2026-05-05] 小修 Win11 v25H2(26200.8328)轻度精简版
https://www.423down.com/16518.html
# [2026-05-05] 小修 Win11 v23H2(22631.4169)稳定极限版
https://www.423down.com/12425.html
# [2026-05-05] 小修 Win11 v23H2(22631.4169)轻度精简版
https://www.423down.com/13937.html
# [2026-05-05] Bandizip解压缩软件 v7.43 正式版破解专业版
https://www.423down.com/9735.html
# [2026-05-04] Acronis True Image 2026 (ATI2026)精简版
https://www.423down.com/17048.html
# [2026-05-04] XYplorer文件管理器v28.30.0600 绿色便携版
https://www.423down.com/16874.html
# [2026-05-04] XYplorer文件管理器v27.20.1400 绿色便携版
https://www.423down.com/9854.html
# [2026-05-03] 微软激活脚本多合一(MAS中文版)3.11 汉化版
https://www.423down.com/6707.html
# [2026-05-03] Microsoft Activation Scripts 3.11.0 (MAS)
https://www.423down.com/13185.html
# [2026-05-03] Rufus中文版(U盘引导盘制作工具)v4.14.2377
https://www.423down.com/10080.html
# [2026-05-03] 文件解锁器 IObit Unlocker v1.3.0.12 绿色版
https://www.423down.com/10564.html
# [2026-05-03] Acrobat Pro DC2026.001.21529绿色便携版
https://www.423down.com/14559.html
# [2026-05-03] Acrobat Pro DC2026.001.21529中文特别版
https://www.423down.com/13351.html
# [2026-05-03] Autodesk Revit 2027.0.2_多语言中文特别版
https://www.423down.com/17035.html
# [2026-05-03] Autodesk永久激活补丁 v2026.05.02 (NLM)
https://www.423down.com/10801.html
# [2026-05-03] Adobe InCopy 2026 (v21.2.0.060.0)特别版
https://www.423down.com/16892.html
# [2026-05-03] Adobe InDesign 2026 (v21.3.0.060)特别版
https://www.423down.com/16880.html
# [2026-05-03] Adobe Dreamweaver 2021(v21.8.0)特别版
https://www.423down.com/10068.html
# [2026-05-03] Adobe After Effects 2026 (v26.2.1)_特别版
https://www.423down.com/16930.html
# [2026-05-03] Adobe Acrobat PRO DC v2026.001.21529
https://www.423down.com/5670.html
# [2026-05-03] Adobe Acrobat Reader DC v26.001.21529
https://www.423down.com/10597.html
# [2026-04-30] HyperSnap(截图软件)v9.8.0 中文绿色特别版
https://www.423down.com/1151.html
# [2026-04-29] Camtasia 2026 (v26.1.2.16723) 中文破解版
https://www.423down.com/15112.html
# [2026-04-29] Topaz Photo汉化破解版v1.5.1.0 绿色便携版
https://www.423down.com/16849.html
# [2026-04-29] Adobe Photoshop 2026 v27.6.0.11 特别版
https://www.423down.com/16866.html
# [2026-04-29] 万兴优转UniConverter17.3.5.562中文破解版
https://www.423down.com/9267.html
# [2026-04-29] AIDA64 Extreme(硬件检测软件)v8.30中文版
https://www.423down.com/887.html
# [2026-04-29] SolidWorks 2026 SP2.1 Full Premium x64
https://www.423down.com/16917.html
# [2026-04-28] Acronis True Image 2026 (v30.2.1.42980)
https://www.423down.com/12317.html
# [2026-04-28] Topaz Photo(Ai图像修复软件) v1.5.1 破解版
https://www.423down.com/16841.html
# [2026-04-28] 7-Zip解压软件 7-Zip 26.01 Final 中文优化版
https://www.423down.com/5228.html
# [2026-04-28] 文件对比工具WinMerge v2.16.56中文绿色版
https://www.423down.com/13760.html
# [2026-04-28] 4K Video Downloader+ 26.1.1.0355破解版
https://www.423down.com/15386.html
# [2026-04-27] 福昕高级PDF编辑器v2026.1.1.36485 专业版
https://www.423down.com/12482.html
# [2026-04-27] 福昕Pdf阅读器免费版Foxit Reader 2026.1.1
https://www.423down.com/3843.html
# [2026-04-27] Coolutils Total PDF Converter 6.5.0.157.0
https://www.423down.com/10815.html
# [2026-04-27] 微PE工具箱64位v2.3 2026.04.26 维护增强版
https://www.423down.com/16900.html
# [2026-04-27] SnapShot(硬盘备份软件)v1.51.0.125 汉化版
https://www.423down.com/9700.html
# [2026-04-27] MX Player(mx播放器) v2.12.6 本地去广告版
https://www.423down.com/13273.html
# [2026-04-27] 酷我音乐APP 12.1.4.0 去广告svip永久破解版
https://www.423down.com/2405.html
# [2026-04-26] CCleaner Professional 6.40 中文绿色便携版
https://www.423down.com/716.html
# [2026-04-26] 360极速浏览器X64 v23.1.1216.0 绿色便携版
https://www.423down.com/13808.html
# [2026-04-25] Mirillis Action中文破解版v4.48.1绿色便携版
https://www.423down.com/9693.html
# [2026-04-24] 开始菜单工具Stardock Start11 v2.70 破解版
https://www.423down.com/12751.html
# [2026-04-24] CCleaner Professional 7.7.1313 中文破解版
https://www.423down.com/16897.html
# [2026-04-24] Ventoy中文版(装机神器U盘启动工具)v1.1.12
https://www.423down.com/10242.html
# [2026-04-24] Perfectly Clear WorkBench v5(5.1.0.3200)
https://www.423down.com/13843.html
# [2026-04-24] Coolutils Total Excel Converter v7.1.0.113
https://www.423down.com/10854.html
# [2026-04-23] 傲梅轻松备份AOMEI Backupper v8.3破解版
https://www.423down.com/9820.html
# [2026-04-22] Windows 11 26H1官方正式版2026年04月版
https://www.423down.com/16942.html
# [2026-04-22] Windows 11 25H2官方正式版2026年04月版
https://www.423down.com/16522.html
# [2026-04-22] WindowsServer2025官方正式版26年04月版
https://www.423down.com/16521.html
# [2026-04-22] WindowsServer2022官方正式版26年04月版
https://www.423down.com/12193.html
# [2026-04-22] Java SE Development Kit 26(JDK)_v26.0.1
https://www.423down.com/17060.html
# [2026-04-22] Java SE Development Kit 25(JDK)_v25.0.3
https://www.423down.com/8218.html
# [2026-04-22] Java SE Development Kit 8 (JDK) v8.0.491
https://www.423down.com/2147.html
# [2026-04-21] Chrome++(Chrome浏览器增强软件)v1.16.0
https://www.423down.com/1395.html
# [2026-04-21] 虚拟机软件 VirtualBox v7.2.8 Build 173730
https://www.423down.com/4937.html
# [2026-04-21] PDF-XChange Editor 10.8.5.410中文破解版
https://www.423down.com/8466.html
# [2026-04-21] 火狐浏览器 tete009 Firefox v150.0.0 便携版
https://www.423down.com/2482.html
# [2026-04-21] Win10 LTSC 2021(19044.7184) 小修精简版
https://www.423down.com/13227.html
# [2026-04-21] Win10 v22H2(19045.7184) 小修深度精简版
https://www.423down.com/15068.html
# [2026-04-21] Win10 v22H2(19045.7184) 小修轻度精简版
https://www.423down.com/12118.html
# [2026-04-21] Win11 LTSC 2024(26200.8246) 小修精简版
https://www.423down.com/16517.html
# [2026-04-20] Glary Utilities中文破解版v6.41.0 绿色便携版
https://www.423down.com/1027.html
# [2026-04-20] HD Video Converter Factory Pro v28.9.00
https://www.423down.com/9328.html
# [2026-04-19] 搜狗拼音输入法PC版v16.4.0.3497精简优化版
https://www.423down.com/587.html
# [2026-04-19] SketchUp Pro 2026 (v26.1.256) 中文特别版
https://www.423down.com/16852.html
# [2026-04-18] Win11 v26H1(28000.1836) 小修稳定极限版
https://www.423down.com/17009.html
# [2026-04-18] Win11 v26H1(28000.1836) 小修轻度精简版
https://www.423down.com/17005.html
# [2026-04-18] Windows 11 23H2 Build 22631.6936 RTM
https://www.423down.com/15606.html
# [2026-04-18] Windows 10 22H2 Build 19045.7184 RTM
https://www.423down.com/14350.html
# [2026-04-18] Adobe Lightroom Classic 15.3.0.11 特别版
https://www.423down.com/16871.html
# [2026-04-17] 微软常用运行库合集(vc运行库合集)v26.04.16
https://www.423down.com/10835.html
# [2026-04-16] Master PDF Editor破解版v5.9.98绿色便携版
https://www.423down.com/10473.html
# [2026-04-16] Visual C++运行库合集(vc运行库合集)v104.0
https://www.423down.com/7959.html
# [2026-04-16] Windows 10 LTSC 2021 Build 19044.7184
https://www.423down.com/12850.html
# [2026-04-16] Adobe Camera Raw(RAW处理工具)v18.3.0
https://www.423down.com/10363.html
# [2026-04-16] 3D数字雕刻软件ZBrush 2026.2.0中文破解版
https://www.423down.com/16822.html
# [2026-04-15] 微软 Office 2024 批量许可版26年04月更新版
https://www.423down.com/16370.html
# [2026-04-14] Ookla Speedtest测速安卓版 v7.0.3 去广告版
https://www.423down.com/6109.html
# [2026-04-14] IObit Uninstaller Pro_v15.4.0.1_中文破解版
https://www.423down.com/7732.html
# [2026-04-14] Foxit PDF Editor Pro v14.0.4_Build_33508
https://www.423down.com/15397.html
# [2026-04-14] ACDSee Photo Studio 2026(v19.1.0.4501)
https://www.423down.com/16827.html
# [2026-04-13] Filmora v15.3.20.18660万兴喵影中文破解版
https://www.423down.com/12932.html
# [2026-04-13] Adobe Animate 2024 (v24.0.13.05) 特别版
https://www.423down.com/16742.html
# [2026-04-12] 威力导演2026 PowerDirector v24.3.1608.0
https://www.423down.com/16830.html
# [2026-04-11] IDM UltraEdit中文破解版 v32.2.0.24 绿色版
https://www.423down.com/911.html
# [2026-04-11] IDM UEStudio中文破解版v25.2.0.24 绿色版
https://www.423down.com/9082.html
# [2026-04-10] GoodSync数据同步备份软件12.9.28.8破解版
https://www.423down.com/11590.html
# [2026-04-10] Luminar Neo中文破解版 v1.27.0 绿色便携版
https://www.423down.com/14621.html
# [2026-04-09] Maye Nano 5.5.1.260409 桌面快速启动工具
https://www.423down.com/10483.html
# [2026-04-09] R-Studio(数据恢复软件)V9.5.191742 破解版
https://www.423down.com/8132.html
# [2026-04-08] WPS Office国际版 v18.25.1 WPS安卓破解版
https://www.423down.com/6759.html
# [2026-04-08] QQ音乐PC版v22.16.00 QQ音乐去广告绿色版
https://www.423down.com/193.html
# [2026-04-08] Google Earth Pro 7.3.7.1155 谷歌地球PC版
https://www.423down.com/920.html
# [2026-04-07] AOMEI Partition Assistant(分区助手)10.10
https://www.423down.com/5969.html
# [2026-04-07] SumatraPDF(轻量级pdf阅读器)v3.6.1正式版
https://www.423down.com/775.html
# [2026-04-07] MKVToolNix中文版(MKv封装工具)v98.0.00
https://www.423down.com/13748.html
# [2026-04-07] Wing FTP Server (FTP服务器) v8.1.4 破解版
https://www.423down.com/13013.html
# [2026-04-05] Adobe Bridge 2026 (v16.0.2.23.00) 破解版
https://www.423down.com/16872.html
# [2026-04-04] pdfFactory Pro v9.25.0 / FinePrint v12.25
https://www.423down.com/10048.html
# [2026-04-04] 中望3D 2026 SP2(ZW3D2026中文版)破解版
https://www.423down.com/16788.html
# [2026-04-02] Bandizip解压缩软件 v8.00 测试版破解专业版
https://www.423down.com/17022.html
# [2026-04-02] IceCream PDF Editor Pro v3.30 中文破解版
https://www.423down.com/13078.html
# [2026-04-01] Rider 2026 中文破解版 (v2026.1.0.0) 最新版
https://www.423down.com/17017.html
# [2026-04-01] PyCharm2026中文破解版v2026.1.0.0最新版
https://www.423down.com/14953.html
# [2026-03-31] WebStorm2026中文破解版v2026.1.0最新版
https://www.423down.com/14955.html
# [2026-03-31] PhpStorm2026中文破解版v2026.1.0 最新版
https://www.423down.com/14962.html
# [2026-03-31] IDEA2026中文破解版 IDEA 2026.1.0 最新版
https://www.423down.com/14957.html
# [2026-03-31] DataGrip2026 中文破解版 v2026.1.0 最新版
https://www.423down.com/16995.html
# [2026-03-31] CLion2026 中文破解版 (v2026.1.0.0) 最新版
https://www.423down.com/16991.html
# [2026-03-31] RubyMine2026中文破解版v2026.1.0 最新版
https://www.423down.com/16987.html
# [2026-03-30] Boris FX Vegas Pro 2026.0.0.66 中文破解版
https://www.423down.com/16984.html
# [2026-03-30] 开始菜单工具StartAllBack3.9.22.5362破解版
https://www.423down.com/12420.html
# [2026-03-30] 闪豆下载器(多平台视频批量下载器)20260329
https://www.423down.com/13722.html
# [2026-03-28] Inventor Professional 2027.0.0 中文破解版
https://www.423down.com/16983.html
# [2026-03-28] Autodesk 3DS MAX 2027.0.0.0 中文破解版
https://www.423down.com/16982.html
# [2026-03-28] Autodesk MAYA 2027.0.0_玛雅2027破解版
https://www.423down.com/16981.html
# [2026-03-28] Autodesk AutoCAD 2027.0.0_中文破解版本
https://www.423down.com/16978.html
# [2026-03-27] ReSharper2025中文破解版v2025.3.4 最新版
https://www.423down.com/15037.html
# [2026-03-27] Advanced SystemCare Ultimate 18.2.0.91
https://www.423down.com/14943.html
# [2026-03-25] Advanced SystemCare 19 Pro v19.3.0.200
https://www.423down.com/10398.html
# [2026-03-25] Wise Registry Cleaner 11 Pro v11.3.2.734
https://www.423down.com/7736.html
# [2026-03-24] Hasleo WinToUSB 10.5 / WinToHDD 7.0.0
https://www.423down.com/8187.html
# [2026-03-23] DxO PhotoLab v9.6.0 Build 631中文破解版
https://www.423down.com/16790.html
# [2026-03-21] 万兴图示中文破解版 EdrawMax 15.1.6.1498
https://www.423down.com/8077.html
# [2026-03-21] ScreenToGif(gif工具GIF录制软件) v2.43.0.0
https://www.423down.com/6670.html
# [2026-03-18] Flash Player(Flash插件) v34.0.0.376 纯净版
https://www.423down.com/13691.html
# [2026-03-18] Flash Player(Flash插件) v34.0.0.376 官方版
https://www.423down.com/14459.html
# [2026-03-16] Notepad4(Notepad2中文版) v26.03 r6058
https://www.423down.com/1673.html
# [2026-03-15] 剪映APP(视频剪辑软件)v19.0.0.0 剪映破解版
https://www.423down.com/12214.html
# [2026-03-15] CPUID CPU-Z中文版(CPU检测工具)_v2.19.0
https://www.423down.com/644.html
# [2026-03-15] cFosSpeed网络加速器13.10.3005中文破解版
https://www.423down.com/4328.html
# [2026-03-11] 格式工厂FormatFactory v5.22 去广告绿色版
https://www.423down.com/1072.html
# [2026-03-10] priPrinter Professional v7.0.0.2620 破解版
https://www.423down.com/10348.html
# [2026-03-08] Internet Download Manager 6.42.63 IDM
https://www.423down.com/575.html
# [2026-03-08] Adobe Dimension 2026(4.1.8.4754)破解版
https://www.423down.com/9865.html
# [2026-03-06] XMind 2026中文破解版 26.02.04171 特别版
https://www.423down.com/15116.html
https://www.hybase.com/pc/windows/918.html
# [2026-03-05] CorelDRAW 2026 (v27.0.0.121) 中文企业版
https://www.423down.com/13374.html
# [2026-03-05] CorelDRAW 2026 (v27.0.0.121) 中文特别版
https://www.423down.com/13364.html
# [2026-03-04] CorelDRAW Technical Suite 2026(v27.0.0)
https://www.423down.com/13370.html
# [2026-03-04] CorelDRAW Graphics Suite 2026 (v27.0.0)
https://www.423down.com/13361.html
# [2026-03-03] PowerISO中文版(虚拟光驱软件)v9.3.0便携版
https://www.423down.com/10409.html
# [2026-03-01] 易术虚拟定位助手|钉钉打卡神器|永久免费解锁
https://www.423down.com/14646.html
# [2026-02-27] Windows 7 / 2008R2合集2026年2月最终版
https://www.423down.com/13943.html
# [2026-02-27] VMware Workstation v25H2u1中文精简版
https://www.423down.com/14702.html
# [2026-02-26] VMware Workstation PRO 25H2u1 官方版
https://www.423down.com/14133.html
# [2026-02-12] Office Installer中文版(office安装工具)v1.36
https://www.423down.com/16432.html
# [2026-02-12] Root Explorer(RE管理器app)v4.12.9 最新版
https://www.423down.com/2020.html
# [2026-02-12] Via浏览器APP v7.0.0.0 最新Via浏览器谷歌版
https://www.423down.com/5139.html
# [2026-02-12] X浏览器安卓最新版v5.5.2 X浏览器APP谷歌版
https://www.423down.com/12331.html
# [2026-02-11] HiBit Uninstaller(Hibit卸载软件工具) 4.0.10
https://www.423down.com/9979.html
# [2026-02-10] Revo Uninstaller中文破解版 v5.4.7.0 绿色版
https://www.423down.com/8544.html
# [2026-02-08] Inventor Professional 2026.2.1 中文破解版
https://www.423down.com/16736.html
# [2026-02-08] Autodesk Revit 2026.4.0_多语言中文破解版
https://www.423down.com/16741.html
# [2026-02-08] Autodesk 3DS MAX 2026.3.2.0 中文破解版
https://www.423down.com/16735.html
# [2026-02-06] MathType中文破解版(数学公式编辑器)v7.11
https://www.423down.com/11080.html
# [2026-02-05] PlayerFab中文破解版(3D蓝光播放器) 7.0.5.5
https://www.423down.com/13274.html
# [2026-02-05] PCMark解锁专业版(基准测试软件)v2.3.2912
https://www.423down.com/13945.html
# [2026-02-05] Win11 v23H2(22631.6495) 小修稳定极限版
https://www.423down.com/13922.html
# [2026-02-04] GoldWave中文版(音频编辑器)v7.04.0便携版
https://www.423down.com/1199.html
# [2026-02-02] Autodesk MAYA 2026.3.0_玛雅2026破解版
https://www.423down.com/16732.html
# [2026-01-30] UltraCompare中文版 v25.0.0.10 绿色破解版
https://www.423down.com/8674.html
# [2026-01-29] Win11 v23H2(22631.6495) 小修轻度精简版
https://www.423down.com/11964.html
# [2026-01-26] Character Animator 2026 (v26.0.0)_破解版
https://www.423down.com/16933.html
# [2026-01-25] Adobe Audition 2026 (v26.0.0.056) 破解版
https://www.423down.com/16928.html
# [2026-01-23] 文件搜索工具Everything v1.4.1.1032 正式版
https://www.423down.com/2921.html
# [2026-01-23] 傲软录屏(ApowerREC)v1.8.5.1.0 中文破解版
https://www.423down.com/14524.html
# [2026-01-21] Java SE Development Kit 21(JDK)v21.0.10
https://www.423down.com/13222.html
# [2026-01-21] Java SE Development Kit 17(JDK)v17.0.18
https://www.423down.com/8537.html
# [2026-01-20] 比特彗星(BitComet) v2.20 解锁全功能豪华版
https://www.423down.com/9377.html
# [2026-01-19] 010 Editor 汉化破解版 v16.0.3 免安装绿色版
https://www.423down.com/10378.html
# [2026-01-19] Windows Server 2025 25H2 26200.32234
https://www.423down.com/16513.html
# [2026-01-18] Win10 LTSC 2021(19044.6809) 不忘初心版
https://www.423down.com/12849.html
# [2026-01-18] 不忘初心Windows 10 LTSC 2021纯净精简版
https://www.423down.com/12854.html
# [2026-01-16] Adobe Premiere Pro 2025 (v25.6.4) 破解版
https://www.423down.com/16486.html
# [2026-01-16] Adobe After Effects 2025 (v25.6.4)_破解版
https://www.423down.com/16489.html
# [2026-01-16] Adobe Media Encoder 2025 v25.6.4破解版
https://www.423down.com/16492.html
# [2026-01-16] Adobe Audition 2025 (v25.6.4.002) 破解版
https://www.423down.com/16493.html
# [2026-01-15] 网易云音乐PC版_v3.1.26.204919 绿色便携版
https://www.423down.com/15355.html
# [2026-01-15] 010 Editor(十六进制编辑器)V16.0.3.0破解版
https://www.423down.com/14276.html
# [2026-01-15] UpdatePack7R2 26.01.15 WIN7更新补丁包
https://www.423down.com/9434.html
# [2026-01-14] 微软 Office 2021 批量许可版26年01月更新版
https://www.423down.com/12493.html
# [2026-01-14] 微软 Office 2019 批量许可版26年01月更新版
https://www.423down.com/8946.html
# [2026-01-14] 微软 Office 2016 批量许可版26年01月更新版
https://www.423down.com/8405.html
# [2026-01-14] DxO FilmPack v7.20.0 Build 18 中文破解版
https://www.423down.com/15124.html
# [2026-01-14] DxO PureRAW v5.7.0 Build_12_中文破解版
https://www.423down.com/15128.html
# [2026-01-14] DxO ViewPoint v5.10 Build 607中文破解版
https://www.423down.com/15120.html
# [2026-01-10] 微软Edge浏览器APP 143.0.3650.125 正式版
https://www.423down.com/11370.html
# [2026-01-07] Solid Explorer文件管理器APPv3.2.12破解版
https://www.423down.com/8095.html
# [2026-01-07] RAR手机版(手机解压软件)v7.20.131去广告版
https://www.423down.com/4612.html
# [2026-01-07] alook浏览器安卓版(8倍速手机浏览器)v11.0.0
https://www.423down.com/10670.html
# [2026-01-05] EZ CD Audio Converter v12.4.0.1.0 破解版
https://www.423down.com/11131.html
# [2025-12-31] 系统安装器WinNTSetup中文版 v5.4.2正式版
https://www.423down.com/2478.html
# [2025-12-30] Bandicam中文破解版(班迪录屏) v8.3.0.2533
https://www.423down.com/2119.html
# [2025-12-30] MPC播放器(MPC-BE播放器) v1.8.9.0 正式版
https://www.423down.com/7243.html
# [2025-12-24] Total Uninstall专业版v7.6.2.367 中文破解版
https://www.423down.com/6178.html
# [2025-12-17] Win10 v22H2(19045.6691) 不忘初心纯净版
https://www.423down.com/14318.html
# [2025-12-17] Win10 v22H2(19045.6691) 不忘初心美化版
https://www.423down.com/10764.html
# [2025-12-17] Win10 v22H2(19045.6691) 不忘初心游戏版
https://www.423down.com/15238.html
# [2025-12-17] AAct v4.3.3 / AAct_Network v1.3.0 中文版
https://www.423down.com/6867.html
# [2025-12-17] Zd Soft Screen Secorder中文破解版v12.0.9
https://www.423down.com/6486.html
# [2025-12-11] FastCopy文件快速复制工具5.11.2中文破解版
https://www.423down.com/5904.html
# [2025-12-08] SecureCRT v9.6.3.3599 汉化破解绿色便携版
https://www.423down.com/16881.html
# [2025-11-30] 截图软件FastStone Capture 11.2中文注册版
https://www.423down.com/660.html
# [2025-11-28] uTorrent PRO v3.6.0.47228 去除广告绿色版
https://www.423down.com/8088.html
# [2025-11-25] Uninstall Tool 3.8.1 Build 5740 中文破解版
https://www.423down.com/868.html
# [2025-11-25] Geek Uninstaller(Geek卸载工具)v1.5.3.170
https://www.423down.com/2668.html
# [2025-11-24] wps Office 2023 v12.1.0.23542 专业增强版
https://www.423down.com/15937.html
# [2025-11-23] PicPick Professional_v7.4.1 中文注册绿色版
https://www.423down.com/3986.html
# [2025-11-23] Win11 v23H2(22631.6199) 不忘初心纯净版
https://www.423down.com/13918.html
# [2025-11-23] Win11 v23H2(22631.6199) 不忘初心游戏版
https://www.423down.com/15281.html
# [2025-11-21] PowerDVD播放器V24.0.1105.62极致蓝光版
https://www.423down.com/15732.html
# [2025-11-21] 腾讯QQ PC版v9.7.25(29417) 官方QQ怀旧版
https://www.423down.com/1314.html
# [2025-11-05] Coolutils Total CAD Converter v4.1.0.237
https://www.423down.com/13613.html
# [2025-11-03] Adobe GenP v3.7.1.0 / Adobe Zii v7.0.0.0
https://www.423down.com/8978.html
# [2025-11-03] 百度贴吧App v12.92.1 百度贴吧去广告精简版
https://www.423down.com/4815.html
# [2025-11-03] HiPER Calc Pro (艾泰计算器) v11.2.8 破解版
https://www.423down.com/10601.html
# [2025-11-01] Autodesk AutoCAD 2026.1.1_中文破解版本
https://www.423down.com/16729.html
# [2025-11-01] Aiseesoft Video Converter v10.9.26破解版
https://www.423down.com/15161.html
# [2025-10-29] MindManager 2025_v25.0.208_中文破解版
https://www.423down.com/15221.html
# [2025-10-29] SolidWorks 2025 SP5.0 Full Premium x64
https://www.423down.com/16519.html
# [2025-10-27] Affinity Publisher 2 v2.6.5.3782中文破解版
https://www.423down.com/15190.html
# [2025-10-27] Affinity Designer 2 v2.6.5.3782 中文破解版
https://www.423down.com/15194.html
# [2025-10-27] Affinity Photo v2.6.5.3782_x64 中文破解版
https://www.423down.com/15198.html
# [2025-10-25] 迅雷(v12.4.7.3850) 迅雷12去广告绿色精简版
https://www.423down.com/16780.html
# [2025-10-25] 万能钥匙APP 1.1.53 万能钥匙去广告显密码版
https://www.423down.com/12817.html
# [2025-10-24] 快映视频APP(安卓影视软件)v2.6.8.0去广告版
https://www.423down.com/15292.html
# [2025-10-24] 小苹果影视TV版(盒子影视软件) v1.6.0 纯净版
https://www.423down.com/14903.html
# [2025-10-22] Office 2013-2024 C2R Install中文版7.7.7.7
https://www.423down.com/9225.html
# [2025-10-22] Windows 11 23H2官方最新版2025年10月版
https://www.423down.com/15605.html
# [2025-10-21] Win11 v23H2(22631.6060) 不忘初心美化版
https://www.423down.com/12094.html
# [2025-10-14] Coolutils Total Doc Converter 5.1.0.368.0
https://www.423down.com/13767.html
# [2025-10-13] GitHub Desktop客户端 v3.5.3.0 中文汉化版
https://www.423down.com/10748.html
# [2025-10-13] NetSarang Xshell 8 Build 0087_中文破解版
https://www.423down.com/8196.html
# [2025-10-13] NetSarang Xshell 8 Build 0087_个人免费版
https://www.423down.com/13413.html
# [2025-10-10] 美图秀秀APP(P图软件)v11.21.0去广告破解版
https://www.423down.com/1900.html
# [2025-10-09] Topaz Video AI破解版(视频修复软件) v7.1.5
https://www.423down.com/14531.html
# [2025-10-09] Adobe Illustrator 2025 v29.8.2.003 破解版
https://www.423down.com/16477.html
# [2025-09-28] 中望CAD2026(国产CAD制图软件)中文破解版
https://www.423down.com/16764.html
# [2025-09-28] Mathworks Matlab R2025b (25.2.0) Crack
https://www.423down.com/16789.html
# [2025-09-26] Photoshop 2025精简版v26.11.0 绿色便携版
https://www.423down.com/16502.html
# [2025-09-26] Android AdGuard v4.13 nightly 3 (4.13.5)
https://www.423down.com/11310.html
# [2025-09-22] NTLite2025绿色版2025.8.10552商业授权版
https://www.423down.com/16833.html
# [2025-09-20] Topaz Gigapixel AI破解版v8.4.4 绿色便携版
https://www.423down.com/14128.html
# [2025-09-20] Autodesk Revit 2025.4.3_多语言中文破解版
https://www.423down.com/15822.html
# [2025-09-16] Adobe Bridge 2025 (v15.1.2.737.0) 破解版
https://www.423down.com/16479.html
# [2025-09-16] 苹果iTunes v12.13.8.3 / 12.6.5.3 AppStore
https://www.423down.com/12617.html
# [2025-09-12] 抖音APP(抖音正式版)v35.9.0 最新抖音增强版
https://www.423down.com/12844.html
# [2025-09-11] Topaz Photo AI破解版(图片降噪软件)V4.0.4
https://www.423down.com/14759.html
# [2025-09-10] 微信APP(WeChat) v8.0.63.2920 官方正式版
https://www.423down.com/7041.html
# [2025-09-09] 小红书APP v9.0.0 去广告去更新去内容水印版
https://www.423down.com/16815.html
# [2025-09-09] 美颜相机APP(P图软件)v12.7.90去广告破解版
https://www.423down.com/13384.html
# [2025-09-09] 番茄免费小说 v6.8.9.17 去广告解锁VIP会员版
https://www.423down.com/13591.html
# [2025-09-09] 蓝天视频APP(安卓影视软件)v4.0.0.0去广告版
https://www.423down.com/15865.html
# [2025-09-08] 音效增强工具 FxSound Pro v1.1.36.0 免费版
https://www.423down.com/10533.html
# [2025-09-04] PDF Shaper Ultimate v15.3 中文破解注册版
https://www.423down.com/5006.html
# [2025-08-31] Android AdGuard 4.11.0 Stable (v4.11.63)
https://www.423down.com/9257.html
# [2025-08-30] Adobe Lightroom Classic v14.5.1.1 破解版
https://www.423down.com/16480.html
# [2025-08-29] CentBrowser5.2.1168.83 百分浏览器正式版
https://www.423down.com/7614.html
# [2025-08-28] Topaz Video AI中文破解版v7.1.1绿色便携版
https://www.423down.com/14710.html
# [2025-08-26] MX Player(MX播放器APP)1.93.4破解专业版
https://www.423down.com/1300.html
# [2025-08-26] 狐猴浏览器APP v2.7.3.015 正式版安卓最新版
https://www.423down.com/14575.html
# [2025-08-22] Topaz Photo AI中文破解版v4.0.3绿色便携版
https://www.423down.com/14813.html
# [2025-08-21] Hypic醒图APP(醒图国际版)v6.9.5 Vip破解版
https://www.423down.com/15700.html
# [2025-08-14] GPU-Z中文版(显卡检测工具)V2.68.00 汉化版
https://www.423down.com/3675.html
# [2025-08-10] 永久激活密钥: 12YF5-7BJAI-51QNC-776JH
https://www.423down.com/14933.html
# [2025-07-25] 威力导演2025 PowerDirector v23.6.1923.0
https://www.423down.com/16523.html
# [2025-07-19] VMware Workstation中文精简注册版17.6.4
https://www.423down.com/7931.html
# [2025-07-19] VMware Workstation PRO_v17.6.4_正式版
https://www.423down.com/14542.html
# [2025-07-09] BT下载工具 qBittorrent 5.1.2.10 便携增强版
https://www.423down.com/8421.html
# [2025-07-09] XPlayer万能视频播放器APP_v2.4.7.0_破解版
https://www.423down.com/9798.html
# [2025-07-01] 记忆宫殿app(记忆训练软件)1.2.12免费纯净版
https://www.423down.com/14723.html
# [2025-06-30] 方格音乐PC版(无损音乐播放器)1.7.3 去广告版
https://www.423down.com/15727.html
# [2025-06-28] EasyUEFI破解版(UEFI启动项管理软件) v6.0.1
https://www.423down.com/9929.html
# [2025-06-27] Cinema 4D v2025.3.0 C4D2025中文破解版
https://www.423down.com/16797.html
# [2025-06-27] Adobe InDesign 2025 (v20.4.1.004)破解版
https://www.423down.com/16482.html
# [2025-06-27] Adobe InCopy 2025 (v20.4.1.004.0)破解版
https://www.423down.com/16484.html
# [2025-06-24] 3D数字雕刻软件ZBrush 2025.3.0 中文破解版
https://www.423down.com/16398.html
# [2025-06-20] 硬盘跑分工具CrystalDiskMark v9.0.1中文版
https://www.423down.com/10418.html
# [2025-06-16] 图吧工具箱(硬件检测工具箱)v2025.07 正式版
https://www.423down.com/14026.html
# [2025-06-12] BurnAware Professional 18.7.0 中文破解版
https://www.423down.com/7574.html
# [2025-06-10] 网络抓包工具Wireshark v4.4.7.0 中文绿色版
https://www.423down.com/8105.html
# [2025-06-07] Driver Talent Pro(驱动人生海外版)8.1.12.72
https://www.423down.com/581.html
# [2025-06-04] SketchUp Pro 2025 (v25.0.660) 中文破解版
https://www.423down.com/15844.html
# [2025-06-01] DiskGenius v6.0.1.1645汉化破解绿色单文件
https://www.423down.com/9131.html
# [2025-06-01] DiskGenius Professional  6.0.1.1645 Crack
https://www.423down.com/8073.html
# [2025-05-26] OpenShell中文版(经典开始菜单软件)4.4.196
https://www.423down.com/5725.html
# [2025-05-24] PuTTY中文版(linux远程工具SSH客户端)0.83
https://www.423down.com/11333.html
# [2025-05-23] 优启通VIP版(EasyU) v3.7.2025.0326 最新版
https://www.423down.com/8577.html
# [2025-05-21] xb21cn Win11 v24H2 Build 26200.5603.1
https://www.423down.com/12008.html
# [2025-05-17] 相片大师2025 PhotoDirector v16.4.1715.0
https://www.423down.com/13787.html
# [2025-05-15] xb21cn Win11 v23H2 Build 22635.5335.1
https://www.423down.com/12771.html
# [2025-05-14] xb21cn_Win10 v22H2 Build 19045.5854.1
https://www.423down.com/13996.html



安卓投屏
https://github.com/Genymobile/scrcpy
使用图形化的 Scrcpy 显示和控制您的 Android 设备，由 Electron 驱动
https://github.com/Mu-L/escrcpy




本地终端基本跑模型
PC端有显卡就下载ollama即可

下面给你两条在 iPhone 上跑谷歌 Gemma 的实操路线，路线 A 最省事（官方 App），路线 B 更灵活（自选 GGUF）。都完全离线、不联网、不上传数据。
路线 A：Google AI Edge Gallery（官方、小白首选）
适用：iOS 17+，iPhone 12 及更新（E2B 基本都能跑，E4B 建议 15 Pro / 16 系列 8GB RAM）
1. 下 App
   App Store 搜 Google AI Edge Gallery，开发者认准 Google LLC，国区没有就切美区 ID。
2. 选模型
   打开 App → AI Chat 或 Agent Skills → 模型列表里会有：
   • Gemma 4 E2B IT（约 2.5GB）——首推，速度快、6GB RAM 机器也能跑
   - Gemma 4 E4B IT（约 3.6GB）——质量更好，吃内存，旗舰机再选
3. 下载权重
   点 Download，连 Wi-Fi，别切后台。E2B 大概 2–4 分钟下完，App 会在本机按芯片（A16/A17/A18）做一次编译优化。
4. 开聊 + 验离线
   下完直接进对话，首次加载 10–30 秒。然后开飞行模式再问一句，能答出来就是纯本地跑通了。
5. 顺手可玩的功能
   • Thinking Mode（看链式推理）
   - Ask Image（拍图/选图让模型看）
   • Audio Scribe（本机语音转写/翻译）
   • Prompt Lab（调温度、top-p 等参数）
   坑点：iPhone 12 有用户反馈下不动 E4B，老机型一律先 E2B；长时间生成会发热降速，正常现象。
   路线 B：PocketPal AI（开源、可换任意 GGUF）
   适用：想自己挑量化档位、试 Gemma 3 / 4 以外模型（Qwen、Llama 等）的人。
1. App Store 搜 PocketPal AI（开源，by LLM Ventures / 社区版），装好打开。
2. 底部 Models → + / Add Model → Download from Hugging Face。
3. 搜 Gemma 的 GGUF 仓库，常用：
   • bartowski/google_gemma-4-E2B-it-GGUF → 选 Q4_K_M.gguf（~1.3–2.5GB，均衡档）
   - 老机型（iPhone 13 及以前 4–6GB RAM）→ 找 gemma-3-1b-it-Q4_K_M.gguf（~700MB）
4. 点 Download → 下完点 Load → 进 Chat 就能用，同样断网可聊。
5. 进阶：设置里把 Max Context 调到 2560 左右（Gemma 4 支持 3072，但 A15 别拉满防 OOM），Temperature 做严肃任务降到 0.3 以下。
PocketPal 内置精选列表可能还没收 Gemma 4，需要手动填 HF 仓库名；如果搜不到就确认拼写或换网络。
机型 × 模型速查
机型 RAM 推荐模型
iPhone 16 / 15 Pro 系列 8GB E4B Q4_K_M 舒服，E2B 更省电
iPhone 14 Pro / 14 6GB E2B 稳，E4B 偶尔吃紧
iPhone 13 及更早 4–6GB 只跑 E2B，或退到 Gemma 3 1B Q4
iPhone 12 及以下 ≤4GB 不建议硬跑，容易 OOM
存储留 4–6GB 余量，模型删 App 就一起清掉。
一个判断小技巧
装完别信“它说离线”，真验一次：飞行模式 + 问“1+1 等于几”，答得快且对，就是本机推理；卡住转圈才是偷偷走网。

安卓上跑谷歌 Gemma 端侧模型，思路和 iPhone 一样分官方 App 派和第三方加载派，但生态比 iOS 还乱一点，给你捋清楚：
路线 A：Google AI Edge Gallery（安卓版，最省事）
谷歌把同一个项目也出了 Android 版，目前是早期预览 APK，不在国内商店上架。
• 去 GitHub 搜 google-ai-edge/gallery → Releases 里下 ai-edge-gallery.apk（ARM64）
- 手机允许「未知来源安装」装上
• 打开 → AI Chat → 模型列表里选 Gemma 4 E2B IT（首推）或 E4B IT
• 点下载权重（E2B 约 2.5GB，E4B 约 3.6GB），走 Wi-Fi
- 下完断网问一句，能答就是纯本地
• 支持 Ask Image、Audio Scribe、Prompt Lab，和 iOS 版功能对齐
机型门槛：骁龙 8 Gen2 / 天玑 9300 / 麒麟 9000S 及以上体验好；骁龙 7+ Gen3、8 Gen1 能跑 E2B 但稍慢；4GB RAM 老机别碰 E4B。
路线 B：第三方 App 加载 GGUF（最灵活）
安卓上这类工具比 iOS 多：
• PocketPal AI：有安卓版（GitHub Releases 或 F-Droid），操作和 iOS 一样，HF 搜 bartowski/google_gemma-4-E2B-it-GGUF 下 Q4_K_M.gguf
- LM Studio（安卓内测）：官方出了 Android 内测包，界面和桌面版一致，直接搜 Gemma 4 下载
• Ollama 安卓？ 官方没出，但有 Termux + ollama 野路子（需 root 或高级终端权限，新手不推荐）
- MLC Chat（APK）：Apache TVM 后端，对高通 NPU 利用更好，但模型库更新慢，Gemma 4 可能要等社区配型
安卓特有坑（iPhone 没有的）
1. NNAPI / GPU 委托：AI Edge Gallery 默认走 CPU 也行，但想在骁龙上提速要在设置里开 GPU delegate（部分驱动会崩，崩了退回 CPU）
2. 厂商后台杀进程：小米/OPPO/vivo 要把 App 加内存锁定/自启动白名单，不然生成到一半被回收，报的不是“文件占用”而是直接闪退
3. 存储空间：安卓机容易把权重下到内部存储，记得进 App 设置改默认模型目录到 SD 卡（如果支持），E4B 留 5GB 余量
4. SELinux：极少见，但某些国产 ROM 会拦本机推理引擎 mmap，报类似“user-mapped section”的底层错——这时候反而和你在 Windows 上看到的 Sublime 报错是同一类文件系统锁逻辑（mmap 区域被占）
安卓 vs iPhone 速选
• 不想折腾 → AI Edge Gallery APK + Gemma 4 E2B
• 想换 Qwen/Llama 一起玩 → PocketPal AI
- 骁龙 8 Gen3 且会调 → MLC Chat 开 NPU 推理最快

