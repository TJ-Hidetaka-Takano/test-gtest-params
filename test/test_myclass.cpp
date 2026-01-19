// test_myclass.cpp
#include <gtest/gtest.h>

#include "myclass.hpp"

// MyClass をテストするためのパラメータ化テストクラス
class MyClassTest : public ::testing::TestWithParam<int> {};

// パラメータ化テスト本体
TEST_P(MyClassTest, IsEvenTest) {
  int value = GetParam();
  MyClass myObj(value);

  // 偶数ならtrue、奇数ならfalseになることを確認
  if (value % 2 == 0) {
    EXPECT_TRUE(myObj.IsEven());
  } else {
    EXPECT_FALSE(myObj.IsEven());
  }
}

// テストケースに渡すパラメータを定義
INSTANTIATE_TEST_SUITE_P(MyClassTests, MyClassTest,
                         ::testing::Values(1, 2, 3, 4, 5, 10, 15,
                                           20)  // ここにテストしたい値を列挙
);
