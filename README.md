<div align="center">
<h1>Svg4cj</h1>
</div>

<p align="center">
<img alt="" src="https://img.shields.io/badge/release-v1.0.1-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/build-pass-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/cjc-v1.0.0-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/cjcov-NA-red" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/project-open-brightgreen" style="display: inline-block;" />
</p>

## 介绍

Svg4cj是一个SVG图片的解析器和渲染器，解析SVG图片并渲染到页面上。它是一个用仓颉语言编写的适用于鸿蒙系统的三方库。

## 优势

- 能够渲染大多数标准的 SVG 图像
- 性能好、内存占用低

### 特性

1. 支持渲染大多数 SVG 1.1 规范的图像，详见约束与限制

### 源码目录

```shell
├─AppScope
├─doc        # API文档和使用手册存放目录                   
├─entry      # 示例代码文件夹    
├─hvigor  # 构建工具目录              
├─svg    # svg 库文件夹                   
│  └─src
│      └─main
│          ├─cangjie
│          │  └─src           # 库源代码目录
│          └─resources
├─README.md  # svg4cj 介绍及使用说明
```

- `AppScope` 全局资源存放目录和应用全局信息配置目录
- `doc` API文档和使用手册存放目录
- `entry` 工程模块 - 编译生成一个HAP
- `entry src` APP代码目录
- `entry src main` APP项目目录
- `entry src main cangjie` 仓颉代码目录
- `entry src main resources` 资源文件目录
- `svg` 工程模块 - 编译生成一个har包
- `svg src` 模块代码目录
- `svg src main` 模块项目目录
- `svg src main cangjie` 仓颉代码目录
- `svg src main resources` 资源文件目录
- `svg src main cangjie src` 仓颉源码文件目录
- `hvigor` 构建工具目录

### 接口说明

主要类和函数接口说明详见 [API](https://gitcode.com/Cangjie-TPC/svg4cj/blob/develop/doc/feature_api.md)

## 使用说明

### 编译构建

1. 通过中心仓下载安装
      ```bash
      ohpm install @cangjie-tpc/svg
      ```

2. 在项目中使用 svg 项目

   ```arkts
   import { SVGImageView, SVGImageViewModel } from '@cangjie-tpc/svg';
   ```

### 功能示例

```ets
@Entry
@ComponentV2
struct setImageRawFile {
  @Param cjSVGImageViewModel: SVGImageViewModel = new SVGImageViewModel()

  aboutToAppear(): void {
    this.cjSVGImageViewModel.setImageRawfile("3D.svg")
  }

  build() {
    Row() {
      Column() {
        SVGImageView({ model: this.cjSVGImageViewModel })
      }
      .width('100%')
    }
    .height('100%')
  }
}
```

<p align="left">
<img src="https://raw.gitcode.com/Cangjie-TPC/svg4cj/raw/svg4cj_hybrid_cangjie-plugin-5.1.0.828/doc/assets/3D.png" width="30%" >
</p>

## 约束与限制

在下述版本验证通过：

    IDE: DevEco Studio 5.1.0 Release(Build Version: 5.1.0.828)
    Cangjie Support Plugin: DevEco Studio-Cangjie Support Plugin 5.1.0.828

1只支持 SVG 1.1 规范格式图像中的以下元素：
```text
   <svg>
   <g>
   <defs>
   <a>
   <use>
   <path>
   <rect>
   <circle>
   <ellipse>
   <line>
   <polyline>
   <polygon>
   <text>
   <tspan>
   <tref>
   <zwitch> 也是 <switch>
   <symbol>
   <marker>
   <linearGradient>
   <radialGradient>
   <stop>
   <clipPath>
   <textPath>
   <pattern>
   <image>
   <view>
   <mask>
   <style>
```
2. 本库默认支持的 Text 标签内容字体大小约为 17.px，若需要动态调整字体大小，请自行设定。
3. .svg 源文件开头第一行若以回车开头，会导致渲染不生效。请不要以回车开头。
4. .svg 源文件中若颜色值为 #fff，CangjieUI 默认补全为 #000fff，而非 #fff000，建议颜色值手动补全。
5. 暂未支持图片渐变效果。

## 开源协议

本项目基于 [Apache License 2.0](https://gitcode.com/Cangjie-TPC/svg4cj/blob/develop/LICENSE) ，请自由的享受和参与开源。

## 参与贡献

欢迎给我们提交PR，欢迎给我们提交Issue，欢迎参与任何形式的贡献。