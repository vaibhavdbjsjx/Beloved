/// Compile-time switches. Development tools (draft badges, UI-test hooks, preview data) exist
/// only in Debug builds: in Release they are compiled out of the app, not merely switched off
/// (App Review guideline 5.6 — the shipped binary contains no hidden features).
enum BuildFlags {
#if DEBUG
    static let isDevelopment = true
#else
    static let isDevelopment = false
#endif
}
