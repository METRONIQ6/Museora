#pragma once

#include <sqlite3.h>
#include <functional>
#include <mutex>
#include <string>
#include <vector>
#include "json.hpp"

namespace museora {

class Database {
public:
    explicit Database(const std::string& dbPath);
    ~Database();

    Database(const Database&) = delete;
    Database& operator=(const Database&) = delete;

    bool open();
    void close();
    bool isOpen() const { return db_ != nullptr; }

    bool initializeFromFiles(const std::string& schemaPath, const std::string& seedPath);
    bool executeSqlScript(const std::string& sql);

    nlohmann::json queryRows(const std::string& sql, const std::vector<std::string>& params = {});
    bool executePrepared(const std::string& sql, const std::vector<std::string>& params = {});
    long long lastInsertRowId();

private:
    std::string dbPath_;
    sqlite3* db_ = nullptr;
    std::mutex mutex_;
};

} // namespace museora
