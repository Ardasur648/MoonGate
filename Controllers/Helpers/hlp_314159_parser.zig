const std = @import("std");

pub const RequestLine = struct {
    method: []const u8,
    target: []const u8,
    version: []const u8,
};

pub fn parseRequestLine(line: []const u8) ?RequestLine {
    const trimmed = std.mem.trim(u8, line, "\r\n ");
    var it = std.mem.tokenizeScalar(u8, trimmed, ' ');
    const method = it.next() orelse return null;
    const target = it.next() orelse return null;
    const version = it.next() orelse return null;
    if (it.next() != null) {
        return null;
    }
    return RequestLine{
        .method = method,
        .target = target,
        .version = version,
    };
}

pub fn findHeaderEnd(buffer: []const u8) ?usize {
    return std.mem.indexOf(u8, buffer, "\r\n\r\n");
}

pub fn isMethodSafe(method: []const u8) bool {
    return std.mem.eql(u8, method, "GET") or std.mem.eql(u8, method, "HEAD") or std.mem.eql(u8, method, "OPTIONS");
}