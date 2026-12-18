# MVVM Conventions

- **View** (`presentation/view`): stateless where possible; builds from
  view state only; no API calls, no repository access, no `setState` for
  application state.
- **View model** (`presentation/view_model`): one Cubit per feature slice;
  immutable state object with a `Status` enum, payload and `errorMessage`;
  methods are intents (`load`, `bookAppointment`, ...).
- **Model**: domain entities produced by repositories; the view model
  never deserializes JSON.

## Patterns

```dart
class XState extends Equatable {
  const XState({this.status = XStatus.initial, this.items = const [], ...});
  XState copyWith(...);
}

class XCubit extends Cubit<XState> {
  XCubit({required XRepository repository}) : ...;
  Future<void> load() async { emit(loading); ... }
}
```

Views switch exhaustively over the status enum with Dart 3 switch
expressions; every branch renders a Glui state widget (`GlLoader`,
`GlErrorState`, `GlEmptyState` or content).

Cubits are provided via `BlocProvider` and created from GetIt (never inside
`build` methods). `setState` is reserved for ephemeral component-local UI
(see `GlPasswordField`).
