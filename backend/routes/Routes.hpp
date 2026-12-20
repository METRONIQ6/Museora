#pragma once

#include "ApiController.hpp"
#include "JsonHelper.hpp"
#include "crow_all.h"

#include <filesystem>
#include <fstream>
#include <sstream>
#include <string>

namespace museora {

namespace detail {
inline std::string getMimeType(const std::string& path) {
    auto pos = path.find_last_of('.');
    if (pos == std::string::npos) return "application/octet-stream";
    std::string ext = path.substr(pos);
    if (ext == ".html") return "text/html; charset=utf-8";
    if (ext == ".js" || ext == ".mjs") return "application/javascript; charset=utf-8";
    if (ext == ".css") return "text/css; charset=utf-8";
    if (ext == ".json") return "application/json; charset=utf-8";
    if (ext == ".png") return "image/png";
    if (ext == ".jpg" || ext == ".jpeg") return "image/jpeg";
    if (ext == ".svg") return "image/svg+xml";
    if (ext == ".wasm") return "application/wasm";
    if (ext == ".ttf") return "font/ttf";
    if (ext == ".otf") return "font/otf";
    if (ext == ".apk") return "application/vnd.android.package-archive";
    return "application/octet-stream";
}

inline crow::response serveStaticFile(const std::filesystem::path& filePath, const std::string& downloadName = "") {
    std::error_code ec;
    if (!std::filesystem::exists(filePath, ec) || !std::filesystem::is_regular_file(filePath, ec)) {
        return crow::response(404, "Not Found");
    }
    std::ifstream ifs(filePath, std::ios::binary);
    if (!ifs.is_open()) {
        return crow::response(500, "Failed to read file");
    }
    std::ostringstream oss;
    oss << ifs.rdbuf();
    crow::response res(200);
    res.set_header("Content-Type", getMimeType(filePath.string()));
    if (!downloadName.empty()) {
        res.set_header("Content-Disposition", "attachment; filename=\"" + downloadName + "\"");
    }
    res.body = oss.str();
    return res;
}
} // namespace detail

inline void registerRoutes(crow::SimpleApp& app, ApiController& ctrl) {
    // Mobile-frame localhost preview & APK download
    CROW_ROUTE(app, "/").methods(crow::HTTPMethod::Get)([]() {
        return detail::serveStaticFile("preview/index.html");
    });

    CROW_ROUTE(app, "/download/Museora-v1.0.0.apk").methods(crow::HTTPMethod::Get)([]() {
        return detail::serveStaticFile("releases/Museora-v1.0.0.apk", "Museora-v1.0.0.apk");
    });

    CROW_ROUTE(app, "/app").methods(crow::HTTPMethod::Get)([]() {
        return detail::serveStaticFile("frontend/build/web/index.html");
    });

    CROW_ROUTE(app, "/app/<path>").methods(crow::HTTPMethod::Get)([](const std::string& relPath) {
        if (relPath.find("..") != std::string::npos) {
            return crow::response(403, "Forbidden");
        }
        std::filesystem::path target = std::filesystem::path("frontend/build/web") / relPath;
        if (std::filesystem::exists(target) && std::filesystem::is_regular_file(target)) {
            return detail::serveStaticFile(target);
        }
        return detail::serveStaticFile("frontend/build/web/index.html");
    });

    // REST API Endpoints
    CROW_ROUTE(app, "/api/health").methods(crow::HTTPMethod::Get)([&ctrl](const crow::request& req) {
        return ctrl.health(req);
    });

    CROW_ROUTE(app, "/api/museums").methods(crow::HTTPMethod::Get)([&ctrl](const crow::request& req) {
        return ctrl.listMuseums(req);
    });

    CROW_ROUTE(app, "/api/museums/<string>").methods(crow::HTTPMethod::Get)([&ctrl](const std::string& id) {
        return ctrl.getMuseum(id);
    });

    CROW_ROUTE(app, "/api/artifacts").methods(crow::HTTPMethod::Get)([&ctrl](const crow::request& req) {
        return ctrl.listArtifacts(req);
    });

    CROW_ROUTE(app, "/api/artifacts/<string>").methods(crow::HTTPMethod::Get)([&ctrl](const std::string& id) {
        return ctrl.getArtifact(id);
    });

    CROW_ROUTE(app, "/api/categories").methods(crow::HTTPMethod::Get)([&ctrl]() {
        return ctrl.listCategories();
    });

    CROW_ROUTE(app, "/api/activity-books").methods(crow::HTTPMethod::Get)([&ctrl]() {
        return ctrl.listActivityBooks();
    });

    CROW_ROUTE(app, "/api/activities").methods(crow::HTTPMethod::Get)([&ctrl](const crow::request& req) {
        return ctrl.listActivities(req);
    });

    CROW_ROUTE(app, "/api/activities/<string>").methods(crow::HTTPMethod::Get)([&ctrl](const std::string& id) {
        return ctrl.getActivity(id);
    });

    CROW_ROUTE(app, "/api/timeline").methods(crow::HTTPMethod::Get)([&ctrl]() {
        return ctrl.listTimeline();
    });

    CROW_ROUTE(app, "/api/quizzes").methods(crow::HTTPMethod::Get)([&ctrl](const crow::request& req) {
        return ctrl.listQuizzes(req);
    });

    CROW_ROUTE(app, "/api/quiz/submit").methods(crow::HTTPMethod::Post)([&ctrl](const crow::request& req) {
        return ctrl.submitQuiz(req);
    });

    CROW_ROUTE(app, "/api/quiz/history").methods(crow::HTTPMethod::Get)([&ctrl](const crow::request& req) {
        return ctrl.quizHistory(req);
    });

    CROW_ROUTE(app, "/api/search").methods(crow::HTTPMethod::Get)([&ctrl](const crow::request& req) {
        return ctrl.search(req);
    });

    CROW_ROUTE(app, "/api/bookmarks").methods(crow::HTTPMethod::Get)([&ctrl](const crow::request& req) {
        return ctrl.listBookmarks(req);
    });

    CROW_ROUTE(app, "/api/bookmarks").methods(crow::HTTPMethod::Post)([&ctrl](const crow::request& req) {
        return ctrl.createBookmark(req);
    });

    CROW_ROUTE(app, "/api/bookmarks/<string>").methods(crow::HTTPMethod::Delete)([&ctrl](const crow::request& req, const std::string& id) {
        return ctrl.removeBookmark(req, id);
    });

    CROW_ROUTE(app, "/api/notes").methods(crow::HTTPMethod::Get)([&ctrl](const crow::request& req) {
        return ctrl.listNotes(req);
    });

    CROW_ROUTE(app, "/api/notes").methods(crow::HTTPMethod::Post)([&ctrl](const crow::request& req) {
        return ctrl.createNote(req);
    });

    CROW_ROUTE(app, "/api/notes/<string>").methods(crow::HTTPMethod::Put)([&ctrl](const crow::request& req, const std::string& id) {
        return ctrl.updateNote(req, id);
    });

    CROW_ROUTE(app, "/api/notes/<string>").methods(crow::HTTPMethod::Delete)([&ctrl](const crow::request& req, const std::string& id) {
        return ctrl.removeNote(req, id);
    });

    CROW_ROUTE(app, "/api/progress").methods(crow::HTTPMethod::Get)([&ctrl](const crow::request& req) {
        return ctrl.getProgress(req);
    });

    CROW_ROUTE(app, "/api/progress").methods(crow::HTTPMethod::Post)([&ctrl](const crow::request& req) {
        return ctrl.postProgress(req);
    });

    CROW_ROUTE(app, "/api/progress").methods(crow::HTTPMethod::Delete)([&ctrl](const crow::request& req) {
        return ctrl.resetProgress(req);
    });

    CROW_ROUTE(app, "/api/achievements").methods(crow::HTTPMethod::Get)([&ctrl](const crow::request& req) {
        return ctrl.getAchievements(req);
    });
}

} // namespace museora
