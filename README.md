# XDG Environment Setup Script for Windows

## 1. 概要

このプロジェクトは、Windows環境にXDGベースディレクトリ仕様ライクなディレクトリ構造と、それに対応する環境変数をセットアップするためのPowerShellスクリプトを提供します。

## 2. 機能

- **ディレクトリ作成**: `C:\xdg` をベースに、`config`, `data`, `cache`, `state` といったサブディレクトリを自動で作成します。
- **環境変数設定**: 作成したディレクトリパスを指すXDG環境変数を、永続的なユーザー環境変数として設定します。
- **インタラクティブな確認**: 実行時に、処理を続行してよいかユーザーに確認を求めます。
- **強制実行オプション**: `-Force` スイッチを付けることで、確認プロンプトをスキップして実行できます。
- **安全性**: スクリプトは冪等性（べきとうせい）を保つように設計されており、既にディレクトリが存在する場合でもエラーを起こさず、既存の環境を破壊しません。

## 3. 要件

- Windows 10 / 11
- PowerShell 5.1 以上

## 4. 使い方

PowerShellを開き、スクリプトが配置されているディレクトリで以下のコマンドを実行します。

### 通常の実行

```powershell
.\setup_xdg_dir_and_env.ps1
```

実行後、処理を続行するか確認メッセージが表示されます。`y`を入力してEnterキーを押すと、セットアップが開始されます。

### 強制実行

確認メッセージなしでセットアップを開始する場合は、`-Force`スイッチを使用します。

```powershell
.\setup_xdg_dir_and_env.ps1 -Force
```

> **Note:**
> もしスクリプトの実行がセキュリティポリシーによってブロックされる場合は、以下のコマンドを実行して、現在のセッションの実行ポリシーを一時的に変更してください。
> ```powershell
> Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
> ```

## 5. セットアップされる内容

スクリプトを実行すると、以下のディレクトリ構造と環境変数が設定されます。

### ディレクトリ構造

```
C:\
└── xdg
    ├── cache
    ├── config
    ├── data
    └── state
```

### 環境変数

| 環境変数名        | 設定される値      |
| ------------------ | ----------------- |
| `XDG_CONFIG_HOME` | `C:\xdg\config`   |
| `XDG_DATA_HOME`   | `C:\xdg\data`     |
| `XDG_CACHE_HOME`  | `C:\xdg\cache`    |
| `XDG_STATE_HOME`  | `C:\xdg\state`    |

**重要:** セットアップ後、環境変数を完全に有効にするには、開いているすべてのターミナルを再起動するか、PCを再起動してください。

## 6. アンインストール（元に戻す方法）

セットアップを元に戻したい場合は、以下の手順を手動で行ってください。

1.  **環境変数の削除**
    PowerShellで以下のコマンドを実行します。
    ```powershell
    [System.Environment]::SetEnvironmentVariable("XDG_CONFIG_HOME", $null, [System.EnvironmentVariableTarget]::User)
    [System.Environment]::SetEnvironmentVariable("XDG_DATA_HOME", $null, [System.EnvironmentVariableTarget]::User)
    [System.Environment]::SetEnvironmentVariable("XDG_CACHE_HOME", $null, [System.EnvironmentVariableTarget]::User)
    [System.Environment]::SetEnvironmentVariable("XDG_STATE_HOME", $null, [System.EnvironmentVariableTarget]::User)
    ```

2.  **ディレクトリの削除**
    PowerShellで以下のコマンドを実行します。
    ```powershell
    Remove-Item -Path "C:\xdg" -Recurse -Force
    ```

