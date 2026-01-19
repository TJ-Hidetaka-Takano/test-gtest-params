# GoogleTest の gtest params (TEST_P) テスト環境

GoogleTestのパラメータ化テスト "TEST_P" のテスト環境。  
GoogleTest の gtest params "TEST_P" は、パラメータ化テストを作成するためのマクロである。  
パラメータ化テストでは、同じテストケースに異なるパラメータを渡して複数のテストを実行できる。  
"TEST_P" は、テストケースを定義し、そのテストに対してパラメータを与えるために使用する。  
本リポジトリは、ビルド環境に Docker コンテナを利用し、コンテナの生成から、  
必要リソース群の取得、ビルドの実行まで行う環境となっている。  
コンテナはエフェメラルに動作(都度起動し終了時に破棄)する。  
また、コンテナ内のユーザー権限はホスト側のユーザーで動作する。である。

## ファイル構成

```text
test-gtest-params/
|-- docker/ ....................... x86-64 Ubuntu 開発環境他
|-- cmake/ ........................ CMakeモジュール
|-- src/
|   |-- main.cpp .................. サンプルアプリ
|   `-- myclass.hpp ............... MyClassクラスヘッダー(テスト対象)
|-- test/
|   `-- test_myclass.cpp .......... MyClassクラス単体検査プログラム
|-- CMakeLists.txt ................ CMakeファイル
|-- compose.yaml .................. Docker compose による開発環境設定
|-- GNUmakefile ................... Docker compose を使った開発/実行環境の操作用
|-- Makefile ...................... 開発環境上におけるビルド処理(cmake呼び出し)等
`-- README.md ..................... 本書
```

## 環境構成

Ubuntu 24.04コンテナ環境(Docker)に以下のパッケージが導入されている。

- CMake
- GoogleTest

## ビルド方法

以下を実行する。

```console
make
```

`targets/<platform>/install/` 配下にサンプルアプリ(sample-gtest-params)が  
インストールされる。

```text
targets/x86_64-linux-gnu/install/
`-- bin/
    `-- sample-gtest-parasm* .......... サンプルアプリ
```

## 実行方法

以下を実行する。

```console
make launch
```

## 単体検査について

以下のコマンドにて単体検査プログラムがビルドされ、  
ctest 経由で実行される。

```console
make test
```

詳細な実行結果を確認する場合は、コンテナ内にて直接実行する。

単体検査プログラム: `./targets/x86_64-linux-gnu/build/sample-gtest-params-test`

```console
docker compose run --rm sdk ./targets/x86_64-linux-gnu/build/sample-gtest-params-test
```

以上。
