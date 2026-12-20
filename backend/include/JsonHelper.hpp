#pragma once

#include "crow_all.h"
#include "json.hpp"
#include <string>

namespace museora {

using json = nlohmann::json;

inline crow::response makeJsonResponse(int statusCode, const json& payload) {
    crow::response res(statusCode);
    res.set_header("Content-Type", "application/json; charset=utf-8");
    res.set_header("Access-Control-Allow-Origin", "*");
    res.set_header("Access-Control-Allow-Methods", "GET, POST, PUT, DELETE, OPTIONS");
    res.set_header("Access-Control-Allow-Headers", "Content-Type, X-Installation-Id");
    res.body = payload.dump();
    return res;
}

inline crow::response okResponse(const json& data, int statusCode = 200) {
    return makeJsonResponse(statusCode, {
        {"status", "ok"},
        {"data", data}
    });
}

inline crow::response errorResponse(int statusCode, const std::string& code, const std::string& message) {
    return makeJsonResponse(statusCode, {
        {"status", "error"},
        {"error", {
            {"code", code},
            {"message", message}
        }}
    });
}

inline bool isValidInstallationId(const std::string& id) {
    if (id.empty() || id.size() > 128) return false;
    for (unsigned char c : id) {
        if (!std::isalnum(c) && c != '-' && c != '_') return false;
    }
    return true;
}

} // namespace museora
