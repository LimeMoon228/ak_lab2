#include <iostream>
#include "calculator.h"

using namespace std;

int main(){
    Calculator calc;
    double a = 10.0, b = 3.0;

    cout << calc.add(a, b) << endl;
    cout << calc.sub(a, b) << endl;
    cout << calc.mul(a, b) << endl;
    
    try
    {
        cout << calc.div(a, b) << std::endl;
    }
    catch (const std::invalid_argument& ex)
    {
        cout << ex.what() << endl;
    }

    return 0;
}