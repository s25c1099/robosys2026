# robosys2026
このリポジトリはロボットシステム学の授業で利用するリポジトリです。授業で作成したプログラムを公開しています。  

## searchコマンド
![test](https://github.com/s25c1099/robosys2026/actions/workflows/test_search.yml/badge.svg)

指定したキーワードを含む文章を検索して表示するコマンドです。  

標準入力またはファイルから文章を読み込み、通常検索、AND検索、OR検索、あいまい検索などを行うことができます。

## インストール方法
下記のコマンドを実行してください。
```bash
$ git clone https://github.com/s25c1099/robosys2026.git
$ cd robosys2026
```

## 使用方法
基本的な実行方法は以下の通りです。  
`$ ./search 検索ワード`
  
標準入力から文章を与える場合は、パイプを使用します。   
```
$ echo -e "I like Python.\nI like Java.\nPython is fun.\nI study C." | ./search Python
```
実行結果:
```
I like Python.  
Python is fun.
```
検索ワードを複数指定することもできます。

## オプション
| オプション            | 説明                                                 |
| -------------------- | ---------------------------------------------------- |
| -i, --ignore-case    | 大文字と小文字を区別せずに検索する                      |
| -m AND               | 指定したすべてのキーワードを含む文章を検索する           |
| -m OR                | 指定したキーワードのいずれかを含む文章を検索する         |
| -f FILE, --file FILE | 指定したファイルから文章を読み込む                      |
| --fuzzy              | あいまい検索を有効にする                               |
| --threshold VALUE    | あいまい検索の類似度のしきい値を指定する(デフォルト：0.7) | 
| --color              | 検索結果のキーワードを色分けする                        |

## 実行例
### 1.AND検索
「Java」と「Python」の両方を含む文章を検索します。
```
$ echo "I like Python and Java." | ./search -m AND Python Java
```

### 2.大文字・小文字を区別しない検索
```
$ echo "I LIKE PYTHON." | ./search -i python
```

### 3.ファイルからの検索
sample.txtというファイルから「Python」を検索します。
```
$ ./search -f sample.txt Python
```

### 4.あいまい検索
入力したキーワードと文字列の単語の類似度を比較し、指定したしきい値以上の単語を含む文章を表示します。
```
$ echo "I like Pyhton." | ./search --fuzzy Python
```

### 5.類似度の閾値を指定
あいまい検索の類似度のしきい値を0.8に指定します。
```
$ echo "I like Pyhton." | ./search --fuzzy --threshold 0.8 Python
```

### 6.検索結果の色分け
```
$ echo "I like Python." | ./search --color Python
```
通常検索では一致したキーワードを赤色で表示します。あいまい検索の場合、完全一致を赤色、類似した単語を黄色で表示します。  

## 終了コード
* 0：検索結果あり
* 1：検索結果なし
* 2：引数や入力ファイルなどにエラーがある場合

## 必要なソフトウェア
- Python 3
  - テスト済みバージョン: 3.10〜3.14

## テスト環境
- Ubuntu 24.04 LTS
  
## LICENSE
* このソフトウェアパッケージは、3条項BSDライセンスの下、再頒布および使用が許可されます。  
* © 2026 Madoka Hori
  
## 謝辞・参照
本プログラムの作成にあたり、Python Software Foundationが提供するPython標準ライブラリのドキュメントを参考にしました。  
* Python標準ライブラリ  
https://docs.python.org/ja/3/library/index.html
（参照日：2026年12月04日）
