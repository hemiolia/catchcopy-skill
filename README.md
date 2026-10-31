# catchcopy スキル

キャッチコピー・スローガン・タグライン・ポスターや SNS 広告の見出しの一文を考えるときに、Claude Code が使うスキルです。

- 版：1.2.0（2026-10-31）。1.1.0 から、12 節の手本を講評者の添削（原文 14）のとおりに直し、惹句の転回を本文に持ち込まないこと（12 節）と、依頼者がファイルを直接直したときの扱い（10 節）を加えた。
- 1.1.0（2026-10-31）：1.0.1 から、SNS 投稿の本文に惹句を入れるときの作法（SKILL.md の 12 節）と、改稿のたびに新しいファイルを作ること（9 節）を加えた。講評の原文に原文 10〜13 を足した。
- 1.0.1（2026-10-31）：1.0.0 から、二案の評価の語（ギリ及第点・ぎり及第点）を講評者の確認どおりに直した。
- 元になったもの：あーとびデザインスクールの SNS 宣伝ポスター用のコピーを、v1 から v5 まで考案して講評を受けたラリー（2026年10月31日）。

## 中身

```
catchcopy-skill/
├── README.md        このファイル
├── install.sh       入れる
├── uninstall.sh     外す
└── catchcopy/       スキルの本体（このフォルダを Claude Code の skills に置く）
    ├── SKILL.md
    └── references/
        ├── original-critiques.md   講評者の原文（正典）
        ├── canon.md                講評者が挙げた名作と、その分類
        ├── graded-corpus.md        111 案すべての評価と、形の特徴の集計
        └── collision-check.md      既存作品との衝突の確かめ方
```

## 入れ方

### Mac・Linux（install.sh を使う）

1. zip で受け取ったら、ダブルクリックなどで展開します。フォルダのまま送り合うと中身が欠けることがあるので、受け渡しは zip で行います。
2. ターミナルで、展開したフォルダに移って実行します。

   ```bash
   cd ~/Downloads/catchcopy-skill    # 展開した場所に合わせる
   bash install.sh
   ```

3. Claude Code を起動し直します。

`~/.claude/skills/catchcopy/` に入ります。すでに入っていれば、前の版を `~/.claude/backups/catchcopy-install-<日時>/` に退避してから入れ替えます。

### 手で入れる（Windows を含む）

`catchcopy` フォルダを、そのまま次の場所に置きます。

- Mac・Linux：`~/.claude/skills/catchcopy/`
- Windows：`%USERPROFILE%\.claude\skills\catchcopy\`

### 一つのプロジェクトだけで使う

プロジェクトの `.claude/skills/` に置きます。install.sh に置き場を渡すこともできます。

```bash
bash install.sh /path/to/project/.claude/skills
```

## 使い方

Claude Code に、キャッチコピーやスローガンを考えてほしいと頼みます。「キャッチコピー」という語を使わなくても、宣伝文句・見出し・ポスターに載せる一言などを頼むと、このスキルが使われます。

## 外し方

```bash
bash uninstall.sh
```

外したスキルは `~/.claude/backups/catchcopy-uninstall-<日時>/` に退避されます（消しません）。

## 注意

- `references/` には、あーとびデザインスクールの SNS 宣伝ポスター用に考えた、未発表のコピー案 111 案と、その講評の原文が入っています。外に配るときは、この扱いを確かめてください。
- スキルの中の権威の順は、`catchcopy/SKILL.md` の冒頭にあります。スキルを使うときは、今の依頼者の指示が、スキルのどの記述よりも優先します。
