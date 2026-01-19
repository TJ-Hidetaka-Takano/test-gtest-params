// main.cpp
#include <iostream>

#include "myclass.hpp"

int main() {
  MyClass myObj(10);

  std::cout << "Value: " << myObj.GetValue() << std::endl;
  if (myObj.IsEven()) {
    std::cout << "The value is even." << std::endl;
  } else {
    std::cout << "The value is odd." << std::endl;
  }

  return 0;
}
