#include "Database.hpp"
#include "HeritageService.hpp"
#include "JsonHelper.hpp"

#include <cassert>
#include <filesystem>
#include <iostream>

namespace fs = std::filesystem;

static std::string locateFile(const std::string& rel) {
    if (fs::exists(rel)) return rel;
    if (fs::exists("../" + rel)) return "../" + rel;
    if (fs::exists("../../" + rel)) return "../../" + rel;
    return rel;
}

int main() {
    std::string testDb = "test_museora_unit.db";
    if (fs::exists(testDb)) fs::remove(testDb);

    museora::Database db(testDb);
    assert(db.open() && "Database should open");

    std::string schema = locateFile("database/schema.sql");
    std::string seed = locateFile("database/seed.sql");
    assert(db.initializeFromFiles(schema, seed) && "Schema and seed should initialize");

    museora::HeritageService svc(db);

    // 1. Verify seeded counts
    auto museums = svc.getMuseums(false);
    assert(museums.size() >= 10 && "Should have at least 10 museums");

    auto artifacts = svc.getArtifacts();
    assert(artifacts.size() >= 40 && "Should have at least 40 artifacts");

    auto categories = svc.getCategories();
    assert(categories.size() >= 10 && "Should have at least 10 categories");

    auto activities = svc.getActivities();
    assert(activities.size() >= 20 && "Should have at least 20 activities");

    auto quizzes = svc.getQuizzes();
    assert(quizzes.size() >= 50 && "Should have at least 50 quiz questions");

    auto timeline = svc.getTimeline();
    assert(timeline.size() >= 15 && "Should have at least 15 timeline entries");

    // 2. Verify search
    auto searchRes = svc.searchAll("Keeladi");
    assert(!searchRes["museums"].empty());
    assert(!searchRes["artifacts"].empty());

    // 3. Verify installation isolation for bookmarks & notes
    const std::string userA = "install_alpha_01";
    const std::string userB = "install_beta_02";

    auto bmA = svc.addBookmark(userA, "bm_test_1", "museum", "mus_chennai", "Government Museum, Chennai", "Tamil Nadu");
    assert(bmA["id"] == "bm_test_1");
    assert(svc.getBookmarks(userA).size() == 1);
    assert(svc.getBookmarks(userB).empty() && "User B must not see User A bookmarks");

    auto noteA = svc.createNote(userA, "note_test_1", "Chola Bronze Notes", "Lost-wax casting observation", "Sculpture", "mus_chennai", "art_01");
    assert(noteA["title"] == "Chola Bronze Notes");
    assert(svc.getNotes(userA).size() == 1);
    assert(svc.getNotes(userB).empty() && "User B must not see User A notes");

    auto updatedNote = svc.updateNote(userA, "note_test_1", "Updated Chola Notes", "Updated content", "Sculpture");
    assert(updatedNote["title"] == "Updated Chola Notes");

    assert(svc.deleteNote(userA, "note_test_1"));
    assert(svc.getNotes(userA).empty());

    assert(svc.deleteBookmark(userA, "bm_test_1"));
    assert(svc.getBookmarks(userA).empty());

    // 4. Verify progress & quiz scoring & achievements
    svc.recordProgress(userA, "act_01", 15, "Chola Bronze Nataraja");
    auto progA = svc.getProgress(userA);
    assert(progA["completed_count"].get<int>() == 1);

    auto quizRes = svc.submitQuizResult(userA, "cat_sculptures", "Beginner", 4, 5);
    assert(quizRes["percentage"].get<double>() == 80.0);

    auto achs = svc.getAchievements(userA);
    assert(achs.size() >= 10);
    bool firstStepUnlocked = false;
    for (const auto& a : achs) {
        if (a["id"] == "ach_first_step" && a["unlocked"].get<bool>()) {
            firstStepUnlocked = true;
        }
    }
    assert(firstStepUnlocked && "ach_first_step should unlock after 1 activity");

    // 5. Verify installation ID validation
    assert(museora::isValidInstallationId("device-123_ABC"));
    assert(!museora::isValidInstallationId("bad id with spaces"));
    assert(!museora::isValidInstallationId(""));

    db.close();
    fs::remove(testDb);
    std::cout << "ALL C++ BACKEND UNIT TESTS PASSED!" << std::endl;
    return 0;
}
