//+------------------------------------------------------------------+
//|                                                     TestMyEA.mq5 |
//|                                  Copyright 2026, easaikyo-netizen |
//|                                             https://github.com/   |
//+------------------------------------------------------------------+
#property copyright "Copyright 2026, easaikyo-netizen"
#property link      "https://github.com/"
#property version   "1.00"

// テストフレームワークを読み込みます
#include "MQL5UnitTest.mqh"

//+------------------------------------------------------------------+
//| テスト対象の関数（例：ロット数の安全な計算ロジック）
//+------------------------------------------------------------------+
double CalculateSafeLotSize(double balance, double risk_percent, double stop_loss_points)
{
   if(stop_loss_points <= 0) return 0.0;
   
   // 許容損失額
   double risk_amount = balance * (risk_percent / 100.0);
   // 1ピップ/ポイントあたりの価値（EURUSD等の単純計算例）
   double lot_step = 0.01;
   double raw_lots = risk_amount / (stop_loss_points * 10.0); // 1ロット10万通貨の簡易計算
   
   // ロットの丸め処理 (小数点第2位に丸める)
   double lots = MathRound(raw_lots / lot_step) * lot_step;
   
   // 最小/最大ロット制限の適用
   if(lots < 0.01) lots = 0.01;
   if(lots > 10.0) lots = 10.0;
   
   return lots;
}

//+------------------------------------------------------------------+
//| テスト対象の関数（例：取引時間かどうかの判定ロジック）
//+------------------------------------------------------------------+
bool IsTradingAllowed(int hour)
{
   // 通常取引時間：9:00 〜 17:00 (17時は含まない) のみ取引可能とする
   if(hour >= 9 && hour < 17)
   {
      return true;
   }
   return false;
}

//+------------------------------------------------------------------+
//| 実際のテストコードを実行する関数
//+------------------------------------------------------------------+
void RunAllTests()
{
   TestStart("EA Logic Verification");
   
   // --- テスト1: 取引許可時間のテスト ---
   ASSERT_TRUE(IsTradingAllowed(10), "IsTradingAllowed(10) -> Should be true (10:00 is business hour)");
   ASSERT_TRUE(!IsTradingAllowed(8), "IsTradingAllowed(8) -> Should be false (8:00 is too early)");
   ASSERT_TRUE(!IsTradingAllowed(17), "IsTradingAllowed(17) -> Should be false (17:00 is closed)");
   
   // --- テスト2: ロット計算のテスト (整数値比較) ---
   // 資金 $10,000, リスク 1%, ストップロス 100ポイント -> 期待ロット = 0.10
   double lots1 = CalculateSafeLotSize(10000.0, 1.0, 100.0);
   ASSERT_EQUAL_DBL(0.10, lots1, 0.0001, "CalculateSafeLotSize(10000, 1%, 100SL) -> Should be 0.10");
   
   // 資金 $1,000, リスク 2%, ストップロス 50ポイント -> 期待ロット = 0.04
   double lots2 = CalculateSafeLotSize(1000.0, 2.0, 50.0);
   ASSERT_EQUAL_DBL(0.04, lots2, 0.0001, "CalculateSafeLotSize(1000, 2%, 50SL) -> Should be 0.04");
   
   // 資金が極端に少ない場合でも最小ロット 0.01 が返るかテスト
   double lots_min = CalculateSafeLotSize(100.0, 1.0, 100.0);
   ASSERT_EQUAL_DBL(0.01, lots_min, 0.0001, "CalculateSafeLotSize(100, 1%, 100SL) -> Should enforce min lot 0.01");

   // --- テスト3: あえて失敗するテストのデモ（必要に応じてコメントアウトしてください）
   // ASSERT_TRUE(IsTradingAllowed(20), "DEMO FAIL: IsTradingAllowed(20) -> Testing fail output");

   // レポートの出力
   TestReport();
}

//+------------------------------------------------------------------+
//| Expert initialization function                                   |
//+------------------------------------------------------------------+
int OnInit()
{
   Print("Initializing Test EA...");
   
   // テストの実行
   RunAllTests();
   
   // テスト専用EAなので、チャートを汚さないよう、即座に終了させます
   // INIT_FAILEDを返すと、チャートから自動でEAが削除されます
   return(INIT_FAILED);
}

//+------------------------------------------------------------------+
//| Expert deinitialization function                                 |
//+------------------------------------------------------------------+
void OnDeinit(const int reason)
{
   Print("Test EA Deinitialized.");
}

//+------------------------------------------------------------------+
//| Expert tick function                                             |
//+------------------------------------------------------------------+
void OnTick()
{
   // 使用しません
}
