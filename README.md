# WSL / Docker 部署脚本

在 WSL + Docker 环境里做构建、健康检查、日志排查与媒体下载的一组 shell 脚本。

> 个人项目归档：代码由本机工程整理而来，数据集 / 模型权重 / 虚拟环境 / 密钥均未包含。

## 目录结构

```
├── .gitignore
├── build.sh
├── cancel_dup.sh
├── check_compose.sh
├── check_cp.sh
├── check_stream.sh
├── commit_msg.txt
├── debug_submit.sh
├── diag.sh
├── diag2.sh
├── download_media.sh
├── fix_checkpoint.sh
├── manual_dockerd.sh
├── msg2.txt
├── probe_build_net.sh
├── probe_mirrors.sh
├── quick_status.sh
├── README.md
├── restart_all.sh
├── restart_test.sh
├── resubmit.sh
├── run_tests.sh
├── seed_events.ps1
├── setup_daemon.sh
├── shoot.py
└── ...
```

## 运行

WSL2 + Docker

## 说明

- 归档时只保留源码与小型配置 / 文档，大文件（数据、权重、视频）已排除。
- 原始 README（如有）保留为 `README.original.md`，其中的本机绝对路径仅作参考。
