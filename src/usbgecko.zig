const std = @import("std");

// void usb_flush(s32 chn);
pub const flush = @extern(*const fn (chn: i32) callconv(.c) void, .{ .name = "usb_flush" });

// int usb_isgeckoalive(s32 chn);
pub const is_gecko_alive = @extern(*const fn (chn: i32) callconv(.c) bool, .{ .name = "usb_isgeckoalive" });

// int usb_recvbuffer(s32 chn, void *buffer, int size);
pub inline fn recieve(channel: i32, buffer: []u8) i32 {
    const cRecieve = @extern(*const fn (chn: i32, buffer: [*]u8, size: i32) callconv(.c) i32, .{ .name = "usb_recvbuffer" });
    return cRecieve(channel, buffer.ptr, @intCast(buffer.len));
}

// int usb_sendbuffer(s32 chn, const void *buffer, int size);
pub inline fn send(channel: i32, buffer: []const u8) i32 {
    const cSend = @extern(*const fn (chn: i32, buffer: [*]const u8, size: i32) callconv(.c) i32, .{ .name = "usb_sendbuffer" });
    return cSend(channel, buffer.ptr, @intCast(buffer.len));
}

// int usb_recvbuffer_safe(s32 chn, void *buffer, int size);
pub inline fn recieveSafe(channel: i32, buffer: []u8) i32 {
    const cRecieveSafe = @extern(*const fn (chn: i32, buffer: [*]u8, size: i32) callconv(.c) i32, .{ .name = "usb_recvbuffer_safe" });
    return cRecieveSafe(channel, buffer.ptr, @intCast(buffer.len));
}

// int usb_sendbuffer_safe(s32 chn, const void *buffer, int size);
pub inline fn sendSafe(channel: i32, buffer: []const u8) i32 {
    const cSendSafe = @extern(*const fn (chn: i32, buffer: [*]const u8, size: i32) callconv(.c) i32, .{ .name = "usb_sendbuffer_safe" });
    return cSendSafe(channel, buffer.ptr, @intCast(buffer.len));
}

// int usb_recvbuffer_ex(s32 chn, void *buffer, int size,  int retries);
pub fn recieveEx(channel: i32, buffer: []u8, retries: i32) i32 {
    const cRecieveEx = @extern(*const fn (chn: i32, buffer: [*]u8, size: i32, retries: i32) callconv(.c) i32, .{ .name = "usb_recvbuffer_ex" });
    return cRecieveEx(channel, buffer.ptr, @intCast(buffer.len), retries);
}

// int usb_sendbuffer_ex(s32 chn, const void *buffer, int size,  int retries);
pub fn sendEx(channel: i32, buffer: []const u8, retries: i32) i32 {
    const cSendEx = @extern(*const fn (chn: i32, buffer: [*]const u8, size: i32, retries: i32) callconv(.c) i32, .{ .name = "usb_sendbuffer_ex" });
    return cSendEx(channel, buffer.ptr, @intCast(buffer.len), retries);
}

// int usb_recvbuffer_safe_ex(s32 chn, void *buffer, int size,  int retries);
pub fn recieveSafeEx(channel: i32, buffer: []u8, retries: i32) i32 {
    const cRecieveSafeEx = @extern(*const fn (chn: i32, buffer: [*]u8, size: i32, retries: i32) callconv(.c) i32, .{ .name = "usb_recvbuffer_safe_ex" });
    return cRecieveSafeEx(channel, buffer.ptr, @intCast(buffer.len), retries);
}

// int usb_sendbuffer_safe_ex(s32 chn, const void *buffer, int size,  int retries);
pub fn sendSafeEx(channel: i32, buffer: []const u8, retries: i32) i32 {
    const cSendSafeEx = @extern(*const fn (chn: i32, buffer: [*]const u8, size: i32, retries: i32) callconv(.c) i32, .{ .name = "usb_sendbuffer_safe_ex" });
    return cSendSafeEx(channel, buffer.ptr, @intCast(buffer.len), retries);
}

// int usb_flashread(s32 chn,  u32 offset,  void *buffer,  size_t length);
pub fn flashRead(channel: i32, offset: usize, buffer: []u8) i32 {
    const cFlashRead = @extern(*const fn (chn: i32, offset: u32, buffer: [*]u8, length: isize) callconv(.c) i32, .{ .name = "usb_flashread" });
    return cFlashRead(channel, @intCast(offset), buffer.ptr, @intCast(buffer.len));
}

// int usb_flashwrite(s32 chn,  u32 offset,  const void *buffer,  size_t length);
pub fn flashWrite(channel: i32, offset: usize, buffer: []const u8) i32 {
    const cFlashWrite = @extern(*const fn (chn: i32, offset: u32, buffer: [*]const u8, length: isize) callconv(.c) i32, .{ .name = "usb_flashwrite" });
    return cFlashWrite(channel, @intCast(offset), buffer.ptr, @intCast(buffer.len));
}

// int usb_flashverify(s32 chn);
pub const flashVerify = @extern(*const fn (chn: i32) callconv(.c) i32, .{ .name = "usb_flashverify" });

pub fn SerialReader(channel: i32) std.io.Reader {
    return struct {
        pub const reader: std.io.Reader = .{
            .seek = 0,
            .end = 0,
            .vtable = &.{
                .stream = &stream,
            },
            .buffer = &[_]u8{},
        };
        fn readStreaming(dest: []u8) std.Io.Reader.StreamError!usize {
            switch (recieveSafeEx(channel, dest, -1)) {
                -1 => return error.ReadFailed,
                0 => return error.EndOfStream,
                else => |n| return @intCast(n),
            }
        }
        // stream: *const fn (r: *Reader, w: *Writer, limit: Limit) StreamError!usize,
        fn stream(_: *std.io.Reader, w: *std.io.Writer, limit: std.io.Limit) std.Io.Reader.StreamError!usize {
            const dest = limit.slice(try w.writableSliceGreedy(1));
            const n = try readStreaming(dest);
            w.advance(n);
            return n;
        }
    }.reader;
}

pub fn SerialWriter(channel: i32) std.io.Writer {
    return struct {
        pub const writer: std.io.Writer = .{
            .vtable = &.{
                .drain = drain,
            },
            .buffer = &[_]u8{},
        };
        fn drain(_: *std.io.Writer, data: []const []const u8, splat: usize) std.io.Writer.Error!usize {
            var total: usize = 0;
            for (data[0 .. data.len - 1]) |bytes| {
                const written = sendSafeEx(channel, bytes, 0);
                if (written == -1) {
                    return error.WriteFailed;
                }
                total += @intCast(written);
            }
            if (data.len > 0) {
                const pattern = data[data.len - 1];
                if (splat > 0) {
                    for (0..splat) |_| {
                        _ = sendSafeEx(channel, pattern, 0);
                        total += pattern.len;
                    }
                } else {
                    _ = sendSafeEx(channel, pattern, 0);
                    total += pattern.len;
                }
            }
            return total;
        }
    }.writer;
}
