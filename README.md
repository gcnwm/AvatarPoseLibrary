# AvatarPoseLibrary Folder Import

把 Unity Project 窗口里的文件夹拖到 Inspector 顶部，一次创建整个姿势组。

## 安装与使用

**[打开安装页，添加到 VCC ↗](https://gcnwm.github.io/AvatarPoseLibrary/)**

确认添加源后，在项目的 Manage Packages 中安装 **AvatarPoseLibrary Folder Import**。请同时保留原版 APL 和它的依赖。

手动订阅地址：`https://github.com/gcnwm/AvatarPoseLibrary/releases/latest/download/index.json`

### 本地安装

1. 在 Unity 2022.3 的 VRChat Avatar 工程里安装 [AvatarPoseLibrary](https://github.com/HhotateA/AvatarPoseLibrary) 1.2.44 和它的依赖。
2. 将发布 ZIP 解压到工程的 `Packages/com.gcnwm.apl-folder-import/`，确保该目录下直接有 package.json。开发时也可以在 Unity Package Manager 里选择 Add package from disk，打开本仓库的 `package/package.json`。
3. 选中挂有 AvatarPoseLibrary 的场景对象，展开组件。将一个或多个 Project 文件夹拖到 Inspector 顶部的 APL 区域。也可在目标组件的右键菜单选 **Import Pose Folder**，适用于同一对象挂了多个库的情况。

每个文件夹追加一个同名组。子目录里的动画也归入这一组，按资源路径和片段名称排序。所有可检索到的 AnimationClip 都会导入，包括动态动画。空目录跳过，已有组保持原样。重复导入会再建组。Ctrl+Z 可撤销整次导入。

## MA 整组预览（1.1.0）

在编辑模式下选中含 APL 组件的对象，点击 Inspector 顶部的 **MA 整组预览…**，也可从组件右键菜单进入。选择姿势组，点击 **Bake 一次并刷新整组**。预览需要 NDMF 1.15.4 或更高版本。

每次刷新会在临时副本上运行一次 NDMF（包括 MA），然后复用同一台相机拍摄组内动画。可以中途取消，已拍好的图片会保留在窗口中。修改服装、动画或姿势组后请手动刷新。关闭窗口会释放快照。

浏览整组时可以保持原版姿势条目折叠。预览窗口不写回缩略图，原版展开单项的行为和上传流程保持不变。预览副本会跳过 APL 的菜单生成，其他 NDMF 插件仍会运行，效果可能与上传后有差异。

## 本地打包

在仓库根目录执行 `pwsh -NoProfile -File ./build.ps1`。脚本只生成 dist 下的包和 VPM 索引。索引预设指向 gcnwm/AvatarPoseLibrary 的 GitHub Releases，版本标签为 v 加包版本号。将 ZIP 和 index.json 同时发布到对应的最新正式 Release 后，才可使用以下订阅地址。还需启用提供原版 APL 的源。

`https://github.com/gcnwm/AvatarPoseLibrary/releases/latest/download/index.json`

扩展仅在编辑器中运行，不包含原版 Resources 或遥测代码。官方依赖自身的隐私设置仍然生效。原项目许可见 LICENSE。
