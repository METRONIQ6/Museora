#pragma once

#include <chrono>
#include <ctime>
#include <iomanip>
#include <iostream>
#include <mutex>
#include <sstream>
#include <string>

namespace museora {

enum class LogLevel { Info, Warn, Error };

class Logger {
public:
    static void log(LogLevel level, const std::string& component, const std::string& message) {
        std::lock_guard<std::mutex> lock(mutex_);
        auto now = std::chrono::system_clock::now();
        auto time = std::chrono::system_clock::to_time_t(now);
        std::tm tm_buf{};
#ifdef _WIN32
        localtime_s(&tm_buf, &time);
#else
        localtime_r(&time, &tm_buf);
#endif
        std::ostringstream oss;
        oss << "[" << std::put_time(&tm_buf, "%Y-%m-%d %H:%M:%S") << "] "
            << "[" << levelToString(level) << "] "
            << "[" << component << "] "
            << message;
        if (level == LogLevel::Error) {
            std::cerr << oss.str() << std::endl;
        } else {
            std::cout << oss.str() << std::endl;
        }
    }

    static void info(const std::string& component, const std::string& message) {
        log(LogLevel::Info, component, message);
    }

    static void warn(const std::string& component, const std::string& message) {
        log(LogLevel::Warn, component, message);
    }

    static void error(const std::string& component, const std::string& message) {
        log(LogLevel::Error, component, message);
    }

private:
    static const char* levelToString(LogLevel level) {
        switch (level) {
            case LogLevel::Info: return "INFO";
            case LogLevel::Warn: return "WARN";
            case LogLevel::Error: return "ERROR";
        }
        return "INFO";
    }

    static inline std::mutex mutex_;
};

} // namespace museora
