#include "ApiController.hpp"
#include "Database.hpp"
#include "HeritageService.hpp"
#include "Logger.hpp"
#include "Routes.hpp"
#include "crow_all.h"

#include <cstdlib>
#include <filesystem>
#include <string>

namespace fs = std::filesystem;

static std::string findAssetPath(const std::string& relative) {
    if (fs::exists(relative)) return relative;
    std::string up1 = "../" + relative;
    if (fs::exists(up1)) return up1;
    std::string up2 = "../../" + relative;
    if (fs::exists(up2)) return up2;
    return relative;
}

int main(int argc, char* argv[]) {
    int port = 8080;
    if (const char* envPort = std::getenv("MUSEORA_PORT")) {
        port = std::atoi(envPort);
    } else if (argc > 1) {
        port = std::atoi(argv[1]);
    }

    std::string dbPath = findAssetPath("database/museora.db");
    if (const char* envDb = std::getenv("MUSEORA_DB_PATH")) {
        dbPath = envDb;
    }

    std::string schemaPath = findAssetPath("database/schema.sql");
    std::string seedPath = findAssetPath("database/seed.sql");

    museora::Logger::info("Main", "Starting Museora C++ REST API Server on port " + std::to_string(port));

    museora::Database db(dbPath);
    if (!db.open()) {
        museora::Logger::error("Main", "Cannot open SQLite database at " + dbPath);
        return 1;
    }

    if (!db.initializeFromFiles(schemaPath, seedPath)) {
        museora::Logger::error("Main", "Failed to initialize database schema/seed.");
        return 1;
    }

    museora::HeritageService service(db);
    museora::ApiController controller(service);

    crow::SimpleApp app;
    app.loglevel(crow::LogLevel::Warning);
    museora::registerRoutes(app, controller);

    app.port(static_cast<uint16_t>(port)).multithreaded().run();
    return 0;
}
