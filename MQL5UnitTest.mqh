//+------------------------------------------------------------------+
//|                                                 MQL5UnitTest.mqh |
//|                                  Copyright 2026, easaikyo-netizen |
//|                                             https://github.com/   |
//+------------------------------------------------------------------+
#property copyright "Copyright 2026, easaikyo-netizen"
#property link      "https://github.com/"
#property version   "1.00"
#property strict

// グローバルカウンタ
static int total_tests_count = 0;
static int passed_tests_count = 0;
static int failed_tests_count = 0;

//+------------------------------------------------------------------+
//| テストスイートの開始を宣言する関数
//+------------------------------------------------------------------+
void TestStart(const string suite_name)
{
   total_tests_count = 0;
   passed_tests_count = 0;
   failed_tests_count = 0;
   Print("==================================================");
   Print("  RUNNING TEST SUITE: ", suite_name);
   Print("==================================================");
}

//+------------------------------------------------------------------+
//| 真偽値の検証 (Trueであるべき)
//+------------------------------------------------------------------+
bool AssertTrue(const bool condition, const string test_name)
{
   total_tests_count++;
   if(condition)
   {
      passed_tests_count++;
      Print(" [PASS] ", test_name);
      return true;
   }
   else
   {
      failed_tests_count++;
      Print(" [FAIL] ", test_name, " -> Expected: true, Actual: false");
      return false;
   }
}

//+------------------------------------------------------------------+
//| 整数値の検証 (Equalであるべき)
//+------------------------------------------------------------------+
bool AssertEqualInt(const int expected, const int actual, const string test_name)
{
   total_tests_count++;
   if(expected == actual)
   {
      passed_tests_count++;
      Print(" [PASS] ", test_name);
      return true;
   }
   else
   {
      failed_tests_count++;
      Print(" [FAIL] ", test_name, " -> Expected: ", expected, ", Actual: ", actual);
      return false;
   }
}

//+------------------------------------------------------------------+
//| 小数値の検証 (Equalであるべき、許容誤差を考慮)
//+------------------------------------------------------------------+
bool AssertEqualDouble(const double expected, const double actual, const double tolerance, const string test_name)
{
   total_tests_count++;
   double diff = MathAbs(expected - actual);
   if(diff <= tolerance)
   {
      passed_tests_count++;
      Print(" [PASS] ", test_name);
      return true;
   }
   else
   {
      failed_tests_count++;
      Print(" [FAIL] ", test_name, " -> Expected: ", expected, ", Actual: ", actual, " (diff: ", diff, ", tolerance: ", tolerance, ")");
      return false;
   }
}

//+------------------------------------------------------------------+
//| テスト結果の集計レポートを出力する関数
//+------------------------------------------------------------------+
void TestReport()
{
   Print("--------------------------------------------------");
   Print("  TEST REPORT SUMMARY");
   Print("  Total Tests  : ", total_tests_count);
   Print("  Passed Tests : ", passed_tests_count);
   Print("  Failed Tests : ", failed_tests_count);
   Print("--------------------------------------------------");
   if(failed_tests_count == 0)
   {
      Print("  RESULT: SUCCESS (All tests passed!)");
   }
   else
   {
      Print("  RESULT: FAILED (", failed_tests_count, " test(s) failed)");
   }
   Print("==================================================");
}

// マクロ定義で記述をスッキリさせる
#define ASSERT_TRUE(cond, name) AssertTrue(cond, name)
#define ASSERT_EQUAL_INT(exp, act, name) AssertEqualInt(exp, act, name)
#define ASSERT_EQUAL_DBL(exp, act, tol, name) AssertEqualDouble(exp, act, tol, name)
