# MQL5 Unit Testing Framework 🧪

[English] | [日本語](#日本語)

A lightweight, macro-based unit testing framework for MQL5. It allows MetaTrader 5 Expert Advisor (EA) and Indicator developers to easily write unit tests for their trading logic, verify calculations, and print clear reports to the MT5 Terminal Journal.

*   **Zero Dependencies**: Written purely in MQL5, runs instantly inside MetaTrader 5.
*   **Auto-Cleanup**: The test runner automatically detaches itself from the chart after execution.
*   **Simple Assertions**: Fluent macros like `ASSERT_TRUE`, `ASSERT_EQUAL_INT`, and `ASSERT_EQUAL_DBL`.

---

## Test Assertion Macros

| Macro / Function | Description |
| :--- | :--- |
| `ASSERT_TRUE(condition, test_name)` | Asserts that `condition` evaluates to `true`. |
| `ASSERT_EQUAL_INT(expected, actual, test_name)` | Asserts that two `int` values are equal. |
| `ASSERT_EQUAL_DBL(expected, actual, tolerance, test_name)` | Asserts that two `double` values are equal within `tolerance` range. |

---

## Quick Start

### 1. File Placement
Copy the following files into your MT5 directory:
* `MQL5UnitTest.mqh` ＞ Copy to `MQL5/Experts` (or `MQL5/Include`)
* `TestMyEA.mq5` ＞ Copy to `MQL5/Experts`

### 2. Run Tests
1. In MT5, refresh your Navigator window.
2. Drag and drop `TestMyEA` onto any chart.
3. Open the **Journal** (Experts tab) in the Terminal toolbox window.
4. You will see the structured test report. The EA will immediately detach itself to keep your chart clean.

---

## 日本語

MQL5用の軽量かつマクロベースのユニットテスト（単体テスト）フレームワークです。MT5の自動売買プログラム（EA）やインジケーターの開発者が、取引ロジックや計算式を簡単にテストし、MT5の「操作履歴（ジャーナル）」へ綺麗な結果レポートを出力できます。

*   **外部依存なし**: MQL5だけで記述されており、MT5内で即座に動作します。
*   **自動クリーンアップ**: テスト実行後、EAは自動的にチャートから削除されるため、チャートを汚しません。
*   **シンプルなアサート機能**: `ASSERT_TRUE`, `ASSERT_EQUAL_INT`, `ASSERT_EQUAL_DBL` などの直感的なマクロを提供します。

---

## 提供する判定マクロ

| マクロ / 関数 | 説明 |
| :--- | :--- |
| `ASSERT_TRUE(condition, test_name)` | `condition` が `true` であることを検証します。 |
| `ASSERT_EQUAL_INT(expected, actual, test_name)` | 2つの整数値（`int`）が等しいことを検証します。 |
| `ASSERT_EQUAL_DBL(expected, actual, tolerance, test_name)` | 2つの小数値（`double`）が、許容誤差（`tolerance`）の範囲内で等しいことを検証します。 |

---

## 使い方

### 1. ファイルの配置
作成したファイルをMT5のデータフォルダ内にコピーします：
* `MQL5UnitTest.mqh` ＞ `MQL5/Experts` (または `MQL5/Include`) にコピー
* `TestMyEA.mq5` ＞ `MQL5/Experts` にコピー

### 2. テストの実行
1. MT5のナビゲーターウィンドウを更新します。
2. チャートに `TestMyEA` をドラッグ＆ドロップして適用します。
3. 画面下部のツールボックスにある **「操作履歴」**（または「エキスパート」）タブを開きます。
4. テスト結果レポートが表示されます。テスト実行後、EAはチャートから自動的に削除されます。

## License
MIT License
