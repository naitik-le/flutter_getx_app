// ── Network ──────────────────────────────────────────────────────

enum HttpMethod { get, post, put, patch, delete }

enum LoadingStatus { initial, loading, success, error }

// ── App-wide ─────────────────────────────────────────────────────

enum AppEnvironment { dev, qa, prod }

// ── Feature-agnostic UI state ───────────────────────────────────

enum ConnectivityStatus { online, offline }

// Count controller
enum Side { left, right }