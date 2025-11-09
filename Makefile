CXX = g++
CXXFLAGS = -std=c++17 -I./include
SRC = src/main.cpp src/FileExplorer.cpp
OBJ = $(SRC:.cpp=.o)
TARGET = fileexplorer

all: $(TARGET)

$(TARGET): $(OBJ)
	$(CXX) $(CXXFLAGS) -o $@ $^

%.o: %.cpp
	$(CXX) $(CXXFLAGS) -c $< -o $@

clean:
	rm -f $(OBJ) $(TARGET)
