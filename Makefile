CXX = g++
CXXFLAGS = -std=c++17 -O2 -Wall

all: watcher

watcher: main.cpp
	$(CXX) $(CXXFLAGS) -o watcher main.cpp

clean:
	rm -f watcher changes.txt
