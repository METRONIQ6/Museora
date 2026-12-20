# Museora C++ REST API Documentation

Base URL (Android Emulator): `http://10.0.2.2:8080`
Base URL (Local Host): `http://127.0.0.1:8080`

## Headers
- `Content-Type: application/json`
- `X-Installation-Id: <alphanumeric-id>` (Required for personal endpoints to isolate notes, bookmarks, quiz history, and progress per installation)

## Response Envelope
Success:
```json
{
  "status": "ok",
  "data": { }
}
```
Error:
```json
{
  "status": "error",
  "error": {
    "code": "ERROR_CODE",
    "message": "Human readable explanation"
  }
}
```

## Endpoints

| Method | Endpoint | Description |
|---|---|---|
| GET | `/api/health` | Server health and version metadata |
| GET | `/api/museums` | List all museums (`?featured=true` optional) |
| GET | `/api/museums/:id` | Museum detail with related artifacts |
| GET | `/api/artifacts` | List artifacts (`?category_id=`, `?museum_id=`) |
| GET | `/api/artifacts/:id` | Artifact detail with related activities |
| GET | `/api/categories` | List 10 heritage categories |
| GET | `/api/activity-books` | List activity books with activity counts |
| GET | `/api/activities` | List activities (`?book_id=`, `?category_id=`, `?type=`) |
| GET | `/api/activities/:id` | Single activity details |
| GET | `/api/timeline` | 15 historical timeline entries ordered chronologically |
| GET | `/api/quizzes` | Quiz questions (`?category_id=`, `?difficulty=`) |
| POST | `/api/quiz/submit` | Submit quiz score (`category_id`, `difficulty`, `score`, `total_questions`) |
| GET | `/api/quiz/history` | Installation's quiz history |
| GET | `/api/search` | Search museums, artifacts, activities, timeline (`?q=`, `?category_id=`) |
| GET | `/api/bookmarks` | List installation bookmarks |
| POST | `/api/bookmarks` | Save bookmark (`item_type`, `item_id`, `title`, `subtitle`) |
| DELETE | `/api/bookmarks/:id` | Remove bookmark |
| GET | `/api/notes` | List personal journal notes |
| POST | `/api/notes` | Create journal note (`title`, `content`, `category`) |
| PUT | `/api/notes/:id` | Update journal note |
| DELETE | `/api/notes/:id` | Delete journal note |
| GET | `/api/progress` | Activity completion summary and stats |
| POST | `/api/progress` | Record completed activity (`activity_id`, `score`, `user_response`) |
| DELETE | `/api/progress` | Reset installation learning progress |
| GET | `/api/achievements` | Achievement badges with unlock status |
