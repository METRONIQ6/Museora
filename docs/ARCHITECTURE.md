# Museora System Architecture & Diagrams

## 1. System Architecture Diagram

```mermaid
flowchart LR
    subgraph Android["Flutter Android App (com.museora.app)"]
        UI["Material 3 Screens & Bottom Nav"]
        State["Riverpod State Providers"]
        Repo["MuseoraRepository (Sync + Offline Fallback)"]
        LocalDB["SQLite Local DB (sqflite) + Bundled JSON"]
        Dio["Dio HTTP Client (X-Installation-Id)"]
    end

    subgraph Backend["C++17 REST API Server (Crow + Asio)"]
        Routes["Routes.hpp (/api/*)"]
        Ctrl["ApiController (Validation & JSON)"]
        Svc["HeritageService"]
        DBLayer["Database.cpp (Prepared Statements)"]
    end

    SQLite[("SQLite3 (museora.db)")]

    UI --> State --> Repo
    Repo --> LocalDB
    Repo --> Dio
    Dio -->|"REST JSON over HTTP"| Routes
    Routes --> Ctrl --> Svc --> DBLayer --> SQLite
```

## 2. Database Entity-Relationship (ER) Diagram

```mermaid
erDiagram
    HERITAGE_CATEGORIES ||--o{ CULTURAL_ARTIFACTS : classifies
    HERITAGE_CATEGORIES ||--o{ ACTIVITY_BOOKS : organizes
    HERITAGE_CATEGORIES ||--o{ QUIZ_QUESTIONS : groups
    MUSEUMS ||--o{ CULTURAL_ARTIFACTS : houses
    ACTIVITY_BOOKS ||--o{ ACTIVITIES : contains
    CULTURAL_ARTIFACTS ||--o{ ACTIVITIES : inspires

    MUSEUMS {
        string id PK
        string name
        string location
        string country
        string established_year
        int is_featured
    }
    CULTURAL_ARTIFACTS {
        string id PK
        string museum_id FK
        string category_id FK
        string title
        string historical_period
        string origin
    }
    ACTIVITIES {
        string id PK
        string activity_book_id FK
        string activity_type
        string title
        int points
    }
    QUIZ_QUESTIONS {
        string id PK
        string category_id FK
        string difficulty
        string question
        int correct_index
    }
    PERSONAL_NOTES {
        string id PK
        string installation_id
        string title
        string category
    }
    BOOKMARKS {
        string id PK
        string installation_id
        string item_type
        string item_id
    }
    USER_PROGRESS {
        string id PK
        string installation_id
        string activity_id
        int score
    }
```

## 3. Application Workflow Diagram

```mermaid
flowchart TD
    Launch["App Launch (Splash Screen)"] --> CheckOnb{"Onboarding Done?"}
    CheckOnb -- No --> Onb["3-Step Onboarding (Skip / Next / Get Started)"] --> Home
    CheckOnb -- Yes --> Home["Home Dashboard"]
    Home --> Explore["Explore (Museums & Artifacts)"]
    Home --> Activities["Activity Books & Interactive Runner"]
    Home --> Journal["My Heritage Journal & PDF Export"]
    Home --> Profile["Profile, Theme, Tamil/EN & C++ API Settings"]
    Activities --> Quiz["Category & Difficulty Quizzes"]
    Activities --> Timeline["15-Era Historical Timeline"]
    Journal --> Checklist["Museum Visit Checklist"]
    Journal --> Bookmarks["Saved Bookmarks"]
```
