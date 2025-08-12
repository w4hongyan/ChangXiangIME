# 倒序输入方案

本项目是一个用于 [Rime 输入法引擎](https://rime.im/) 的倒序输入方案。

## 功能

用户输入的编码会经过 `lua/daoxu_processor.lua` 脚本处理，实现倒序上屏。

## 安装

1.  将 `daoxu.dict.yaml` 和 `daoxu.schema.yaml` 文件复制到您的 Rime 用户配置目录下。
2.  将 `lua` 文件夹复制到您的 Rime 用户配置目录下。
3.  修改 `default.custom.yaml`，在 `schema_list` 中添加 `{schema: daoxu}`。
4.  重新部署 Rime 输入法。

## 使用

在输入法菜单中选择“倒序输入”即可开始使用。
