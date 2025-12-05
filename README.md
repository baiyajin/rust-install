# Rust 环境安装工具

这是一个用于在 Windows 系统上安装和配置 Rust 开发环境的工具集。

## 📁 文件说明

- **rust_install.bat** - Rust 安装脚本，使用国内镜像源加速下载
- **clean_rust.bat** - 清理已安装的 Rust 环境
- **setup_rust_env.ps1** - PowerShell 环境配置脚本，用于设置环境变量
- **rustup-init.exe** - Rust 官方安装程序

## 🚀 使用方法

### 方法一：完整安装流程（推荐）

1. **运行安装脚本**
   ```bash
   rust_install.bat
   ```
   脚本会自动：
   - 使用国内镜像源（USTC 或清华镜像）加速下载
   - 安装 Rust 稳定版工具链
   - 配置 Cargo 使用国内镜像源

2. **配置环境变量**
   ```powershell
   .\setup_rust_env.ps1
   ```
   或者重新打开 PowerShell/CMD 窗口

3. **验证安装**
   ```bash
   rustc --version
   cargo --version
   ```

### 方法二：仅配置环境变量

如果已经通过其他方式安装了 Rust，只需要运行：
```powershell
.\setup_rust_env.ps1
```

## 🧹 清理环境

如果需要重新安装或清理 Rust 环境：
```bash
clean_rust.bat
```

## ⚙️ 配置说明

### 安装目录
- 默认安装到当前目录
- `RUSTUP_HOME`: `当前目录\.rustup`
- `CARGO_HOME`: `当前目录\.cargo`

### 镜像源配置
安装脚本会自动配置以下镜像源：
- **Cargo 镜像**: 清华大学镜像源
- **Rustup 镜像**: USTC 或清华大学镜像源

## 📝 注意事项

1. **管理员权限**：某些操作可能需要管理员权限
2. **网络连接**：首次安装需要网络连接下载工具链
3. **环境变量**：运行 `setup_rust_env.ps1` 后需要重新打开终端窗口，或手动刷新环境变量
4. **路径设置**：脚本中的路径为 `D:\Rust`，如需修改请编辑 `setup_rust_env.ps1` 中的 `$InstallDir` 变量

## 🔧 故障排除

### 安装失败
- 检查网络连接
- 尝试使用官方源（脚本会自动回退）
- 检查磁盘空间是否充足

### 命令未找到
- 确认已运行 `setup_rust_env.ps1`
- 重新打开终端窗口
- 检查环境变量是否正确设置

## 📄 许可证

本项目包含的脚本为开源工具，`rustup-init.exe` 为 Rust 官方安装程序。

## 🔗 相关链接

- [Rust 官网](https://www.rust-lang.org/)
- [Rust 中文社区](https://rustcc.cn/)
- [Cargo 文档](https://doc.rust-lang.org/cargo/)

