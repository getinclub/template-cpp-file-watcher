#include <iostream>
#include <fstream>
#include <string>
#include <filesystem>
#include <thread>
#include <chrono>

namespace fs = std::filesystem;

void watch_directory(const std::string& directory_path) {
    std::ofstream log_file("changes.txt", std::ios_base::app);
    // TODO: Implement directory watching logic here
    // You can use a polling loop or platform-specific APIs like inotify (Linux)
    
    // Example of logging:
    // log_file << "Added: " << filename << "\n";
    // log_file.flush();
    
    // Simple polling loop skeleton:
    while (true) {
        std::this_thread::sleep_for(std::chrono::milliseconds(500));
        // Check for changes...
    }
}

int main(int argc, char* argv[]) {
    if (argc < 2) {
        std::cerr << "Usage: " << argv[0] << " <directory_to_watch>\n";
        return 1;
    }
    
    std::string dir_to_watch = argv[1];
    std::cout << "Watching directory: " << dir_to_watch << "\n";
    
    watch_directory(dir_to_watch);
    
    return 0;
}
