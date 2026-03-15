const std = @import("std");
const ogc = @import("root.zig");
const video = @import("video.zig"); // #include "gx_struct.h"

const CONSOLE_ESCAPE = "\x1b["; // #define CONSOLE_ESC(x) "\x1b[" #x
const CONSOLE_RESET = CONSOLE_ESCAPE ++ "0m"; // #define CONSOLE_RESET   CONSOLE_ESC(0m)

const CONSOLE_BLACK = CONSOLE_ESCAPE ++ "30m"; // #define CONSOLE_BLACK   CONSOLE_ESC(30m)
const CONSOLE_RED = CONSOLE_ESCAPE ++ "31;1m"; // #define CONSOLE_RED     CONSOLE_ESC(31;1m)
const CONSOLE_GREEN = CONSOLE_ESCAPE ++ "32;1m"; // #define CONSOLE_GREEN   CONSOLE_ESC(32;1m)
const CONSOLE_YELLOW = CONSOLE_ESCAPE ++ "33;1m"; // #define CONSOLE_YELLOW  CONSOLE_ESC(33;1m)
const CONSOLE_BLUE = CONSOLE_ESCAPE ++ "34;1m"; // #define CONSOLE_BLUE    CONSOLE_ESC(34;1m)
const CONSOLE_MAGENTA = CONSOLE_ESCAPE ++ "35;1m"; // #define CONSOLE_MAGENTA CONSOLE_ESC(35;1m)
const CONSOLE_CYAN = CONSOLE_ESCAPE ++ "36;1m"; // #define CONSOLE_CYAN    CONSOLE_ESC(36;1m)
const CONSOLE_WHITE = CONSOLE_ESCAPE ++ "37;1m"; // #define CONSOLE_WHITE   CONSOLE_ESC(37;1m)

const CONSOLE_BG_BLACK = CONSOLE_ESCAPE ++ "40m"; // #define CONSOLE_BG_BLACK   CONSOLE_ESC(40m)
const CONSOLE_BG_RED = CONSOLE_ESCAPE ++ "41;1m"; // #define CONSOLE_BG_RED     CONSOLE_ESC(41;1m)
const CONSOLE_BG_GREEN = CONSOLE_ESCAPE ++ "42;1m"; // #define CONSOLE_BG_GREEN   CONSOLE_ESC(42;1m)
const CONSOLE_BG_YELLOW = CONSOLE_ESCAPE ++ "43;1m"; // #define CONSOLE_BG_YELLOW  CONSOLE_ESC(43;1m)
const CONSOLE_BG_BLUE = CONSOLE_ESCAPE ++ "44;1m"; // #define CONSOLE_BG_BLUE    CONSOLE_ESC(44;1m)
const CONSOLE_BG_MAGENTA = CONSOLE_ESCAPE ++ "45;1m"; // #define CONSOLE_BG_MAGENTA CONSOLE_ESC(45;1m)
const CONSOLE_BG_CYAN = CONSOLE_ESCAPE ++ "46;1m"; // #define CONSOLE_BG_CYAN    CONSOLE_ESC(46;1m)
const CONSOLE_BG_WHITE = CONSOLE_ESCAPE ++ "47;1m"; // #define CONSOLE_BG_WHITE   CONSOLE_ESC(47;1m)

const Color = enum(u32) {
    black = 0,
    red = 1,
    green = 2,
    yellow = 3,
    blue = 4,
    magenta = 5,
    cyan = 6,
    white = 7,
};

// void CON_Init(void *framebuffer,int xstart,int ystart,int xres,int yres,int stride);
/// Initializes the console subsystem with given parameters
/// `framebuffer`: pointer to the framebuffer used for drawing the characters
/// `xstart`, `ystart`: start position of the console output in pixels
/// `xres`, `yres`: size of the console in pixels. Truncated to a multiple of font size if not already one
/// `stride`: size of one line of the framebuffer in bytes
pub const init = @extern(*const fn (framebuffer: *void, xstart: i32, ystart: i32, xres: i32, yres: i32, stride: i32) callconv(.c) void, .{ .name = "CON_Init" });

// TODO: remove standard init
// s32 CON_InitEx(GXRModeObj *rmode, s32 conXOrigin,s32 conYOrigin,s32 conWidth,s32 conHeight);
/// Initialize stdout console
/// `rmode`: pointer to the video/render mode configuration
/// `conXOrigin`: starting pixel in X direction of the console output on the external framebuffer
/// `conYOrigin`: starting pixel in Y direction of the console output on the external framebuffer
/// `conWidth`: width of the console output 'window' to be drawn in pixels. Truncated to a multiple of font width if not already one
/// `conHeight`: height of the console output 'window' to be drawn in pixels. Truncated to a multiple of font height if not already one
///
/// Returns 0 on success, <0 on error
pub const initEx = @extern(*const fn (rmode: *const video.RModeObj, conXOrigin: i32, conYOrigin: i32, conWidth: i32, conHeight: i32) callconv(.c) i32, .{ .name = "CON_InitEx" });

// void CON_GetMetrics(int *cols, int *rows);
/// Retrieve the columns and rows of the current console
/// Returns a tuple with number of columns and rows of the current console in tiles
pub fn getMetrics() struct { i32, i32 } {
    var columns: i32 = undefined;
    var rows: i32 = undefined;
    const cGetMetrics = @extern(*const fn (cols: *i32, rows: *i32) callconv(.c) void, .{ .name = "CON_GetMetrics" });
    cGetMetrics(&columns, &rows);
    return .{ columns, rows };
}

// void CON_GetPosition(int *cols, int *rows);
/// Retrieve the current cursor position of the current console
/// Returns a tuple with current cursor position in tiles, 1-indexed
pub fn getPosition() struct { i32, i32 } {
    var columns: i32 = undefined;
    var rows: i32 = undefined;
    const cGetPosition = @extern(*const fn (cols: *i32, rows: *i32) callconv(.c) void, .{ .name = "CON_GetPosition" });
    cGetPosition(&columns, &rows);
    return .{ columns, rows };
}

// void CON_EnableGecko(int channel,int safe);
/// Enable or disable the USB gecko console.
/// `channel`: EXI channel, or -1 to disable the gecko console
/// `safe`: If true, use safe mode (wait for peer)
pub const enableGecko = @extern(*const fn (channel: i32, safe: i32) callconv(.c) void, .{ .name = "CON_EnableGecko" });

// typedef bool(*ConsolePrint)(void* con, int c);
/// A callback for printing a character.
pub const ConsolePrintCallback = *const fn (con: ?*void, c: i32) callconv(.c) bool;

/// A font struct for the console.
const Font = extern struct {
    /// A pointer to the font graphics
    gfx: ?*u8,
    /// Offset to the first valid character in the font table
    ascii_offset: u16,
    /// Number of characters in the font graphics
    num_chars: u16,
};

/// Console structure used to store the state of a console render context.
//  Default values from consoleGetDefault();
//  PrintConsole defaultConsole = {
//      //Font:
//      {
//          (u8*)default_font_bin, //font gfx
//          0,                     //first ascii character in the set
//          128,                   //number of characters in the font set
//      },
//      0, 0,  //cursorX cursorY
//      0, 0,  //prevcursorX prevcursorY
//      40,    //console width
//      30,    //console height
//      0,     //window x
//      0,     //window y
//      32,    //window width
//      24,    //window height
//      3,     //tab size
//      0,     //font character offset
//      0,     //print callback
//      false, //console initialized
//  };
const PrintConsole = extern struct {
    /// Font of the console
    font: Font,

    /// Framebuffer address
    destbuffer: ?*void,
    /// Console buffer width/height in pixels
    con_xres: i32,
    /// Console buffer width/height in pixels
    con_yres: i32,
    /// Size of one row in the console buffer in bytes
    con_stride: i32,
    /// Target buffer x offset to start the console in pixels
    target_x: i32,
    /// Target buffer y offset to start the console in pixels
    target_y: i32,
    /// Size of one row in the target buffer in bytes
    tgt_stride: i32,

    /// Current X location of the cursor in the window in tiles, 1-indexed: 1 <= cursorX <= windowWidth, cursorX > windowWidth wraps to the next line and resets to cursorX = 1
    cursorX: i32,
    /// Current Y location of the cursor in the window in tiles, 1-indexed
    cursorY: i32,

    /// Internal state
    prev_cursor_x: i32,
    /// Internal state
    prev_cursor_y: i32,

    /// Width of the console hardware layer in characters (aka tiles)
    con_cols: i32,
    /// Height of the console hardware layer in characters (aka tiles)
    con_rows: i32,

    /// Window X location in tiles, 1-indexed, 1 <= windowX < con_cols
    window_x: i32,
    /// Window Y location in tiles, 1-indexed
    window_y: i32,
    /// Window width in tiles, 1 <= windowWidth <= con_cols
    window_width: i32,
    /// Window height in tiles
    window_height: i32,

    /// Size of a tab
    tab_size: i32,
    /// Foreground color
    fg: Color,
    /// Background color
    bg: Color,
    /// Attribute flags
    flags: u32,

    /// Callback for printing a character. Should return true if it has handled rendering the graphics (else the print engine will attempt to render via tiles).
    printChar: ConsolePrintCallback,

    /// True if the console is initialized
    console_initialised: bool,

    // void consoleSetFont(PrintConsole* console, ConsoleFont* font);
    /// Loads the font into the console.
    /// `console`: Pointer to the console to update, if NULL it will update the current console.
    /// `font`: The font to load.
    pub const setFont = @extern(*const fn (console: ?*PrintConsole, font: *Font) callconv(.c) void, .{ .name = "consoleSetFont" });

    // void consoleSetWindow(PrintConsole* console, unsigned int x, unsigned int y, unsigned int width, unsigned int height);
    /// Sets the print window.
    /// `console`: Console to set, if NULL it will set the current console window.
    /// `x`: X location of the window in tiles, 1-indexed
    /// `y`: Y location of the window in tiles, 1-indexed
    /// `width`: Width of the window in tiles
    /// `height`: Height of the window in tiles
    pub const setWindow = @extern(*const fn (console: ?*PrintConsole, x: u32, y: u32, width: u32, height: u32) callconv(.c) void, .{ .name = "consoleSetWindow" });

    // PrintConsole* consoleGetDefault(void);
    /// Gets a pointer to the console with the default values.
    /// This should only be used when using a single console or without changing the console that is returned, otherwise use consoleInit().
    /// Returns a pointer to the console with the default values.
    pub const getDefault = @extern(*const fn () callconv(.c) ?*PrintConsole, .{ .name = "consoleGetDefault" });

    // PrintConsole *consoleSelect(PrintConsole* console);
    /// Make the specified console the render target.
    /// `console`: A pointer to the console struct (must have been initialized with consoleInit(PrintConsole* console)).
    /// Returns a pointer to the previous console.
    pub const select = @extern(*const fn (console: ?*PrintConsole) callconv(.c) ?*PrintConsole, .{ .name = "consoleSelect" });

    // PrintConsole* consoleInit(PrintConsole* console);
    /// Initialise the console.
    /// `console`: A pointer to the console data to initialize (if it's NULL, the default console will be used).
    /// Returns a pointer to the current console.
    pub const init = @extern(*const fn (console: ?*PrintConsole) callconv(.c) ?*PrintConsole, .{ .name = "consoleInit" });
};

/// Console debug devices supported by libogc.
const DebugDevice = packed struct(u32) {
    /// Outputs stderr debug statements using exi uart
    exi: bool,
    /// Directs stderr debug statements to console window
    console: bool,
};

// void consoleDebugInit(debugDevice device);
// Initializes debug console output on stderr to the specified device.
// `device`: The debug device (or devices) to output debug print statements to.
// WARNING: this function is not present in the library archives for some reason
//pub const debugInit = @extern(*const fn (device: DebugDevice) callconv(.c) void, .{ .name = "consoleDebugInit" });

/// Clears the screen by using iprintf("\x1b[2J");
pub const clear = @extern(*const fn () callconv(.c) void, .{ .name = "consoleClear" });

pub var stdout = Writer(1);
pub var stderr = Writer(2);
fn Writer(fd: std.c.fd_t) std.io.Writer {
    return struct {
        pub const writer: std.io.Writer = .{
            .vtable = &.{
                .drain = drain,
            },
            .buffer = &[_]u8{},
        };
        fn drain(_: *std.io.Writer, data: []const []const u8, splat: usize) !usize {
            var total: usize = 0;
            for (data[0 .. data.len - 1]) |bytes| {
                _ = std.c.write(fd, bytes.ptr, bytes.len);
                total += bytes.len;
            }
            if (data.len > 0) {
                const pattern = data[data.len - 1];
                if (splat > 0) {
                    for (0..splat) |_| {
                        _ = std.c.write(fd, pattern.ptr, pattern.len);
                        total += pattern.len;
                    }
                } else {
                    _ = std.c.write(fd, pattern.ptr, pattern.len);
                    total += pattern.len;
                }
            }
            return total;
        }
    }.writer;
}
