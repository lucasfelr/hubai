# AI Hub Flutter Application

## Overview

This document outlines the plan for creating a Flutter application that serves as a hub for various AI tools. The application will allow users to manage a list of AI tools, track their usage quotas, and access the tools directly from the app.

## Features

*   **List AI Tools:** Display a list of AI tools from a local JSON file.
*   **CRUD Operations:**
    *   **Add:** Add new AI tools to the list.
    *   **Edit:** Modify the details of existing AI tools.
    *   **Delete:** Remove AI tools from the list.
*   **Quota Tracking:** Mark an AI tool as "quota reached".
*   **Direct Access:** Open the URL of an AI tool in a web browser.
*   **Data Persistence:** Save any changes made to the list back to the JSON file.

## Project Structure

```
.
├── assets
│   └── ai_tools.json
├── lib
│   ├── main.dart
│   ├── models
│   │   └── ai_tool.dart
│   ├── providers
│   │   └── ai_tool_provider.dart
│   ├── screens
│   │   ├── add_edit_ai_screen.dart
│   │   └── home_screen.dart
│   └── services
│       └── ai_tool_service.dart
└── pubspec.yaml
```

## Plan

1.  **Setup Project:**
    *   Create `assets/ai_tools.json` with initial data.
    *   Add `provider` for state management.
    *   Update `pubspec.yaml` to include the assets folder.

2.  **Create Data Model:**
    *   Define the `AITool` model in `lib/models/ai_tool.dart`.

3.  **Implement Service:**
    *   Create `AIToolService` in `lib/services/ai_tool_service.dart` to handle reading from and writing to the JSON file.

4.  **Manage State:**
    *   Create `AIToolProvider` in `lib/providers/ai_tool_provider.dart` to manage the list of AI tools.

5.  **Build UI:**
    *   **`HomeScreen`:**
        *   Display the list of AI tools.
        *   Implement buttons for editing, deleting, and toggling the quota.
        *   Add a button to navigate to the "Add AI" screen.
    *   **`AddEditAIScreen`:**
        *   Create a form to add or edit an AI tool.

6.  **Finalize:**
    *   Ensure all features are working correctly.
    *   Add comments and format the code.
