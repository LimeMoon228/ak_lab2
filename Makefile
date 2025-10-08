CXX := g++
CXXFLAGS := -std=c++20 -Iinclude -Wall -Wextra

SRC := src/calculator.cpp
MAIN := src/main.cpp


LIB := lib/libcalculator.a
TARGET := compile/calculator_app

.PHONY: all clean

all: $(LIB) $(TARGET)

$(LIB): $(SRC)
	$(CXX) $(CXXFLAGS) -c $(SRC) -o calculator.o
	ar rcs $(LIB) calculator.o
	rm calculator.o

$(TARGET): $(MAIN) $(LIB)
	$(CXX) $(CXXFLAGS) $(MAIN) -Llib -lcalculator -o $(TARGET)

clean:
	rm -f $(LIB) $(TARGET)
