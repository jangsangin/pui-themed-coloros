## 17.0.2.324

**CN:**

1、针对 SukiSU：调整萌娘 AI 图标载入脚本的时间戳，防止系统覆盖。

2、针对 SukiSU：调整萌娘 AI 图标的卸载脚本，清理图标缓存。

**EN:**

1. For SukiSU: adjusted the timestamp handling in the Moe AI icon loading script to prevent the system from overwriting the icons.

2. For SukiSU: updated the Moe AI icon uninstall script to clean up the icon cache.

## 17.0.1.321

**CN:**

1、以下 AI APP 图标适配萌娘样式：Gemini、Grok、DeepSeek、豆包、千问、Claude、ChatGPT。

2、全部叠加层重签为 V1 + V2 + V3 签名。

3、设置的声音与振动页面顶部图标适配 PUI Themed。

4、删除 AntiDizzyIcon 叠加层，静态 RRO 全部移除。

**EN:**

1. Added Moe-style icons for these AI apps: Gemini, Grok, DeepSeek, Doubao, Qwen, Claude, ChatGPT.

2. All overlays are re-signed with v1 + v2 + v3 signatures.

3. The top icons of the Sound & Vibration page in Settings now follow PUI Themed.

4. Removed the AntiDizzyIcon overlay; all the offending static RROs are gone.

## 17.0.1.320

**CN:**

1、以下 AI APP 图标适配萌娘样式：Gemini、Grok、DeepSeek、豆包、千问、Claude、ChatGPT。

2、全部叠加层重签为 V1 + V2 + V3 签名，清单统一为 SDK 37。

3、设置的声音与振动页面顶部图标适配 PUI Themed。

**EN:**

1. Added Moe-style icons for these AI apps: Gemini, Grok, DeepSeek, Doubao, Qwen, Claude, ChatGPT.

2. All overlays are re-signed with v1 + v2 + v3 signatures, with manifests unified to SDK 37.

3. The top icons of the Sound & Vibration page in Settings now follow PUI Themed.

## 17.0.1.311

**CN:**

1、33 个叠加层添加 v2 签名，现在保持 v1+v2 签名。

2、修正一部分 WebUI 多语言的文体规范。

**EN:**

1. Added v2 signatures to 33 overlays; they now carry both v1 and v2 signatures.

2. Fixed the wording and style conventions in parts of the WebUI translations.

## 17.0.1.308

**CN:**

1、电话本APP图标适配PUI主题。

2、短信APP图标适配PUI主题。

3、小布Next全APP图标适配PUI主题。

4、WLAN和蓝牙页面的图标适配PUI主题。

5、权限管理的页面图标适配PUI主题。

6、USB弹窗页面图标适配PUI主题。

7、修复了全景工作台的替换应用图标不生效。

8、修复了桌面的任务栏设置图标不生效。

**EN:**

1. Contacts app icons adapted to the PUI theme.

2. Messages app icons adapted to the PUI theme.

3. All icons in Breeno Next adapted to the PUI theme.

4. WLAN and Bluetooth page icons adapted to the PUI theme.

5. Permissions management page icons adapted to the PUI theme.

6. USB popup page icons adapted to the PUI theme.

7. Fixed the replacement app icon in Panorama Workbench not taking effect.

8. Fixed the launcher taskbar settings icon not taking effect.

## 17.0.1.275

**CN:**

1、设置的WLAN页面的WiFi图标覆盖PUI主题。

2、修复设备互联空间的智慧车载图标在亮色模式下不生效。

3、设备空间的智慧生活和手表图标覆盖PUI主题。

4、数字内显样式电池大小调整。

5、快捷中心的磁贴添加PUI主题覆盖：OPPO 互传、设备互联、晕车舒缓显示、省电模式、投屏、旁路充电。

6、控制中心的WLAN展开页面WiFi添加PUI主题覆盖。

7、优化快捷中心的磁贴图标风格：无线反向充电、护眼模式、连接至Windows、相机、切换输入法、屏幕共享、儿童模式、AI 语音摘记、悬浮球、环境色自适应、超级省电模式、NFC。

8、通知栏界面的通知设置覆盖PUI主题图标。

**EN:**

1. The WiFi icon on the WLAN settings page now overlays the PUI theme.

2. Fixed an issue where the Smart Car icon in Device Connect wasn't working in bright mode.

3. The Smart Life and Watch icons in Device Connect now overlay the PUI theme.

4. Adjusted the battery size in the digital display style.

5. Added PUI theme overlays to the following tiles in Quick Center: OPPO Share, Device Connect, Motion Sickness Relief Display, Power Saving Mode, Screen Casting, and Bypass Charging.

6. Added PUI theme overlays to the WiFi icon on the expanded WLAN page in Control Center.

7. Optimized the icon style of Quick Center tiles: Wireless Reverse Charging, Eye Protection, Link to Windows, Camera, Input Method Switcher, Screen Share, Kids Space, AI Voice Notes, Floating Assistant, Ambient Color Adaptation, Super Power Saving, and NFC.

8. Notification settings icons in the notification shade now overlay the PUI theme.

## 17.0.1.226

**CN:**

1、修复软重启后模块从列表消失的问题：壁纸改为从 /data/adb/pui_theme 挂载，不再占用模块目录。

2、新增卸载脚本，卸载时清理壁纸缓存与挂载点。

**EN:**

1、Fix the module disappearing after a soft restart: the wallpaper now mounts from /data/adb/pui_theme instead of the module directory.

2、Add an uninstall script that cleans up the wallpaper cache and mount point.
