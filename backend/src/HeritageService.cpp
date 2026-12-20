#include "HeritageService.hpp"
#include <algorithm>
#include <chrono>
#include <cmath>
#include <sstream>

namespace museora {

static std::string generateId(const std::string& prefix) {
    auto now = std::chrono::steady_clock::now().time_since_epoch().count();
    std::ostringstream oss;
    oss << prefix << "_" << now;
    return oss.str();
}

HeritageService::HeritageService(Database& db) : db_(db) {}

nlohmann::json HeritageService::getMuseums(bool featuredOnly) {
    if (featuredOnly) {
        return db_.queryRows("SELECT * FROM museums WHERE is_featured = 1 ORDER BY name ASC;");
    }
    return db_.queryRows("SELECT * FROM museums ORDER BY is_featured DESC, name ASC;");
}

nlohmann::json HeritageService::getMuseumById(const std::string& id) {
    auto rows = db_.queryRows("SELECT * FROM museums WHERE id = ?;", {id});
    if (rows.empty()) return nullptr;
    auto museum = rows[0];
    museum["artifacts"] = db_.queryRows(
        "SELECT * FROM cultural_artifacts WHERE museum_id = ? ORDER BY title ASC;", {id});
    return museum;
}

nlohmann::json HeritageService::getArtifacts(const std::string& categoryId, const std::string& museumId) {
    if (!categoryId.empty() && !museumId.empty()) {
        return db_.queryRows(
            "SELECT * FROM cultural_artifacts WHERE category_id = ? AND museum_id = ? ORDER BY title ASC;",
            {categoryId, museumId});
    }
    if (!categoryId.empty()) {
        return db_.queryRows(
            "SELECT * FROM cultural_artifacts WHERE category_id = ? ORDER BY title ASC;",
            {categoryId});
    }
    if (!museumId.empty()) {
        return db_.queryRows(
            "SELECT * FROM cultural_artifacts WHERE museum_id = ? ORDER BY title ASC;",
            {museumId});
    }
    return db_.queryRows("SELECT * FROM cultural_artifacts ORDER BY is_artifact_of_day DESC, id ASC;");
}

nlohmann::json HeritageService::getArtifactById(const std::string& id) {
    auto rows = db_.queryRows("SELECT * FROM cultural_artifacts WHERE id = ?;", {id});
    if (rows.empty()) return nullptr;
    auto artifact = rows[0];
    artifact["related_activities"] = db_.queryRows(
        "SELECT * FROM activities WHERE artifact_id = ?;", {id});
    return artifact;
}

nlohmann::json HeritageService::getCategories() {
    return db_.queryRows("SELECT * FROM heritage_categories ORDER BY display_order ASC;");
}

nlohmann::json HeritageService::getActivityBooks() {
    return db_.queryRows(
        "SELECT ab.*, (SELECT count(*) FROM activities a WHERE a.activity_book_id = ab.id) AS activity_count "
        "FROM activity_books ab ORDER BY ab.id ASC;");
}

nlohmann::json HeritageService::getActivities(const std::string& bookId, const std::string& categoryId, const std::string& type) {
    std::string sql = "SELECT * FROM activities WHERE 1=1";
    std::vector<std::string> params;
    if (!bookId.empty()) {
        sql += " AND activity_book_id = ?";
        params.push_back(bookId);
    }
    if (!categoryId.empty()) {
        sql += " AND category_id = ?";
        params.push_back(categoryId);
    }
    if (!type.empty()) {
        sql += " AND activity_type = ?";
        params.push_back(type);
    }
    sql += " ORDER BY id ASC;";
    return db_.queryRows(sql, params);
}

nlohmann::json HeritageService::getActivityById(const std::string& id) {
    auto rows = db_.queryRows("SELECT * FROM activities WHERE id = ?;", {id});
    if (rows.empty()) return nullptr;
    return rows[0];
}

nlohmann::json HeritageService::getTimeline() {
    return db_.queryRows("SELECT * FROM timeline_entries ORDER BY sort_year ASC;");
}

nlohmann::json HeritageService::getQuizzes(const std::string& categoryId, const std::string& difficulty) {
    std::string sql = "SELECT * FROM quiz_questions WHERE 1=1";
    std::vector<std::string> params;
    if (!categoryId.empty() && categoryId != "all") {
        sql += " AND category_id = ?";
        params.push_back(categoryId);
    }
    if (!difficulty.empty() && difficulty != "All") {
        sql += " AND difficulty = ?";
        params.push_back(difficulty);
    }
    sql += " ORDER BY id ASC;";
    return db_.queryRows(sql, params);
}

nlohmann::json HeritageService::searchAll(const std::string& query, const std::string& categoryId) {
    std::string like = "%" + query + "%";
    nlohmann::json result = nlohmann::json::object();

    result["museums"] = db_.queryRows(
        "SELECT id, name, location, country, image_asset FROM museums "
        "WHERE name LIKE ? OR location LIKE ? OR historical_background LIKE ? ORDER BY name ASC;",
        {like, like, like});

    if (!categoryId.empty() && categoryId != "all") {
        result["artifacts"] = db_.queryRows(
            "SELECT id, title, historical_period, origin, category_id, museum_id, image_asset FROM cultural_artifacts "
            "WHERE category_id = ? AND (title LIKE ? OR description LIKE ? OR origin LIKE ?) ORDER BY title ASC;",
            {categoryId, like, like, like});
        result["activities"] = db_.queryRows(
            "SELECT id, title, activity_type, difficulty, category_id FROM activities "
            "WHERE category_id = ? AND (title LIKE ? OR prompt LIKE ?) ORDER BY id ASC;",
            {categoryId, like, like});
    } else {
        result["artifacts"] = db_.queryRows(
            "SELECT id, title, historical_period, origin, category_id, museum_id, image_asset FROM cultural_artifacts "
            "WHERE title LIKE ? OR description LIKE ? OR origin LIKE ? ORDER BY title ASC;",
            {like, like, like});
        result["activities"] = db_.queryRows(
            "SELECT id, title, activity_type, difficulty, category_id FROM activities "
            "WHERE title LIKE ? OR prompt LIKE ? ORDER BY id ASC;",
            {like, like});
    }

    result["timeline"] = db_.queryRows(
        "SELECT id, era_title, period_range, region FROM timeline_entries "
        "WHERE era_title LIKE ? OR summary LIKE ? OR region LIKE ? ORDER BY sort_year ASC;",
        {like, like, like});

    return result;
}

nlohmann::json HeritageService::submitQuizResult(
    const std::string& installationId,
    const std::string& categoryId,
    const std::string& difficulty,
    int score,
    int totalQuestions
) {
    double pct = (totalQuestions > 0) ? (static_cast<double>(score) * 100.0 / totalQuestions) : 0.0;
    pct = std::round(pct * 100.0) / 100.0;
    db_.executePrepared(
        "INSERT INTO quiz_results (installation_id, category_id, difficulty, score, total_questions, percentage) "
        "VALUES (?, ?, ?, ?, ?, ?);",
        {installationId, categoryId, difficulty, std::to_string(score), std::to_string(totalQuestions), std::to_string(pct)}
    );
    return {
        {"id", db_.lastInsertRowId()},
        {"category_id", categoryId},
        {"difficulty", difficulty},
        {"score", score},
        {"total_questions", totalQuestions},
        {"percentage", pct}
    };
}

nlohmann::json HeritageService::getQuizHistory(const std::string& installationId) {
    return db_.queryRows(
        "SELECT * FROM quiz_results WHERE installation_id = ? ORDER BY id DESC LIMIT 50;",
        {installationId});
}

nlohmann::json HeritageService::getBookmarks(const std::string& installationId) {
    return db_.queryRows(
        "SELECT * FROM bookmarks WHERE installation_id = ? ORDER BY created_at DESC;",
        {installationId});
}

nlohmann::json HeritageService::addBookmark(
    const std::string& installationId,
    const std::string& id,
    const std::string& itemType,
    const std::string& itemId,
    const std::string& title,
    const std::string& subtitle
) {
    std::string finalId = id.empty() ? generateId("bm") : id;
    db_.executePrepared(
        "INSERT OR REPLACE INTO bookmarks (id, installation_id, item_type, item_id, title, subtitle) "
        "VALUES (?, ?, ?, ?, ?, ?);",
        {finalId, installationId, itemType, itemId, title, subtitle});
    return {
        {"id", finalId},
        {"item_type", itemType},
        {"item_id", itemId},
        {"title", title},
        {"subtitle", subtitle}
    };
}

bool HeritageService::deleteBookmark(const std::string& installationId, const std::string& id) {
    return db_.executePrepared(
        "DELETE FROM bookmarks WHERE id = ? AND installation_id = ?;",
        {id, installationId});
}

nlohmann::json HeritageService::getNotes(const std::string& installationId) {
    return db_.queryRows(
        "SELECT * FROM personal_notes WHERE installation_id = ? ORDER BY updated_at DESC;",
        {installationId});
}

nlohmann::json HeritageService::createNote(
    const std::string& installationId,
    const std::string& id,
    const std::string& title,
    const std::string& content,
    const std::string& category,
    const std::string& museumId,
    const std::string& artifactId
) {
    std::string finalId = id.empty() ? generateId("note") : id;
    db_.executePrepared(
        "INSERT INTO personal_notes (id, installation_id, title, content, category, museum_id, artifact_id) "
        "VALUES (?, ?, ?, ?, ?, ?, ?);",
        {finalId, installationId, title, content, category, museumId, artifactId});
    auto rows = db_.queryRows("SELECT * FROM personal_notes WHERE id = ? AND installation_id = ?;", {finalId, installationId});
    return rows.empty() ? nlohmann::json{{"id", finalId}} : rows[0];
}

nlohmann::json HeritageService::updateNote(
    const std::string& installationId,
    const std::string& id,
    const std::string& title,
    const std::string& content,
    const std::string& category
) {
    db_.executePrepared(
        "UPDATE personal_notes SET title = ?, content = ?, category = ?, updated_at = datetime('now') "
        "WHERE id = ? AND installation_id = ?;",
        {title, content, category, id, installationId});
    auto rows = db_.queryRows("SELECT * FROM personal_notes WHERE id = ? AND installation_id = ?;", {id, installationId});
    if (rows.empty()) return nullptr;
    return rows[0];
}

bool HeritageService::deleteNote(const std::string& installationId, const std::string& id) {
    return db_.executePrepared(
        "DELETE FROM personal_notes WHERE id = ? AND installation_id = ?;",
        {id, installationId});
}

nlohmann::json HeritageService::getProgress(const std::string& installationId) {
    auto completed = db_.queryRows(
        "SELECT * FROM user_progress WHERE installation_id = ? ORDER BY completed_at DESC;",
        {installationId});
    auto totalActs = db_.queryRows("SELECT count(*) AS cnt FROM activities;");
    auto quizzes = db_.queryRows(
        "SELECT count(*) AS cnt, COALESCE(AVG(percentage), 0) AS avg_pct FROM quiz_results WHERE installation_id = ?;",
        {installationId});
    auto bookmarks = db_.queryRows(
        "SELECT count(*) AS cnt FROM bookmarks WHERE installation_id = ?;",
        {installationId});
    auto notes = db_.queryRows(
        "SELECT count(*) AS cnt FROM personal_notes WHERE installation_id = ?;",
        {installationId});

    int totalActivities = totalActs.empty() ? 20 : totalActs[0]["cnt"].get<int>();
    int completedCount = static_cast<int>(completed.size());
    double completionPct = totalActivities > 0 ? (static_cast<double>(completedCount) * 100.0 / totalActivities) : 0.0;

    return {
        {"completed_activities", completed},
        {"completed_count", completedCount},
        {"total_activities", totalActivities},
        {"completion_percentage", std::round(completionPct * 10.0) / 10.0},
        {"quizzes_taken", quizzes.empty() ? 0 : quizzes[0]["cnt"].get<int>()},
        {"average_quiz_score", quizzes.empty() ? 0.0 : quizzes[0]["avg_pct"].get<double>()},
        {"bookmarks_count", bookmarks.empty() ? 0 : bookmarks[0]["cnt"].get<int>()},
        {"notes_count", notes.empty() ? 0 : notes[0]["cnt"].get<int>()}
    };
}

nlohmann::json HeritageService::recordProgress(
    const std::string& installationId,
    const std::string& activityId,
    int score,
    const std::string& userResponse
) {
    std::string pid = installationId + "_" + activityId;
    db_.executePrepared(
        "INSERT OR REPLACE INTO user_progress (id, installation_id, activity_id, completed, score, user_response, completed_at) "
        "VALUES (?, ?, ?, 1, ?, ?, datetime('now'));",
        {pid, installationId, activityId, std::to_string(score), userResponse});
    return {
        {"id", pid},
        {"activity_id", activityId},
        {"completed", true},
        {"score", score}
    };
}

bool HeritageService::resetProgress(const std::string& installationId) {
    bool ok1 = db_.executePrepared("DELETE FROM user_progress WHERE installation_id = ?;", {installationId});
    bool ok2 = db_.executePrepared("DELETE FROM quiz_results WHERE installation_id = ?;", {installationId});
    return ok1 && ok2;
}

nlohmann::json HeritageService::getAchievements(const std::string& installationId) {
    auto all = db_.queryRows("SELECT * FROM achievements ORDER BY points_reward ASC;");
    auto acts = db_.queryRows("SELECT count(*) AS cnt FROM user_progress WHERE installation_id = ?;", {installationId});
    auto quizzes = db_.queryRows("SELECT count(*) AS cnt FROM quiz_results WHERE installation_id = ? AND percentage >= 60.0;", {installationId});
    auto bms = db_.queryRows("SELECT count(*) AS cnt FROM bookmarks WHERE installation_id = ?;", {installationId});
    auto notes = db_.queryRows("SELECT count(*) AS cnt FROM personal_notes WHERE installation_id = ?;", {installationId});

    int actCnt = acts.empty() ? 0 : acts[0]["cnt"].get<int>();
    int quizCnt = quizzes.empty() ? 0 : quizzes[0]["cnt"].get<int>();
    int bmCnt = bms.empty() ? 0 : bms[0]["cnt"].get<int>();
    int noteCnt = notes.empty() ? 0 : notes[0]["cnt"].get<int>();

    for (auto& ach : all) {
        std::string reqType = ach["requirement_type"].get<std::string>();
        int reqCount = ach["requirement_count"].get<int>();
        int current = 0;
        if (reqType == "activities_completed") current = actCnt;
        else if (reqType == "quizzes_passed") current = quizCnt;
        else if (reqType == "bookmarks_saved") current = bmCnt;
        else if (reqType == "notes_created") current = noteCnt;
        ach["current_count"] = current;
        ach["unlocked"] = (current >= reqCount);
    }
    return all;
}

} // namespace museora
