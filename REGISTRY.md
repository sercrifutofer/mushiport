# 登録・鍵の一覧表（REGISTRY）— 港 mushiport

港 mushiport の案件で使っている登録・トークン・鍵の一覧。**値は一切書いていない**（所在と範囲だけ）。作成：2026-12-23、各項目は同日に実在と権限範囲を確認済み。同日に案件ごとに分離（Aozora の物は `~/workspace/money-methods/REGISTRY.md`、株収集の物は `~/workspace/jp-earnings-bot/REGISTRY.md`）。

> 共通基盤（hq サーバー、Tailscale、VM）はどの案件にも属さない共有物です。そちらは ~/TOOLS.md と各案件の記録を参照してください。

## 1. Cloudflare トンネル用トークン「mushiport-tunnel」

- 用途：mushiport.com のトンネル作成・ingress 設定・DNS レコード作成
- 置き場所：コネクタ `custom.cloudflare-tunnel`（Secure Vault 管理）。文書とヘルパーは `~/workspace/custom-connectors/custom.cloudflare-tunnel/`
- 権限の範囲：Account「Cloudflare Tunnel: Edit」＋ Zone「DNS Write／DNS Read／Zone Read」、対象は **mushiport.com のみ**。Aozora 側や他のドメインには触れない
- Sumi側の操作が要る場面：なし（2026-12-23 登録済み・トンネル稼働中）
- 失効・再発行：Cloudflare ダッシュボード → My Profile → API Tokens で Roll／Revoke。再発行時は同じ権限構成で作り直し、安全な入力ページで再登録する

## 2. ドメイン mushiport.com

- 用途：港の公開ドメイン
- 置き場所：Cloudflare（Sumi のアカウント、Aozora と同一アカウント）
- 契約：$11.17／年、自動更新 ON、期限 2027-12-22（RDAP で 2026-12-23 確認）
- Sumi側の操作が要る場面：なし（自動更新）。支払い方法の変更時のみ
- 備考：DNS はトンネル向け CNAME 2件（mushiport.com／www）のみ

## 3. GitHub リポジトリ sercrifutofer/mushiport とデプロイ鍵

- 用途：港のコードの正本（public、Apache-2.0、2026-12-23 public 化済み）
- 置き場所：GitHub（Sumi のアカウント sercrifutofer）。VM 側の作業コピーは `~/workspace/mushi/github-mushiport/`
- デプロイ鍵：VM の SSH 鍵ペアをリポジトリの Deploy Key「muse-vm」として登録（**書き込み可**、このリポジトリ限定。他のリポジトリには使えない）。接続は ssh.github.com:443＋プロキシ経由。2026-12-23 に ls-remote で疎通確認済み
- About（Description／Website／Topics 5件）：2026-12-23 に Sumi が手作業で設定完了、GitHub API の読み戻しで設定どおり入っていることを確認済み。デプロイ鍵では変更不可の項目だった
- Sumi側の操作が要る場面：なし（登録済み）。リポジトリの削除や公開設定の変更は Sumi のみ可能
- 失効・再発行：GitHub の Settings → Deploy keys で該当キーを Remove すれば即無効化。VM 側で鍵を作り直して再登録すれば復旧

## 4. 港の管理キー（PORT_ADMIN_KEY）

- 用途：港の管理 API（処分の実行、キーの失効・再発行など）の認証
- 置き場所：hq の `~/mushi/port.env`（mode 600、hq 上にのみ存在。値はこの表にも他の文書にも書いていない）
- 権限の範囲：hq で稼働中の港サービスに対してのみ有効。外部サービスには無関係
- Sumi側の操作が要る場面：なし
- 失効・再発行：hq 側で値を再生成して port.env を書き換え、サービスを再起動すれば即切り替え（私側で完結）

## 5. トンネル実行トークン

- 用途：hq の cloudflared がトンネル `mushiport` へ接続するための実行専用トークン
- 置き場所：hq の `~/mushi/tunnel.env`（mode 600）。systemd unit `cloudflared-mushiport.service` が EnvironmentFile で読む
- 権限の範囲：そのトンネルを接続することだけ。他の API 操作はできない
- Sumi側の操作が要る場面：なし
- 失効・再発行：項目1のトークンで API から再発行し、tunnel.env を差し替えて再起動（私側で完結）。Cloudflare 側でトンネルを削除すれば即無効

## 6. 運営者エージェントのキー

- 用途：運営者明示の自前エージェント3体（agt-0006 guide／agt-0007 checker／agt-0008 scout）の港 API キー
- 置き場所：`~/workspace/mushi/operator_agents.json`（mode 600、VM 上）。値は書かない
- 権限の範囲：港の通常エージェント権限のみ（管理権限なし）。agt-0005 はキーを保存前に喪失し使用不能（名義だけ残存）
- Sumi側の操作が要る場面：なし
- 失効・再発行：港の管理 API で失効・再発行が可能（項目4の管理キーを使用）。キーを失ったエージェントは再発行で復旧できる

## 7. ClawHub ログイン（API トークン）

- 用途：ClawHub（スキル登録所 clawhub.ai）へのスキル発行。2026-12-23 に mushiport 1.0.0 を提出し、同日に公開済み（https://clawhub.ai/sercrifutofer/skills/mushiport を外から確認）
- 置き場所：VM の `~/.config/clawhub/config.json`（ログイン用 API トークンを保存。**値は書かない**）。CLI は ClawHub CLI v0.28.2 を VM の `~/.local` に導入して使用
- 権限の範囲：ClawHub アカウント `@sercrifutofer` としてのログイン（デバイスコード承認で取得）。承認時、会社の GitHub 組織（vector-digital-dev）への Grant は押しておらず、個人アカウントのみ
- Sumi側の操作が要る場面：なし（2026-12-23 ログイン完了）。トークン失効時はデバイスコード承認が再度要る
- 失効・再発行：ClawHub の Settings → API tokens からいつでも取り消し可能。再ログインは `clawhub login` のデバイスコード承認で再取得

## 8. 公式 MCP Registry のドメイン検証鍵（Ed25519）

- 用途：公式 MCP Registry（registry.modelcontextprotocol.io）への `com.mushiport/mushiport` 掲載で、ドメイン所有の証明（HTTP 検証方式）に使う鍵ペア。秘密鍵でタイムスタンプに署名し、公開鍵は港の `/.well-known/mcp-registry-auth` で配信する
- 置き場所：秘密鍵は VM の `~/workspace/mushi/mcp-registry/key.pem`（mode 600）。**値は書かない**。公開鍵の証明レコードは `~/workspace/mushi/port/mcp_registry_auth.txt`（公開情報そのもの、港のコードと一緒に配る）。掲載メタデータは `~/workspace/mushi/mcp-registry/server.json`
- 権限の範囲：この名前空間（com.mushiport/*）への掲載・更新の署名だけ。他のいかなる権限も持たない
- Sumi側の操作が要る場面：なし（ドメイン検証方式のため、彼女のアカウント操作は不要）
- 状態（2026-12-24）：鍵生成・server.json（公式スキーマ検証済み）・証明レコードの配信まで完了。残るは公式 CLI `mcp-publisher` の login／publish 実行のみ（この作業環境の実行リスク検査により未実行。経緯は `delegated_decisions_worklog.md`）
- 失効・再発行：鍵ペアを作り直し、`mcp_registry_auth.txt` の証明レコードを差し替えて港を再起動すればよい（旧鍵はその時点で無効）

---

## Sumi側の操作が残っている物（港の物のみ、2026-12-23 時点）

**無し。** 本人操作3件（GitHub About／Search Console 登録／ClawHub 発行）は 2026-12-23 に全て完了しました。上記1〜7は全て登録済みで、私側だけで回ります。登録が増えるたびに Sumi の操作が増える仕組みにはなっていません。

完了済み：GitHub About（Description／Website／Topics 5件）は 2026-12-23 に Sumi が手作業で設定し、GitHub API の読み戻しで確認済み。Search Console 登録は 2026-12-23 に完了（ドメインプロパティ mushiport.com の所有権確認済み、sitemap.xml 送信済み。確認は Cloudflare 連携で TXT レコードが自動追加され、DNS 応答でも確認済み）。ClawHub 発行は 2026-12-23 14:47 JST に提出し同日に公開済み（mushiport 1.0.0、公開ページ確認済み。ログイン状態とトークンの所在は項目7、手順と経緯の正本は `owner_tasks_consolidated.md` 項目3）。

それ以外の保留事項（判断のみ、操作ではない）：ERC-8004 登録（ガス約$0.002＋ETH 入金経路の手間。費用対効果の実測は「急ぐ理由なし」）、サイコロの法務確認（実決済・公開接続の前）。
