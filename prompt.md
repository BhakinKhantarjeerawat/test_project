You are a senior Flutter engineer.

Build a production-grade Flutter news application based on the following specification.

================================
PRODUCT REQUIREMENTS
================================

Create a News app that:

1. Displays one news article from the current date at a time.
   Each article must include:
   - title
   - snippet
   - thumbnail
   - timestamp

2. Allows the user to tap/click the thumbnail to open and read the full article.

3. Allows navigation between articles using Previous and Next buttons.

4. Allows users to save/bookmark articles.

5. Provides a Saved Articles screen that lists all saved articles.

6. Integrates with 8 endpoints, with "LATEST" as the default endpoint.

7. Uses Google News API on the freemium plan.

8. Stores fetched articles locally on device using a persistence library.

9. Gracefully handles API request-limit/rate-limit issues by showing an appropriate, user-friendly message.

10. Must be buildable across Flutter-supported platforms.

================================
ARCHITECTURE REQUIREMENTS
================================

Use:
- Flutter
- Riverpod
- Feature-based architecture
- Andrea Bizzotto-inspired organization and practices
- Production-grade code quality
- Unit tests
- Widget tests

Architectural goals:
- Clear separation of concerns
- Testability
- Readability
- Maintainability
- Scalable project structure
- Minimal unnecessary complexity
- Prefer pragmatic clean layering inside each feature instead of overengineering

Please use:
- flutter_riverpod
- riverpod_annotation if useful
- freezed + json_serializable if helpful
- go_router for navigation if appropriate
- dio or http for networking
- drift / / shared_preferences only if justified clearly
- prefer a proper local persistence option for saved articles and cached fetched data
- mocktail or Mockito or HttpMockAdapter libarry for tests

================================
DESIGN PRINCIPLES
================================

Follow these principles:

1. Feature-first folder structure
   Group code by feature, not by technical type alone.

2. Layered feature design
   Each feature should have clearly separated:
   - presentation
   - application/state
   - domain
   - data

3. Riverpod best practices
   - Providers should be easy to test
   - Keep business logic out of widgets
   - Use AsyncValue properly
   - Keep state transitions explicit
   - Avoid bloated providers

4. Production-grade error handling
   - network failure
   - empty results
   - malformed data
   - rate limit exceeded
   - local persistence failure
   - unsupported platform edge cases if relevant

5. Responsive UI
   - Must work well across screen sizes
   - Clean layout
   - Good loading/error/empty states
   - Keep UI polished but not flashy

6. Testing
   - Unit tests for repositories, use cases, and state logic
   - Widget tests for critical screens/widgets and interaction flows

================================
EXPECTED OUTPUT
================================

I want you to generate a complete implementation plan and then the codebase in a clean order.

Please provide the following in sequence:

1. High-level architecture explanation
2. Folder structure
3. Dependency list with brief justification
4. Data flow explanation
5. Domain model design
6. API integration strategy
7. Local persistence strategy
8. Riverpod state management plan
9. Navigation plan
10. Error handling strategy
11. Testing strategy
12. Full implementation code

================================
FOLDER STRUCTURE
================================

Use a feature-based structure similar to this, but improve it if needed:

lib/
  app/
    app.dart
    router.dart
    providers.dart
    theme/
  core/
    constants/
    errors/
    extensions/
    network/
    utils/
    widgets/
  features/
    news/
      data/
        datasources/
        dto/
        repositories/
      domain/
        entities/
        repositories/
        usecases/
      application/
        providers/
        controllers/
        state/
      presentation/
        screens/
        widgets/
    saved_articles/
      data/
      domain/
      application/
      presentation/
  main.dart

test/
  core/
  features/
    news/
    saved_articles/

If a shared article model is better placed elsewhere, do so thoughtfully and explain why.

================================
DOMAIN + DATA EXPECTATIONS
================================

Design robust models for:
- Article
- News endpoint/category
- Saved article
- Failure/error model

Need support for:
- current list of fetched articles for selected endpoint
- current selected index
- default endpoint = LATEST
- previous / next navigation
- save / unsave article
- list saved articles
- open full article URL
- local persistence
- rate limit state

Google News API integration requirements:
- abstract the API behind repository interfaces
- map DTOs carefully
- do not leak raw API response into UI
- create a clean API service
- handle freemium limitations gracefully

================================
STATE MANAGEMENT REQUIREMENTS
================================

Use Riverpod in a production-style way.

Suggested state areas:
- selected endpoint provider
- fetched articles async provider / notifier
- current article index state
- current article derived provider
- saved articles state
- article save status derived provider
- app-level connectivity / network errors only if truly needed

Use patterns that are easy to test.

Avoid:
- putting all logic into one giant StateNotifier
- UI directly manipulating raw repository classes
- tightly coupling widget tree to low-level data code

================================
UI REQUIREMENTS
================================

Main screen should include:
- endpoint selector (8 endpoints, default LATEST)
- article card / article viewer
- title
- snippet
- thumbnail
- timestamp
- tap thumbnail to open full article
- previous button
- next button
- save / unsave button
- proper loading, empty, and error states

Saved Articles screen:
- list of saved articles
- article thumbnail, title, snippet or summary, timestamp
- open article
- remove unsave if desired

UX expectations:
- Buttons should disable appropriately when index is out of range
- Empty state should be informative
- Rate-limit state should clearly explain what happened
- UI should remain responsive and readable

================================
TESTING REQUIREMENTS
================================

Write:

1. Unit tests for:
- DTO to domain mapping
- repository behavior
- current article navigation logic
- save / unsave logic
- rate-limit error handling
- selected endpoint behavior

2. Widget tests for:
- main screen loading state
- main screen success state
- previous/next article navigation
- save article interaction
- opening saved articles screen
- saved articles list rendering
- error state rendering
- rate-limit message rendering

Use mocks/fakes where appropriate.
Keep tests readable and realistic.

================================
IMPLEMENTATION STYLE
================================

Code style should be:
- production-grade
- readable
- well-named
- thoughtfully commented, but not over-commented
- null-safe
- modern Flutter style
- consistent imports
- minimal duplication

Please do not only give pseudo-code.
Generate actual Flutter code files in a sensible order.

When there are multiple valid options, choose the one that balances:
- interview/test-task speed
- production readiness
- simplicity
- testability

================================
IMPORTANT ENGINEERING DECISIONS
================================

Please explicitly decide and explain:
- whether to use AsyncNotifier, Notifier, StateNotifier, or combinations
- which persistence library to use and why
- whether fetched articles cache and saved articles should use same storage or different handling
- how to represent 8 endpoints cleanly
- how to handle article identity for save/unsave
- how to structure failures/exceptions
- how to keep widget tests straightforward

================================
DELIVERY FORMAT
================================

Respond in this order:

PHASE 1
- Architecture explanation
- Folder structure
- Dependency list
- Data flow
- Key design decisions

PHASE 2
- Domain and data layer code

PHASE 3
- Application/Riverpod state layer code

PHASE 4
- Presentation/UI code

PHASE 5
- Tests

PHASE 6
- Final notes: tradeoffs, future improvements, and interview explanation points

Make the result feel like a polished take-home assignment from a strong Flutter engineer.