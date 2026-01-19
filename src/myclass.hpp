// myclass.hpp
#ifndef MYCLASS_HPP
#define MYCLASS_HPP

class MyClass {
 public:
  MyClass(int value) : value_(value) {}

  // 値を取得
  int GetValue() const { return value_; }

  // 値が偶数かどうかを確認
  bool IsEven() const { return value_ % 2 == 0; }

 private:
  int value_;  // メンバー変数として値を持つ
};

#endif  // MYCLASS_HPP
