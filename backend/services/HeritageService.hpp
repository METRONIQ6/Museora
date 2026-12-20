#pragma once

#include "Database.hpp"
#include "json.hpp"
#include <string>

namespace museora {

class HeritageService {
public:
    explicit HeritageService(Database& db);

    // Public cultural content
    nlohmann::json getMuseums(bool featuredOnly = false);
    nlohmann::json getMuseumById(const std::string& id);
    nlohmann::json getArtifacts(const std::string& categoryId = "", const std::string& museumId = "");
    nlohmann::json getArtifactById(const std::string& id);
    nlohmann::json getCategories();
    nlohmann::json getActivityBooks();
    nlohmann::json getActivities(const std::string& bookId = "", const std::string& categoryId = "", const std::string& type = "");
    nlohmann::json getActivityById(const std::string& id);
    nlohmann::json getTimeline();
    nlohmann::json getQuizzes(const std::string& categoryId = "", const std::string& difficulty = "");
    nlohmann::json searchAll(const std::string& query, const std::string& categoryId = "");

    // Installation-isolated personal endpoints
    nlohmann::json submitQuizResult(
        const std::string& installationId,
        const std::string& categoryId,
        const std::string& difficulty,
        int score,
        int totalQuestions
    );
    nlohmann::json getQuizHistory(const std::string& installationId);

    nlohmann::json getBookmarks(const std::string& installationId);
    nlohmann::json addBookmark(
        const std::string& installationId,
        const std::string& id,
        const std::string& itemType,
        const std::string& itemId,
        const std::string& title,
        const std::string& subtitle
    );
    bool deleteBookmark(const std::string& installationId, const std::string& id);

    nlohmann::json getNotes(const std::string& installationId);
    nlohmann::json createNote(
        const std::string& installationId,
        const std::string& id,
        const std::string& title,
        const std::string& content,
        const std::string& category,
        const std::string& museumId,
        const std::string& artifactId
    );
    nlohmann::json updateNote(
        const std::string& installationId,
        const std::string& id,
        const std::string& title,
        const std::string& content,
        const std::string& category
    );
    bool deleteNote(const std::string& installationId, const std::string& id);

    nlohmann::json getProgress(const std::string& installationId);
    nlohmann::json recordProgress(
        const std::string& installationId,
        const std::string& activityId,
        int score,
        const std::string& userResponse
    );
    bool resetProgress(const std::string& installationId);

    nlohmann::json getAchievements(const std::string& installationId);

private:
    Database& db_;
};

} // namespace museora
