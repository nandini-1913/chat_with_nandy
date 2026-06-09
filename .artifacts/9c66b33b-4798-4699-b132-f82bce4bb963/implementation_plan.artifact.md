# Implementation Plan - Chat Screen

Create a modern, AI-themed chat screen as per the provided design and link it from the login screen.

## User Review Required

> [!IMPORTANT]
> The implementation will use generic Flutter icons and placeholder images for avatars as the specific assets from the design are not available in the project.

## Proposed Changes

### Core Chat Feature

#### [NEW] [chat_screen.dart](file:///C:/Users/dell/AndroidStudioProjects/chat_with_ai/lib/chat_screen.dart)
- Implement `ChatScreen` as a `StatefulWidget`.
- Create a custom `ChatHeader` with a profile dropdown menu.
- Implement a scrollable chat area that includes:
    - Initial "Hi Arjun!" welcome section with suggestion cards.
    - Chat message list with distinct styles for User and AI (Nandy).
- Add a floating-style `ChatInputBar` at the bottom.

### Navigation Update

#### [MODIFY] [login_screen.dart](file:///C:/Users/dell/AndroidStudioProjects/chat_with_ai/lib/login_screen.dart)
- Import `chat_screen.dart`.
- Update the `Sign In` button's `onPressed` callback to navigate to `ChatScreen` using `Navigator.pushReplacement`.

## Verification Plan

### Manual Verification
- Launch the app and navigate to the Login screen.
- Tap the "Sign In" button and verify it redirects to the new Chat screen.
- Verify the Chat screen UI matches the provided image:
    - Header with avatar and dropdown.
    - Welcome message and suggestion cards.
    - Chat message bubbles for both user and AI.
    - Functional-looking input bar at the bottom.
