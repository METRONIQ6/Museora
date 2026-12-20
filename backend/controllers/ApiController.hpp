#pragma once

#include "HeritageService.hpp"
#include "JsonHelper.hpp"
#include "Logger.hpp"
#include "crow_all.h"
#include <string>

namespace museora {

class ApiController {
public:
    explicit ApiController(HeritageService& service) : service_(service) {}

    std::string extractInstallationId(const crow::request& req) const {
        std::string id = req.get_header_value("X-Installation-Id");
        if (id.empty()) return "default_local";
        if (!isValidInstallationId(id)) return "";
        return id;
    }

    crow::response health(const crow::request&) {
        return okResponse({
            {"service", "Museora C++ Backend"},
            {"version", "1.0.0"},
            {"project_id", "2526J0837"},
            {"database", "sqlite3"}
        });
    }

    crow::response listMuseums(const crow::request& req) {
        auto feat = req.url_params.get("featured");
        bool featuredOnly = (feat && std::string(feat) == "true");
        return okResponse(service_.getMuseums(featuredOnly));
    }

    crow::response getMuseum(const std::string& id) {
        auto data = service_.getMuseumById(id);
        if (data.is_null()) return errorResponse(404, "NOT_FOUND", "Museum not found");
        return okResponse(data);
    }

    crow::response listArtifacts(const crow::request& req) {
        std::string cat = req.url_params.get("category_id") ? req.url_params.get("category_id") : "";
        std::string mus = req.url_params.get("museum_id") ? req.url_params.get("museum_id") : "";
        return okResponse(service_.getArtifacts(cat, mus));
    }

    crow::response getArtifact(const std::string& id) {
        auto data = service_.getArtifactById(id);
        if (data.is_null()) return errorResponse(404, "NOT_FOUND", "Artifact not found");
        return okResponse(data);
    }

    crow::response listCategories() {
        return okResponse(service_.getCategories());
    }

    crow::response listActivityBooks() {
        return okResponse(service_.getActivityBooks());
    }

    crow::response listActivities(const crow::request& req) {
        std::string book = req.url_params.get("book_id") ? req.url_params.get("book_id") : "";
        std::string cat = req.url_params.get("category_id") ? req.url_params.get("category_id") : "";
        std::string type = req.url_params.get("type") ? req.url_params.get("type") : "";
        return okResponse(service_.getActivities(book, cat, type));
    }

    crow::response getActivity(const std::string& id) {
        auto data = service_.getActivityById(id);
        if (data.is_null()) return errorResponse(404, "NOT_FOUND", "Activity not found");
        return okResponse(data);
    }

    crow::response listTimeline() {
        return okResponse(service_.getTimeline());
    }

    crow::response listQuizzes(const crow::request& req) {
        std::string cat = req.url_params.get("category_id") ? req.url_params.get("category_id") : "";
        std::string diff = req.url_params.get("difficulty") ? req.url_params.get("difficulty") : "";
        return okResponse(service_.getQuizzes(cat, diff));
    }

    crow::response submitQuiz(const crow::request& req) {
        std::string installId = extractInstallationId(req);
        if (installId.empty()) return errorResponse(400, "INVALID_INSTALLATION_ID", "Invalid X-Installation-Id header");

        auto body = nlohmann::json::parse(req.body, nullptr, false);
        if (body.is_discarded() || !body.contains("score") || !body.contains("total_questions")) {
            return errorResponse(400, "INVALID_PAYLOAD", "Expected JSON with score and total_questions");
        }
        int score = body["score"].get<int>();
        int total = body["total_questions"].get<int>();
        if (total <= 0 || score < 0 || score > total) {
            return errorResponse(400, "VALIDATION_ERROR", "Score must be between 0 and total_questions");
        }
        std::string cat = body.value("category_id", "all");
        std::string diff = body.value("difficulty", "Beginner");
        return okResponse(service_.submitQuizResult(installId, cat, diff, score, total), 201);
    }

    crow::response quizHistory(const crow::request& req) {
        std::string installId = extractInstallationId(req);
        if (installId.empty()) return errorResponse(400, "INVALID_INSTALLATION_ID", "Invalid X-Installation-Id header");
        return okResponse(service_.getQuizHistory(installId));
    }

    crow::response search(const crow::request& req) {
        std::string q = req.url_params.get("q") ? req.url_params.get("q") : "";
        std::string cat = req.url_params.get("category_id") ? req.url_params.get("category_id") : "";
        return okResponse(service_.searchAll(q, cat));
    }

    crow::response listBookmarks(const crow::request& req) {
        std::string installId = extractInstallationId(req);
        if (installId.empty()) return errorResponse(400, "INVALID_INSTALLATION_ID", "Invalid X-Installation-Id header");
        return okResponse(service_.getBookmarks(installId));
    }

    crow::response createBookmark(const crow::request& req) {
        std::string installId = extractInstallationId(req);
        if (installId.empty()) return errorResponse(400, "INVALID_INSTALLATION_ID", "Invalid X-Installation-Id header");

        auto body = nlohmann::json::parse(req.body, nullptr, false);
        if (body.is_discarded() || !body.contains("item_type") || !body.contains("item_id") || !body.contains("title")) {
            return errorResponse(400, "INVALID_PAYLOAD", "Expected item_type, item_id, and title");
        }
        return okResponse(service_.addBookmark(
            installId,
            body.value("id", ""),
            body["item_type"].get<std::string>(),
            body["item_id"].get<std::string>(),
            body["title"].get<std::string>(),
            body.value("subtitle", "")
        ), 201);
    }

    crow::response removeBookmark(const crow::request& req, const std::string& id) {
        std::string installId = extractInstallationId(req);
        if (installId.empty()) return errorResponse(400, "INVALID_INSTALLATION_ID", "Invalid X-Installation-Id header");
        if (!service_.deleteBookmark(installId, id)) {
            return errorResponse(500, "DELETE_FAILED", "Failed to delete bookmark");
        }
        return okResponse({{"deleted", id}});
    }

    crow::response listNotes(const crow::request& req) {
        std::string installId = extractInstallationId(req);
        if (installId.empty()) return errorResponse(400, "INVALID_INSTALLATION_ID", "Invalid X-Installation-Id header");
        return okResponse(service_.getNotes(installId));
    }

    crow::response createNote(const crow::request& req) {
        std::string installId = extractInstallationId(req);
        if (installId.empty()) return errorResponse(400, "INVALID_INSTALLATION_ID", "Invalid X-Installation-Id header");

        auto body = nlohmann::json::parse(req.body, nullptr, false);
        if (body.is_discarded() || !body.contains("title") || !body.contains("content")) {
            return errorResponse(400, "INVALID_PAYLOAD", "Expected title and content");
        }
        std::string title = body["title"].get<std::string>();
        std::string content = body["content"].get<std::string>();
        if (title.empty() || content.empty()) {
            return errorResponse(400, "VALIDATION_ERROR", "Title and content cannot be empty");
        }
        return okResponse(service_.createNote(
            installId,
            body.value("id", ""),
            title,
            content,
            body.value("category", "General"),
            body.value("museum_id", ""),
            body.value("artifact_id", "")
        ), 201);
    }

    crow::response updateNote(const crow::request& req, const std::string& id) {
        std::string installId = extractInstallationId(req);
        if (installId.empty()) return errorResponse(400, "INVALID_INSTALLATION_ID", "Invalid X-Installation-Id header");

        auto body = nlohmann::json::parse(req.body, nullptr, false);
        if (body.is_discarded() || !body.contains("title") || !body.contains("content")) {
            return errorResponse(400, "INVALID_PAYLOAD", "Expected title and content");
        }
        auto updated = service_.updateNote(
            installId,
            id,
            body["title"].get<std::string>(),
            body["content"].get<std::string>(),
            body.value("category", "General")
        );
        if (updated.is_null()) return errorResponse(404, "NOT_FOUND", "Note not found");
        return okResponse(updated);
    }

    crow::response removeNote(const crow::request& req, const std::string& id) {
        std::string installId = extractInstallationId(req);
        if (installId.empty()) return errorResponse(400, "INVALID_INSTALLATION_ID", "Invalid X-Installation-Id header");
        if (!service_.deleteNote(installId, id)) {
            return errorResponse(500, "DELETE_FAILED", "Failed to delete note");
        }
        return okResponse({{"deleted", id}});
    }

    crow::response getProgress(const crow::request& req) {
        std::string installId = extractInstallationId(req);
        if (installId.empty()) return errorResponse(400, "INVALID_INSTALLATION_ID", "Invalid X-Installation-Id header");
        return okResponse(service_.getProgress(installId));
    }

    crow::response postProgress(const crow::request& req) {
        std::string installId = extractInstallationId(req);
        if (installId.empty()) return errorResponse(400, "INVALID_INSTALLATION_ID", "Invalid X-Installation-Id header");

        auto body = nlohmann::json::parse(req.body, nullptr, false);
        if (body.is_discarded() || !body.contains("activity_id")) {
            return errorResponse(400, "INVALID_PAYLOAD", "Expected activity_id");
        }
        return okResponse(service_.recordProgress(
            installId,
            body["activity_id"].get<std::string>(),
            body.value("score", 10),
            body.value("user_response", "")
        ), 201);
    }

    crow::response resetProgress(const crow::request& req) {
        std::string installId = extractInstallationId(req);
        if (installId.empty()) return errorResponse(400, "INVALID_INSTALLATION_ID", "Invalid X-Installation-Id header");
        service_.resetProgress(installId);
        return okResponse({{"reset", true}});
    }

    crow::response getAchievements(const crow::request& req) {
        std::string installId = extractInstallationId(req);
        if (installId.empty()) return errorResponse(400, "INVALID_INSTALLATION_ID", "Invalid X-Installation-Id header");
        return okResponse(service_.getAchievements(installId));
    }

private:
    HeritageService& service_;
};

} // namespace museora
