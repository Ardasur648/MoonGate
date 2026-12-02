const std = @import("std");

pub fn fnv1a32(data: []const u8) u32 {
    var hash: u32 = 0x811c9dc5;
    for (data) |byte| {
        hash ^= @as(u32, byte);
        hash *%= 0x01000193;
    }
    return hash;
}

pub fn fnv1a64(data: []const u8) u64 {
    var hash: u64 = 0xcbf29ce484222325;
    for (data) |byte| {
        hash ^= @as(u64, byte);
        hash *%= 0x100000001b3;
    }
    return hash;
}

pub fn crc32(data: []const u8) u32 {
    return std.hash.Crc32.hash(data);
}

pub fn verifyFnv1a32(data: []const u8, expected: u32) bool {
    return fnv1a32(data) == expected;
}