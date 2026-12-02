const std = @import("std");

pub const Stopwatch = struct {
    start_ns: i128,

    pub fn start() Stopwatch {
        return Stopwatch{
            .start_ns = std.time.nanoTimestamp(),
        };
    }

    pub fn elapsedNs(self: *const Stopwatch) i128 {
        const now = std.time.nanoTimestamp();
        if (now <= self.start_ns) {
            return 0;
        }
        return now - self.start_ns;
    }

    pub fn elapsedMs(self: *const Stopwatch) u64 {
        const ns = self.elapsedNs();
        return @intCast(@divTrunc(ns, std.time.ns_per_ms));
    }

    pub fn reset(self: *Stopwatch) void {
        self.start_ns = std.time.nanoTimestamp();
    }
};

pub fn isExpired(start_ns: i128, timeout_ms: u64) bool {
    const now = std.time.nanoTimestamp();
    if (now <= start_ns) {
        return false;
    }
    const elapsed_ms: u64 = @intCast(@divTrunc(now - start_ns, std.time.ns_per_ms));
    return elapsed_ms >= timeout_ms;
}