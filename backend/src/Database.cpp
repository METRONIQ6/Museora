#include "Database.hpp"
#include "Logger.hpp"

#include <fstream>
#include <sstream>

namespace museora {

Database::Database(const std::string& dbPath) : dbPath_(dbPath) {}

Database::~Database() {
    close();
}

bool Database::open() {
    std::lock_guard<std::mutex> lock(mutex_);
    if (db_ != nullptr) return true;

    int rc = sqlite3_open_v2(
        dbPath_.c_str(),
        &db_,
        SQLITE_OPEN_READWRITE | SQLITE_OPEN_CREATE | SQLITE_OPEN_FULLMUTEX,
        nullptr
    );
    if (rc != SQLITE_OK) {
        Logger::error("Database", "Failed to open SQLite DB: " + std::string(sqlite3_errmsg(db_)));
        if (db_) {
            sqlite3_close(db_);
            db_ = nullptr;
        }
        return false;
    }

    char* errMsg = nullptr;
    sqlite3_exec(db_, "PRAGMA foreign_keys = ON;", nullptr, nullptr, &errMsg);
    if (errMsg) {
        sqlite3_free(errMsg);
    }
    sqlite3_exec(db_, "PRAGMA journal_mode = WAL;", nullptr, nullptr, &errMsg);
    if (errMsg) {
        sqlite3_free(errMsg);
    }

    Logger::info("Database", "Opened SQLite database at " + dbPath_);
    return true;
}

void Database::close() {
    std::lock_guard<std::mutex> lock(mutex_);
    if (db_ != nullptr) {
        sqlite3_close(db_);
        db_ = nullptr;
    }
}

bool Database::executeSqlScript(const std::string& sql) {
    std::lock_guard<std::mutex> lock(mutex_);
    if (!db_) return false;
    char* errMsg = nullptr;
    int rc = sqlite3_exec(db_, sql.c_str(), nullptr, nullptr, &errMsg);
    if (rc != SQLITE_OK) {
        std::string err = errMsg ? errMsg : "Unknown SQL error";
        if (errMsg) sqlite3_free(errMsg);
        Logger::error("Database", "Script execution failed: " + err);
        return false;
    }
    return true;
}

static std::string readFileText(const std::string& path) {
    std::ifstream ifs(path);
    if (!ifs.is_open()) return "";
    std::ostringstream oss;
    oss << ifs.rdbuf();
    return oss.str();
}

bool Database::initializeFromFiles(const std::string& schemaPath, const std::string& seedPath) {
    std::string schemaSql = readFileText(schemaPath);
    if (schemaSql.empty()) {
        Logger::error("Database", "Schema file not found or empty: " + schemaPath);
        return false;
    }
    if (!executeSqlScript(schemaSql)) {
        return false;
    }

    auto existing = queryRows("SELECT count(*) AS cnt FROM museums;");
    if (!existing.empty() && existing[0].contains("cnt") && existing[0]["cnt"].get<int>() == 0) {
        std::string seedSql = readFileText(seedPath);
        if (seedSql.empty()) {
            Logger::warn("Database", "Seed file not found or empty: " + seedPath);
            return true;
        }
        if (!executeSqlScript(seedSql)) {
            return false;
        }
        Logger::info("Database", "Seeded database from " + seedPath);
    } else {
        Logger::info("Database", "Database already populated, skipping seed.");
    }
    return true;
}

nlohmann::json Database::queryRows(const std::string& sql, const std::vector<std::string>& params) {
    std::lock_guard<std::mutex> lock(mutex_);
    nlohmann::json result = nlohmann::json::array();
    if (!db_) return result;

    sqlite3_stmt* stmt = nullptr;
    int rc = sqlite3_prepare_v2(db_, sql.c_str(), -1, &stmt, nullptr);
    if (rc != SQLITE_OK) {
        Logger::error("Database", "Prepare failed: " + std::string(sqlite3_errmsg(db_)) + " | SQL: " + sql);
        return result;
    }

    for (size_t i = 0; i < params.size(); ++i) {
        sqlite3_bind_text(stmt, static_cast<int>(i + 1), params[i].c_str(), -1, SQLITE_TRANSIENT);
    }

    int colCount = sqlite3_column_count(stmt);
    while ((rc = sqlite3_step(stmt)) == SQLITE_ROW) {
        nlohmann::json row = nlohmann::json::object();
        for (int c = 0; c < colCount; ++c) {
            const char* colName = sqlite3_column_name(stmt, c);
            int colType = sqlite3_column_type(stmt, c);
            switch (colType) {
                case SQLITE_INTEGER:
                    row[colName] = sqlite3_column_int64(stmt, c);
                    break;
                case SQLITE_FLOAT:
                    row[colName] = sqlite3_column_double(stmt, c);
                    break;
                case SQLITE_NULL:
                    row[colName] = nullptr;
                    break;
                default: {
                    const unsigned char* text = sqlite3_column_text(stmt, c);
                    row[colName] = text ? reinterpret_cast<const char*>(text) : "";
                    break;
                }
            }
        }
        result.push_back(std::move(row));
    }

    if (rc != SQLITE_DONE) {
        Logger::error("Database", "Step failed: " + std::string(sqlite3_errmsg(db_)));
    }

    sqlite3_finalize(stmt);
    return result;
}

bool Database::executePrepared(const std::string& sql, const std::vector<std::string>& params) {
    std::lock_guard<std::mutex> lock(mutex_);
    if (!db_) return false;

    sqlite3_stmt* stmt = nullptr;
    int rc = sqlite3_prepare_v2(db_, sql.c_str(), -1, &stmt, nullptr);
    if (rc != SQLITE_OK) {
        Logger::error("Database", "Prepare failed: " + std::string(sqlite3_errmsg(db_)) + " | SQL: " + sql);
        return false;
    }

    for (size_t i = 0; i < params.size(); ++i) {
        sqlite3_bind_text(stmt, static_cast<int>(i + 1), params[i].c_str(), -1, SQLITE_TRANSIENT);
    }

    rc = sqlite3_step(stmt);
    if (rc != SQLITE_DONE) {
        Logger::error("Database", "Execute failed: " + std::string(sqlite3_errmsg(db_)));
        sqlite3_finalize(stmt);
        return false;
    }

    sqlite3_finalize(stmt);
    return true;
}

long long Database::lastInsertRowId() {
    std::lock_guard<std::mutex> lock(mutex_);
    if (!db_) return -1;
    return sqlite3_last_insert_rowid(db_);
}

} // namespace museora
