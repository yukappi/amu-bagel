# あむべ〜ぐる（AMU BAGEL）予約サイト

福岡県中間市のベーグル専門店「あむべ〜ぐる」の予約サイトです。
Webprogramming I の課題として、PHP + MySQL、HTML5 + vanilla CSS（フレームワークなし）で作ります。

## フォルダ構成

```text
amu-bagel/
├─ public/                 ← ブラウザから開くのはここだけ
│  ├─ admin/               管理画面のページ（ログイン必須）
│  ├─ assets/
│  │  ├─ css/              スタイルシート（vanilla CSS）
│  │  ├─ js/               補助的なJavaScript（テーマ切替など）
│  │  └─ img/              ロゴ・イラスト（プロトタイプから書き出したもの）
│  └─ uploads/products/    管理画面からアップロードした商品画像（Gitには入れない）
├─ includes/               全ページで使う共通のPHP（DB接続・ヘルパー・CSRF・認証など）
│  ├─ repositories/        SQLをテーブルごとにまとめた関数
│  └─ templates/           ヘッダー・フッターなどの部品
├─ lang/                   画面の文言（ja.php / en.php）
├─ config/                 DB接続などの設定（config.php はGitに入れない）
├─ database/               schema.sql（テーブル定義）、seed.sql（サンプルデータ）、amu_bagel.sql（今のデータを書き出したもの）
│  └─ product-images/      サンプルの商品写真（seed.sql で使う）
└─ docs/                   提出用ドキュメントとスクリーンショット
```

お客さん向けページ（index.php, menu.php, cart.php など）は `public/` の直下に置きます。

## ローカル環境（XAMPP / MAMP）

1. XAMPP または MAMP（PHP 8.2 以上）で Apache と MySQL を起動
2. このリポジトリを `htdocs/amu-bagel` に clone
   - XAMPP: `/Applications/XAMPP/htdocs/`
   - MAMP: `/Applications/MAMP/htdocs/`
3. phpMyAdmin で `amu_bagel` データベース（utf8mb4_unicode_ci）を作り、`database/schema.sql` → `seed.sql` の順にインポート
   - かわりに `database/amu_bagel.sql` を1つだけインポートしてもOK（今の注文や設定もそのまま入ります。この場合、写真は提出用ZIPの `public/uploads/products/` に入っているものを使います）
4. 商品の写真をコピーする

   `database/product-images/` の中の .png を全部、`public/uploads/products/` にコピーします。
   （`public/uploads/products/` はGitに入れない設定なので、写真は `database/product-images/` に置いてあります）

   ```bash
   cp database/product-images/*.png public/uploads/products/
   ```

   Windows ならエクスプローラーでコピー＆貼り付けでもOKです。

5. 設定ファイルをコピーする

   ```bash
   cp config/config.sample.php config/config.php
   ```

   `config.php` の `DB_PASS` を自分の環境に合わせて変更：

   | 環境 | DB_USER | DB_PASS |
   |---|---|---|
   | XAMPP | `root` | `''`（空） |
   | MAMP | `root` | `root` |

   ※ MySQL のパスワードを自分で変更した場合は、その値を書いてください。

6. ブラウザで開く
   - XAMPP: `http://localhost/amu-bagel/public/`
   - MAMP: `http://localhost:8888/amu-bagel/public/`
     （MAMP の Preferences → Ports で 80 に変更した場合は XAMPP と同じURL）

## イラスト

イラストはイラストレーターの @riin_and さんの作品です。

## 管理画面

- URL: `http://localhost/amu-bagel/public/admin/`
- ユーザー名: `admin` / パスワード: `amubagel2026`（seed.sql の初期値）
