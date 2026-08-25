CREATE TABLE thread_goal_timer_continuations (
    thread_id TEXT PRIMARY KEY NOT NULL REFERENCES thread_goals(thread_id) ON DELETE CASCADE,
    goal_id TEXT NOT NULL,
    automation_id TEXT NOT NULL,
    generation INTEGER NOT NULL CHECK(generation >= 0),
    next_run_at INTEGER NOT NULL
);
