const std = @import("std");

pub const RingBuffer = struct {
    data: [4096]u8 = [_]u8{0} ** 4096,
    read_pos: usize = 0,
    write_pos: usize = 0,
    count: usize = 0,

    pub fn init() RingBuffer {
        return .{};
    }

    pub fn capacity(self: *const RingBuffer) usize {
        _ = self;
        return 4096;
    }

    pub fn len(self: *const RingBuffer) usize {
        return self.count;
    }

    pub fn isEmpty(self: *const RingBuffer) bool {
        return self.count == 0;
    }

    pub fn write(self: *RingBuffer, input: []const u8) usize {
        var written: usize = 0;
        for (input) |byte| {
            if (self.count == self.data.len) {
                break;
            }
            self.data[self.write_pos] = byte;
            self.write_pos = (self.write_pos + 1) % self.data.len;
            self.count += 1;
            written += 1;
        }
        return written;
    }

    pub fn read(self: *RingBuffer, output: []u8) usize {
        var read_bytes: usize = 0;
        for (output) |*slot| {
            if (self.count == 0) {
                break;
            }
            slot.* = self.data[self.read_pos];
            self.read_pos = (self.read_pos + 1) % self.data.len;
            self.count -= 1;
            read_bytes += 1;
        }
        return read_bytes;
    }

    pub fn clear(self: *RingBuffer) void {
        self.read_pos = 0;
        self.write_pos = 0;
        self.count = 0;
    }
};