# System Patterns - FieldNote

## Mimari Genel Bakış

### Clean Architecture + Riverpod
```
lib/
├── app/              # Router, theme, localization, app-level providers
├── core/             # Shared utilities, error handling, constants
├── data/             # Data sources, DTOs, repository implementations
├── domain/           # Business logic, entities, repository interfaces
└── features/         # Feature modules (tasks, schedule, insights, etc.)
    └── [feature]/
        ├── data/
        ├── domain/
        └── presentation/
```

### Katman Sorumlulukları

#### Domain (İş Mantığı)
- **Entities**: İş nesneleri (Task, Project, DailyMetric)
- **Value Objects**: Immutable değerler (TaskStatus, Priority)
- **Repository Interfaces**: Veri erişim sözleşmeleri
- **Use Cases**: Tek sorumluluk prensibi ile iş akışları

#### Data (Veri Erişimi)
- **Data Sources**: Firestore, local DB, OpenAI API
- **DTOs**: Veri transfer nesneleri (JSON serialization)
- **Mappers**: DTO ↔ Entity dönüşümleri
- **Repository Implementations**: Domain interface'lerini implement eder

#### Presentation (UI)
- **Screens**: Sayfa widget'ları
- **ViewModels**: Riverpod Notifier/AsyncNotifier (state management)
- **Widgets**: Yeniden kullanılabilir UI bileşenleri

## State Management (Riverpod)

### Provider Tipleri
```dart
// Simple value
final themeProvider = StateProvider<ThemeMode>((ref) => ThemeMode.system);

// Async data
final tasksProvider = AsyncNotifierProvider<TasksNotifier, List<Task>>(
  () => TasksNotifier(),
);

// Computed/derived
final todayTasksProvider = Provider<List<Task>>((ref) {
  final tasks = ref.watch(tasksProvider).value ?? [];
  return tasks.where((t) => t.isToday).toList();
});
```

### State Lifecycle
1. Provider oluşturulur (lazy)
2. Widget ref.watch ile dinler
3. State değişince widget rebuild
4. Provider dispose edilir (artık dinleyen yoksa)

## Veri Akışı

### Offline-First Pattern
```
User Action
    ↓
ViewModel (Riverpod)
    ↓
Use Case
    ↓
Repository
    ├→ Local DB (immediate)
    └→ Firestore (background sync)
```

### Conflict Resolution
- **Last-Write-Wins**: updatedAt timestamp karşılaştırması
- **Version Field**: Optimistic locking
- **Merge Hints**: Cloud Functions'tan merge stratejisi

## Firebase Patterns

### Firestore Koleksiyonlar
```
users/{uid}
  ├── displayName, email, tz, workHours
  └── settings (subcollection)

tasks/{taskId}
  ├── ownerUid, title, notes, estimateMin
  ├── dueAt, startAt, status, tags[]
  └── createdAt, updatedAt, version

projects/{projectId}
  └── ownerUid, name, color, archived

events/{eventId}
  └── ownerUid, taskId?, startAt, endAt, source

daily_metrics/{uid_yyyyMMdd}
  └── completedCount, focusMin, score, summary
```

### Security Rules Pattern
```javascript
match /tasks/{taskId} {
  allow read, write: if request.auth.uid == resource.data.ownerUid;
}
```

### Cloud Functions Pattern
```javascript
// HTTP Callable
exports.aiParseTask = functions.https.onCall(async (data, context) => {
  // Auth check
  if (!context.auth) throw new functions.https.HttpsError('unauthenticated');
  
  // OpenAI call
  const result = await openai.chat.completions.create({...});
  
  return { parsed: result };
});

// Pub/Sub Cron
exports.dailyMetricsCron = functions.pubsub
  .schedule('0 0 * * *')
  .onRun(async (context) => {
    // Aggregate metrics
  });
```

## AI Integration Patterns

### NLP Task Parse
```dart
// Input: "Yarın 10:00 müşteri demo 45dk #sales"
// Output: TaskDTO
{
  title: "müşteri demo",
  date: "2025-10-15",
  startTime: "10:00",
  durationMin: 45,
  tags: ["sales"]
}
```

### Habit Clustering
```dart
// Input: List<CompletedTask>
// Output: HabitInsights
{
  timeWindows: [
    {label: "Derin Çalışma", start: "09:30", end: "11:30", efficiency: 0.89},
    {label: "İletişim", start: "15:00", end: "16:30", efficiency: 0.76}
  ],
  taskFamilies: [
    {name: "Yazı İşleri", avgDuration: 75, tags: ["blog", "content"]},
    {name: "Toplantılar", avgDuration: 45, tags: ["meeting", "sync"]}
  ]
}
```

### Adaptive Scheduling
```dart
// Constraint Solver
class SchedulerConstraints {
  final List<Task> tasks;
  final List<Event> busySlots;
  final WorkHours workHours;
  final Map<String, TimeWindow> energyWindows;
  
  List<ScheduleProposal> solve() {
    // Bin packing + priority queue
    // Returns sorted proposals
  }
}
```

## Error Handling

### Result Pattern
```dart
sealed class Result<T> {
  const Result();
}

class Success<T> extends Result<T> {
  final T data;
  const Success(this.data);
}

class Failure<T> extends Result<T> {
  final String message;
  final Exception? exception;
  const Failure(this.message, [this.exception]);
}
```

### UI Error Display
```dart
// AsyncValue handling
ref.watch(tasksProvider).when(
  data: (tasks) => TaskList(tasks),
  loading: () => CircularProgressIndicator(),
  error: (err, stack) => ErrorWidget(err.toString()),
);
```

## Navigation Pattern (GoRouter)

```dart
final router = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      redirect: (context, state) {
        final auth = ref.read(authProvider);
        return auth.isAuthenticated ? '/dashboard' : '/login';
      },
    ),
    GoRoute(path: '/login', builder: (context, state) => LoginScreen()),
    GoRoute(path: '/dashboard', builder: (context, state) => DashboardScreen()),
    GoRoute(path: '/tasks', builder: (context, state) => TasksScreen()),
    GoRoute(path: '/schedule', builder: (context, state) => ScheduleScreen()),
    GoRoute(path: '/insights', builder: (context, state) => InsightsScreen()),
    GoRoute(path: '/focus', builder: (context, state) => FocusScreen()),
    GoRoute(path: '/chat', builder: (context, state) => ChatScreen()),
  ],
);
```

## Testing Patterns

### Unit Test
```dart
test('Task duration estimation', () {
  final task = Task(title: 'Demo', estimateMin: 45);
  expect(task.estimateMin, 45);
});
```

### Widget Test
```dart
testWidgets('Task list displays tasks', (tester) async {
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        tasksProvider.overrideWith(() => MockTasksNotifier()),
      ],
      child: MaterialApp(home: TasksScreen()),
    ),
  );
  
  expect(find.text('Demo'), findsOneWidget);
});
```

### Integration Test
```dart
testWidgets('Complete task flow', (tester) async {
  // 1. Login
  // 2. Add task
  // 3. Schedule task
  // 4. Complete task
  // 5. Verify metrics
});
```

## Performance Patterns

### Lazy Loading
```dart
// Infinite scroll
final tasksProvider = FutureProvider.family<List<Task>, int>((ref, page) async {
  return await taskRepository.getTasks(page: page, limit: 20);
});
```

### Caching
```dart
// Cache with TTL
final cachedTasksProvider = FutureProvider<List<Task>>((ref) async {
  final cache = ref.watch(cacheProvider);
  final cached = cache.get<List<Task>>('tasks');
  
  if (cached != null && !cached.isExpired) {
    return cached.data;
  }
  
  final fresh = await taskRepository.getTasks();
  cache.set('tasks', fresh, ttl: Duration(minutes: 5));
  return fresh;
});
```

### Background Sync
```dart
// Android WorkManager
class SyncWorker extends Worker {
  @override
  Future<Result> doWork() async {
    await syncRepository.syncPendingChanges();
    return Result.success();
  }
}

// iOS BGTaskScheduler
BGTaskScheduler.shared.register(
  forTaskWithIdentifier: "com.fieldnote.sync",
  using: nil,
) { task in
  handleSync(task: task as! BGProcessingTask)
}
```
