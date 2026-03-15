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

pub const IPCCallback = fn (result: i32, usrdata: *void) callconv(.c) i32;

pub const iosCreateHeap = @extern(*const fn (size: i32) callconv(.c) i32, .{ .name = "iosCreateHeap" });
pub const iosAlloc = @extern(*const fn (hid: i32, size: i32) callconv(.c) *void, .{ .name = "iosAlloc" });
pub const iosFree = @extern(*const fn (hid: i32, ptr: *void) callconv(.c) void, .{ .name = "iosFree" });

pub const ipcGetBufferLo = @extern(*const fn (void) callconv(.c) *void, .{ .name = "IPC_GetBufferLo" });
pub const ipcGetBufferHi = @extern(*const fn (void) callconv(.c) *void, .{ .name = "IPC_GetBufferHi" });
pub const ipcSetBufferLo = @extern(*const fn (bufferlo: *void) callconv(.c) void, .{ .name = "IPC_SetBufferLo" });
pub const ipcSetBufferHi = @extern(*const fn (bufferhi: *void) callconv(.c) void, .{ .name = "IPC_SetBufferHi" });

pub const iosOpen = @extern(*const fn (filepath: [*:0]const u8, mode: OpenMode) callconv(.c) i32, .{ .name = "IOS_Open" });
pub const iosOpenAsync = @extern(*const fn (filepath: [*:0]const u8, mode: OpenMode, ipc_cb: *const IPCCallback, usrdata: *void) callconv(.c) i32, .{ .name = "IOS_OpenAsync" });

pub const iosClose = @extern(*const fn (fd: i32) callconv(.c) i32, .{ .name = "IOS_Close" });
pub const iosCloseAsync = @extern(*const fn (fd: i32, ipc_cb: *const IPCCallback, usrdata: *void) callconv(.c) i32, .{ .name = "IOS_CloseAsync" });

pub const iosSeek = @extern(*const fn (fd: i32, where: i32, whence: i32) callconv(.c) i32, .{ .name = "IOS_Seek" });
pub const iosSeekAsync = @extern(*const fn (fd: i32, where: i32, whence: i32, ipc_cb: *const IPCCallback, usrdata: *void) callconv(.c) i32, .{ .name = "IOS_SeekAsync" });
pub const iosRead = @extern(*const fn (fd: i32, buf: *void, len: i32) callconv(.c) i32, .{ .name = "IOS_Read" });
pub const iosReadAsync = @extern(*const fn (fd: i32, buf: *void, len: i32, ipc_cb: *const IPCCallback, usrdata: *void) callconv(.c) i32, .{ .name = "IOS_ReadAsync" });
pub const iosWrite = @extern(*const fn (fd: i32, buf: *const void, len: i32) callconv(.c) i32, .{ .name = "IOS_Write" });
pub const iosWriteAsync = @extern(*const fn (fd: i32, buf: *const void, len: i32, ipc_cb: *const IPCCallback, usrdata: *void) callconv(.c) i32, .{ .name = "IOS_WriteAsync" });

pub const iosIoctl = @extern(*const fn (fd: i32, ioctl: i32, buffer_in: *void, len_in: i32, buffer_io: *void, len_io: i32) callconv(.c) i32, .{ .name = "IOS_Ioctl" });
pub const iosIoctlAsync = @extern(*const fn (fd: i32, ioctl: i32, buffer_in: *void, len_in: i32, buffer_io: *void, len_io: i32, ipc_cb: *const IPCCallback, usrdata: *void) callconv(.c) i32, .{ .name = "IOS_IoctlAsync" });
pub const iosIoctlv = @extern(*const fn (fd: i32, ioctl: i32, cnt_in: i32, cnt_io: i32, argv: *IOCtlV) callconv(.c) i32, .{ .name = "IOS_Ioctlv" });
pub const iosIoctlvAsync = @extern(*const fn (fd: i32, ioctl: i32, cnt_in: i32, cnt_io: i32, argv: *IOCtlV, ipc_cb: *const IPCCallback, usrdata: *void) callconv(.c) i32, .{ .name = "IOS_IoctlvAsync" });

pub const iosIoctlvFormat = @extern(*const fn (hId: i32, fd: i32, ioctl: i32, format: *const u8, ...) callconv(.c) i32, .{ .name = "IOS_IoctlvFormat" });
pub const iosIoctlvFormatAsync = @extern(*const fn (hId: i32, fd: i32, ioctl: i32, usr_cb: *const IPCCallback, usr_data: *void, format: *const u8, ...) callconv(.c) i32, .{ .name = "IOS_IoctlvFormatAsync" });

pub const iosIoctlvReboot = @extern(*const fn (fd: i32, ioctl: i32, cnt_in: i32, cnt_io: i32, argv: *IOCtlV) callconv(.c) i32, .{ .name = "IOS_IoctlvReboot" });
pub const iosIoctlvRebootBackground = @extern(*const fn (fd: i32, ioctl: i32, cnt_in: i32, cnt_io: i32, argv: *IOCtlV) callconv(.c) i32, .{ .name = "IOS_IoctlvRebootBackground" });
