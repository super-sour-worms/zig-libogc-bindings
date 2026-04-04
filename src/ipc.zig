// Based on ipc.h (Interprocess Communication with Starlet)

// #define HW_IPC_PPCBASE            0xCD000000
// #define HW_IPC_PPCMSG            (*(vu32*)HW_IPC_PPCBASE)
// #define HW_IPC_PPCCTRL            (*(vu32*)(HW_IPC_PPCBASE + 4))
// #define HW_IPC_PPC_SEND            1
// #define HW_IPC_PPC_MSG_ACK       2
// #define HW_IPC_PPC_CTRL_ACK       4
// #define HW_IPC_PPC_CTRL_REGS (HW_IPC_PPC_MSG_ACK|HW_IPC_PPC_CTRL_ACK)
// #define IPC_HEAP            -1

const OpenMode = packed struct(u32) {
    read: bool,
    write: bool,
};

const MAXPATH_LEN = 64;

// #define IPC_OK              0
// #define IPC_EINVAL            -4
// #define IPC_ENOHEAP            -5
// #define IPC_ENOENT            -6
// #define IPC_EQUEUEFULL           -8
// #define IPC_ENOMEM           -22

const IOCtlV = extern struct {
    data: *void,
    len: u32,
};

pub const ipcReinitialize = @extern(*const fn () callconv(.c) void, .{ .name = "__IPC_Reinitialize" });

pub const Callback = fn (result: i32, usrdata: [*]u8) callconv(.c) i32;

pub const iosCreateHeap = @extern(*const fn (size: i32) callconv(.c) i32, .{ .name = "iosCreateHeap" });
pub const iosAlloc = @extern(*const fn (hid: i32, size: i32) callconv(.c) *void, .{ .name = "iosAlloc" });
pub const iosFree = @extern(*const fn (hid: i32, ptr: *void) callconv(.c) void, .{ .name = "iosFree" });

pub const ipcGetBufferLo = @extern(*const fn (void) callconv(.c) *void, .{ .name = "IPC_GetBufferLo" });
pub const ipcGetBufferHi = @extern(*const fn (void) callconv(.c) *void, .{ .name = "IPC_GetBufferHi" });
pub const ipcSetBufferLo = @extern(*const fn (bufferlo: *void) callconv(.c) void, .{ .name = "IPC_SetBufferLo" });
pub const ipcSetBufferHi = @extern(*const fn (bufferhi: *void) callconv(.c) void, .{ .name = "IPC_SetBufferHi" });

pub const open = @extern(*const fn (filepath: [*:0]const u8, mode: OpenMode) callconv(.c) i32, .{ .name = "IOS_Open" });
pub const openAsync = @extern(*const fn (filepath: [*:0]const u8, mode: OpenMode, ipc_cb: *const Callback, usrdata: [*]u8) callconv(.c) i32, .{ .name = "IOS_OpenAsync" });

pub const close = @extern(*const fn (fd: i32) callconv(.c) i32, .{ .name = "IOS_Close" });
pub const closeAsync = @extern(*const fn (fd: i32, ipc_cb: *const Callback, usrdata: [*]u8) callconv(.c) i32, .{ .name = "IOS_CloseAsync" });

pub const seek = @extern(*const fn (fd: i32, where: i32, whence: i32) callconv(.c) i32, .{ .name = "IOS_Seek" });
pub const seekAsync = @extern(*const fn (fd: i32, where: i32, whence: i32, ipc_cb: *const Callback, usrdata: [*]u8) callconv(.c) i32, .{ .name = "IOS_SeekAsync" });
pub inline fn read(fd: i32, buffer: []u8) i32 {
    const cRead = @extern(*const fn (fd: i32, buf: [*]u8, len: i32) callconv(.c) i32, .{ .name = "IOS_Read" });
    return cRead(fd, buffer.ptr, @intCast(buffer.len));
}
pub inline fn readAsync(fd: i32, buffer: []u8, callback: *const Callback, usrdata: [*]u8) i32 {
    const cReadAsync = @extern(*const fn (fd: i32, buf: *void, len: i32, ipc_cb: *const Callback, usrdata: [*]u8) callconv(.c) i32, .{ .name = "IOS_ReadAsync" });
    return cReadAsync(fd, buffer.ptr, @intCast(buffer.len), callback, usrdata);
}
pub inline fn write(fd: i32, buffer: []const u8) i32 {
    const cWrite = @extern(*const fn (fd: i32, buf: *const void, len: i32) callconv(.c) i32, .{ .name = "IOS_Write" });
    return cWrite(fd, buffer.ptr, @intCast(buffer.len));
}
pub inline fn writeAsync(fd: i32, buffer: []const u8, callback: *const Callback, usrdata: [*]u8) i32 {
    const cWriteAsync = @extern(*const fn (fd: i32, buf: *const void, len: i32, ipc_cb: *const Callback, usrdata: [*]u8) callconv(.c) i32, .{ .name = "IOS_WriteAsync" });
    return cWriteAsync(fd, buffer.ptr, @intCast(buffer.len), callback, usrdata);
}

pub const ioctl = @extern(*const fn (fd: i32, ioctl: i32, buffer_in: *void, len_in: i32, buffer_io: *void, len_io: i32) callconv(.c) i32, .{ .name = "IOS_Ioctl" });
pub const ioctlAsync = @extern(*const fn (fd: i32, ioctl: i32, buffer_in: *void, len_in: i32, buffer_io: *void, len_io: i32, ipc_cb: *const Callback, usrdata: [*]u8) callconv(.c) i32, .{ .name = "IOS_IoctlAsync" });
pub const ioctlv = @extern(*const fn (fd: i32, ioctl: i32, cnt_in: i32, cnt_io: i32, argv: *IOCtlV) callconv(.c) i32, .{ .name = "IOS_Ioctlv" });
pub const ioctlvAsync = @extern(*const fn (fd: i32, ioctl: i32, cnt_in: i32, cnt_io: i32, argv: *IOCtlV, ipc_cb: *const Callback, usrdata: [*]u8) callconv(.c) i32, .{ .name = "IOS_IoctlvAsync" });

pub const ioctlvFormat = @extern(*const fn (hId: i32, fd: i32, ioctl: i32, format: *const u8, ...) callconv(.c) i32, .{ .name = "IOS_IoctlvFormat" });
pub const ioctlvFormatAsync = @extern(*const fn (hId: i32, fd: i32, ioctl: i32, usr_cb: *const Callback, usr_data: *void, format: *const u8, ...) callconv(.c) i32, .{ .name = "IOS_IoctlvFormatAsync" });

pub const ioctlvReboot = @extern(*const fn (fd: i32, ioctl: i32, cnt_in: i32, cnt_io: i32, argv: *IOCtlV) callconv(.c) i32, .{ .name = "IOS_IoctlvReboot" });
pub const ioctlvRebootBackground = @extern(*const fn (fd: i32, ioctl: i32, cnt_in: i32, cnt_io: i32, argv: *IOCtlV) callconv(.c) i32, .{ .name = "IOS_IoctlvRebootBackground" });
