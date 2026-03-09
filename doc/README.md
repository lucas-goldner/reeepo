# Reeepo Documentation

Complete documentation for the Reeepo Flutter application.

## Quick Navigation

### 👤 New to the Project?

Start with **[GETTING_STARTED.md](GETTING_STARTED.md)** for:

- Prerequisites and setup
- First run instructions
- Understanding the code structure
- Making your first changes
- Common issues & solutions

### 🏗️ Want to Understand the Architecture?

Read **[ARCHITECTURE.md](ARCHITECTURE.md)** for:

- High-level architecture overview
- Clean architecture layers
- Project structure breakdown
- Core services and utilities
- Architectural patterns
- Data flow examples
- State management system

### 📚 Want Feature Details?

Check **[FEATURES_DETAILED.md](FEATURES_DETAILED.md)** for:

- Search feature implementation
- Repository detail feature implementation
- Favorites feature implementation
- Navigation architecture
- State management per feature
- Data persistence strategy

### ⚡ Need Quick Commands/References?

Use **[QUICK_REFERENCE.md](QUICK_REFERENCE.md)** for:

- All development commands
- File locations by feature
- Common code patterns
- HTTP client patterns
- Testing patterns
- Debugging utilities
- Keyboard shortcuts

### 🎬 Want to See Tests in Action?

Check **[media/](media/)** folder for:

- **e2e_test_walkthrough.mov** - Video demonstration of E2E tests running with Patrol

---

## Documentation Overview

| Document                                     | Purpose                      | Audience                          | Read Time |
| -------------------------------------------- | ---------------------------- | --------------------------------- | --------- |
| [GETTING_STARTED.md](GETTING_STARTED.md)     | Setup and first run          | New developers                    | 15 min    |
| [ARCHITECTURE.md](ARCHITECTURE.md)           | Full system architecture     | Anyone wanting deep understanding | 30 min    |
| [FEATURES_DETAILED.md](FEATURES_DETAILED.md) | Feature-by-feature breakdown | Developers working on features    | 25 min    |
| [QUICK_REFERENCE.md](QUICK_REFERENCE.md)     | Commands and quick lookups   | Everyone (bookmark this!)         | 5 min     |

---

## Key Concepts at a Glance

### Architecture Layers

```
View (UI Widgets)
    ↓
ViewModel (State Management - Riverpod)
    ↓
Facade (Business Logic)
    ↓
Store (In-Memory Cache)
    ↓
API Request (Data Layer)
    ↓
HTTP Client (Network)
```

### Three Main Features

1. **Search** - Search GitHub repositories with pagination
2. **Repository Detail** - View comprehensive repo information
3. **Favorites** - Manage favorite repositories with persistence

### State Management Pattern

- **ViewPhase** - Immutable state objects tracking UI stages
- **Riverpod** - Reactive provider-based state management
- **ViewModelMixin** - Automatic loading state transitions
- **Facades** - Business logic coordination

### Technology Stack

- **State Management:** Riverpod + Flutter Hooks
- **HTTP:** Custom ApiClient with http package
- **Storage:** SharedPreferences for favorites
- **Testing:** Patrol (E2E), Flutter Test (Unit/Widget)
- **Localization:** intl package (English, Japanese)

---

## File Structure

```
doc/
├── README.md                          ← You are here
├── GETTING_STARTED.md                 👤 Start here for new devs
├── ARCHITECTURE.md                    🏗️  Full architecture
├── FEATURES_DETAILED.md               📚 Feature details
└── QUICK_REFERENCE.md                 ⚡ Quick lookups
```

---

## Common Questions

### Q: Where do I start?

**A:** Read [GETTING_STARTED.md](GETTING_STARTED.md) first. It covers setup and basic concepts.

### Q: How is the app structured?

**A:** The app uses Clean Architecture with feature-based modules. See [ARCHITECTURE.md](ARCHITECTURE.md) for details.

### Q: How do I add a new feature?

**A:** Create a directory in `lib/features/` with `viewmodel/`, `facade/`, `view/`, `widgets/`, etc. See patterns in [FEATURES_DETAILED.md](FEATURES_DETAILED.md).

### Q: What command do I use for...?

**A:** Check [QUICK_REFERENCE.md](QUICK_REFERENCE.md) for all commands listed by category.

### Q: How does state management work?

**A:** See the ViewPhase section in [ARCHITECTURE.md](ARCHITECTURE.md#state-management-deep-dive).

### Q: How do I run tests?

**A:** See the Testing section in [QUICK_REFERENCE.md](QUICK_REFERENCE.md#testing).

### Q: What's the difference between hot reload and hot restart?

**A:** Hot reload preserves app state and updates code. Hot restart fully restarts the app. See [GETTING_STARTED.md](GETTING_STARTED.md#hot-reload) for details.

---

## Code Examples

### Creating an API Request

```dart
class MyRequest extends ApiRequest<MyResponse> {
  @override
  String get path => '/api/endpoint';

  @override
  HttpMethod get method => HttpMethod.get;

  @override
  MyResponse parse(http.Response response) {
    return MyResponse.fromJson(jsonDecode(response.body));
  }
}
```

See [QUICK_REFERENCE.md](QUICK_REFERENCE.md#creating-an-api-request) for more patterns.

### Creating a ViewModel

```dart
final myViewModelProvider = NotifierProvider<MyViewModel, MyState>(
  MyViewModel.new,
);

class MyViewModel extends Notifier<MyState>
    with ViewModelMixin<MyState> {
  @override
  MyState build() => MyState();

  Future<void> loadData() async {
    await runWithTransitions(_transitions.fetch(), () async {
      await MyFacade.fetchData(ref: ref);
    });
  }
}
```

See [QUICK_REFERENCE.md](QUICK_REFERENCE.md#creating-a-viewmodel) for more patterns.

---

## Learning Path

### Path 1: Understanding the App (30 minutes)

1. Read [GETTING_STARTED.md](GETTING_STARTED.md) (15 min)
2. Read [ARCHITECTURE.md](ARCHITECTURE.md) (15 min)
3. Run the app: `flutter run --flavor dev`

### Path 2: Deep Diving into Features (45 minutes)

1. Complete Path 1 above
2. Read [FEATURES_DETAILED.md](FEATURES_DETAILED.md) (25 min)
3. Explore `lib/features/search/` in IDE (10 min)
4. Trace a feature from screen to API request (10 min)

### Path 3: Quick Lookup Reference (5 minutes)

1. Bookmark [QUICK_REFERENCE.md](QUICK_REFERENCE.md)
2. Use it whenever you need to quickly find commands or patterns

### Path 4: Making Changes (ongoing)

1. Use [QUICK_REFERENCE.md](QUICK_REFERENCE.md) for commands
2. Reference [FEATURES_DETAILED.md](FEATURES_DETAILED.md) for patterns
3. Check existing code for examples

---

## Document Features

### GETTING_STARTED.md

- Prerequisites and verification
- Step-by-step setup
- First run & hot reload
- Understanding the code
- Making changes (UI, API, State)
- Running tests
- Useful tips
- Common issues & solutions

### ARCHITECTURE.md

- High-level architecture overview
- Technology stack
- Complete project structure
- Feature overviews (Search, Detail, Favorites)
- Core services & utilities
- Architectural patterns (6 different patterns)
- Data flow examples
- State management deep dive
- Summary

### FEATURES_DETAILED.md

- Search feature (complete implementation)
  - State management
  - Facade & business logic
  - API requests
  - Custom hooks
  - UI implementation
  - Pagination & caching
- Repository detail feature (complete implementation)
  - State management
  - Data models
  - API requests
  - UI implementation
  - In-memory store
- Favorites feature (complete implementation)
  - State management
  - Persistence logic
  - In-memory store
  - UI implementation
  - SharedPreferences integration
- Navigation architecture
- Feature integration points

### QUICK_REFERENCE.md

- All development commands (organized)
- File locations by feature
- Common code patterns
- State phases reference
- Riverpod patterns
- HTTP methods
- Important constants
- Keyboard shortcuts
- Testing patterns
- Debugging utilities
- Checklists
- Links & resources

---

## Tips for Using This Documentation

### 1. Bookmark Quick Reference

Keep [QUICK_REFERENCE.md](QUICK_REFERENCE.md) bookmarked or in another window. You'll reference it frequently.

### 2. Use as Search

Use your IDE's search to find sections:

- Search "ViewPhase" to understand state management
- Search "Facade" to see business logic patterns
- Search "ApiRequest" to see API patterns

### 3. Code Along

While reading architectural guides, open the corresponding code files in your IDE to see real implementations.

### 4. Keep It Updated

If documentation becomes outdated or you find errors, update it to help future developers.

---

## Additional Resources

### In This Repository

- [CLAUDE.md](../CLAUDE.md) - Claude Code guidance
- [README.md](../README.md) - Main project readme with setup

### External Resources

- [Flutter Documentation](https://flutter.dev/docs)
- [Dart Documentation](https://dart.dev/guides)
- [Riverpod Guide](https://riverpod.dev)
- [GitHub API Reference](https://docs.github.com/en/rest)
- [Clean Architecture Principles](https://blog.cleancoder.com/uncle-bob/2012/08/13/the-clean-architecture.html)

---

## Document Maintenance

### Last Updated

March 2026

### Version

1.0 - Initial comprehensive documentation

### Contributing to Documentation

When updating code:

1. Update relevant documentation files
2. Keep examples current
3. Update file locations if you move files
4. Add new patterns to QUICK_REFERENCE.md
5. Update FEATURES_DETAILED.md if feature changes significantly

---

## Quick Help Index

Need help with...?

| Topic                      | Document             | Section                    |
| -------------------------- | -------------------- | -------------------------- |
| Setting up project         | GETTING_STARTED.md   | Initial Setup              |
| Running app                | QUICK_REFERENCE.md   | Development Commands       |
| Understanding architecture | ARCHITECTURE.md      | High-Level Architecture    |
| State management           | ARCHITECTURE.md      | State Management Deep Dive |
| Creating API request       | QUICK_REFERENCE.md   | Common Code Patterns       |
| Creating ViewModel         | QUICK_REFERENCE.md   | Common Code Patterns       |
| Search feature details     | FEATURES_DETAILED.md | Search Feature             |
| Testing                    | QUICK_REFERENCE.md   | Testing Patterns           |
| Debugging                  | QUICK_REFERENCE.md   | Debugging Utilities        |
| Hot reload issues          | GETTING_STARTED.md   | Understanding the Code     |
| Build errors               | GETTING_STARTED.md   | Common Issues & Solutions  |

---

**Happy coding! 🚀**

For specific questions, start with the guide most relevant to your situation, then use Quick Reference for specific lookups.
