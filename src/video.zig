// #include <gctypes.h>

// GX_STRUCT

// TODO: rename fields
/// structure to hold the selected video and render settings
pub const RModeObj = extern struct {
    /// Mode and type of TV
    vi_tv_mode: ScanMode,
    /// Width of the ~external~ framebuffer
    fb_width: u16,
    /// Height of the embedded framebuffer
    efb_height: u16,
    /// Height of the external framebuffer
    xfb_height: u16,
    /// X starting point of first pixel to draw on VI
    vi_x_origin: u16,
    /// Y starting point of first pixel to draw on VI
    vi_y_origin: u16,
    /// Width of configured VI
    vi_width: u16,
    /// Height of configured VI
    vi_height: u16,
    xfb_mode: u32, // TODO: replace with enums
    field_rendering: u8,
    aa: bool,
    sample_pattern: [12][2]u8,
    vfilter: [7]u8,
};

// VIDEO_TYPES

// /*!
//  * \addtogroup vi_defines List of defines used for the VIDEO subsystem
//  * @{
//  */

/// Multiplier to get real pixel size in bytes
pub const DISPLAY_PIX_SZ = 2;

pub const ScanMode = enum(u32) {
    /// Video mode INTERLACED
    interlace = 0,
    /// Video mode NON INTERLACED
    non_interlace = 1,
    /// Video mode PROGRESSIVE. Special mode for higher quality
    progressive = 2,
};

pub const VideoStandard = enum(u32) {
    /// Video standard used in North America and Japan
    ntsc = 0,
    /// Video standard used in Europe
    pal = 1,
    /// Video standard, similar to NTSC, used in Brazil
    mpal = 2,
    /// Video standard, for debugging purpose, used in North America and Japan. Special decoder needed.
    debug = 3,
    /// Video standard, for debugging purpose, used in Europe. Special decoder needed.
    debug_pal = 4,
    /// RGB 60Hz, 480 lines mode (same timing and aspect ratio as NTSC) used in Europe
    eu_rgb60 = 5,
};

// #define VI_XFBMODE_SF      0
// #define VI_XFBMODE_DF      1

// \addtogroup vi_fielddef VIDEO field types
const InterlacedFields = enum(u32) {
    /// Lower field in DS mode
    below = 0,
    /// Upper field in DS mode
    above = 1,
};

// Maximum screen space
// #define VI_MAX_WIDTH_NTSC           720
// #define VI_MAX_HEIGHT_NTSC          480

// #define VI_MAX_WIDTH_PAL            720
// #define VI_MAX_HEIGHT_PAL           576

// #define VI_MAX_WIDTH_MPAL           720
// #define VI_MAX_HEIGHT_MPAL          480

// #define VI_MAX_WIDTH_EURGB60        VI_MAX_WIDTH_NTSC
// #define VI_MAX_HEIGHT_EURGB60       VI_MAX_HEIGHT_NTSC

// #define VI_MAX_WIDTH_DEBUG          VI_MAX_WIDTH_NTSC
// #define VI_MAX_HEIGHT_DEBUG         VI_MAX_HEIGHT_NTSC

// #define VIDEO_PadFramebufferWidth(width)     ((u16)(((u16)(width) + 15) & ~15))     /*!< macro to pad the width to a multiple of 16 */

// /*!
//  * @}
//  */

// #define VI_TVMODE(fmt, mode)   ( ((fmt) << 2) + (mode) )

// #define VI_TVMODE_NTSC_INT     VI_TVMODE(VI_NTSC,        VI_INTERLACE)
// #define VI_TVMODE_NTSC_DS     VI_TVMODE(VI_NTSC,        VI_NON_INTERLACE)
// #define VI_TVMODE_NTSC_PROG     VI_TVMODE(VI_NTSC,        VI_PROGRESSIVE)

// #define VI_TVMODE_PAL_INT     VI_TVMODE(VI_PAL,         VI_INTERLACE)
// #define VI_TVMODE_PAL_DS     VI_TVMODE(VI_PAL,         VI_NON_INTERLACE)
// #define VI_TVMODE_PAL_PROG     VI_TVMODE(VI_PAL,         VI_PROGRESSIVE)

// #define VI_TVMODE_EURGB60_INT   VI_TVMODE(VI_EURGB60,     VI_INTERLACE)
// #define VI_TVMODE_EURGB60_DS   VI_TVMODE(VI_EURGB60,     VI_NON_INTERLACE)
// #define VI_TVMODE_EURGB60_PROG   VI_TVMODE(VI_EURGB60,     VI_PROGRESSIVE)

// #define VI_TVMODE_MPAL_INT     VI_TVMODE(VI_MPAL,        VI_INTERLACE)
// #define VI_TVMODE_MPAL_DS     VI_TVMODE(VI_MPAL,        VI_NON_INTERLACE)
// #define VI_TVMODE_MPAL_PROG     VI_TVMODE(VI_MPAL,        VI_PROGRESSIVE)

// #define VI_TVMODE_DEBUG_INT     VI_TVMODE(VI_DEBUG,       VI_INTERLACE)
// #define VI_TVMODE_DEBUG_PROG        VI_TVMODE(VI_DEBUG,       VI_PROGRESSIVE)

// #define VI_TVMODE_DEBUG_PAL_INT   VI_TVMODE(VI_DEBUG_PAL,   VI_INTERLACE)
// #define VI_TVMODE_DEBUG_PAL_DS   VI_TVMODE(VI_DEBUG_PAL,   VI_NON_INTERLACE)

// /*!
//  * \addtogroup vi_defines List of defines used for the VIDEO subsystem
//  * @{
//  */

// /*!
//  * \addtogroup gxrmode_obj VIDEO render modes
//  * @{
//  */

// extern GXRModeObj TVNtsc240Ds;      /*!< Video and render mode configuration for 240 lines,singlefield NTSC mode */
// extern GXRModeObj TVNtsc240DsAa;     /*!< Video and render mode configuration for 240 lines,singlefield,antialiased NTSC mode */
// extern GXRModeObj TVNtsc240Int;      /*!< Video and render mode configuration for 240 lines,interlaced NTSC mode */
// extern GXRModeObj TVNtsc240IntAa;     /*!< Video and render mode configuration for 240 lines,interlaced,antialiased NTSC mode */
// extern GXRModeObj TVNtsc480Int;      /*!< Video and render mode configuration for 480 lines,interlaced NTSC mode */
// extern GXRModeObj TVNtsc480IntDf;     /*!< Video and render mode configuration for 480 lines,interlaced,doublefield NTSC mode */
// extern GXRModeObj TVNtsc480IntAa;     /*!< Video and render mode configuration for 480 lines,interlaced,doublefield,antialiased NTSC mode */
// extern GXRModeObj TVNtsc480Prog;     /*!< Video and render mode configuration for 480 lines,progressive,singlefield NTSC mode */
// extern GXRModeObj TVNtsc480ProgSoft;
// extern GXRModeObj TVNtsc480ProgAa;
// extern GXRModeObj TVMpal240Ds;
// extern GXRModeObj TVMpal240DsAa;
// extern GXRModeObj TVMpal240Int;
// extern GXRModeObj TVMpal240IntAa;
// extern GXRModeObj TVMpal480Int;
// extern GXRModeObj TVMpal480IntDf;     /*!< Video and render mode configuration for 480 lines,interlaced,doublefield,antialiased MPAL mode */
// extern GXRModeObj TVMpal480IntAa;
// extern GXRModeObj TVMpal480Prog;
// extern GXRModeObj TVMpal480ProgSoft;
// extern GXRModeObj TVMpal480ProgAa;
// extern GXRModeObj TVPal264Ds;      /*!< Video and render mode configuration for 264 lines,singlefield PAL mode */
// extern GXRModeObj TVPal264DsAa;      /*!< Video and render mode configuration for 264 lines,singlefield,antialiased PAL mode */
// extern GXRModeObj TVPal264Int;      /*!< Video and render mode configuration for 264 lines,interlaced PAL mode */
// extern GXRModeObj TVPal264IntAa;     /*!< Video and render mode configuration for 264 lines,interlaced,antialiased PAL mode */
// extern GXRModeObj TVPal528Int;      /*!< Video and render mode configuration for 528 lines,interlaced PAL mode */
// extern GXRModeObj TVPal528IntDf;     /*!< Video and render mode configuration for 528 lines,interlaced,doublefield PAL mode */
// extern GXRModeObj TVPal524IntAa;     /*!< Video and render mode configuration for 524 lines,interlaced,doublefield,antialiased PAL mode */
// extern GXRModeObj TVPal576IntDfScale;
// extern GXRModeObj TVPal528Prog;
// extern GXRModeObj TVPal528ProgSoft;
// extern GXRModeObj TVPal524ProgAa;
// extern GXRModeObj TVPal576ProgScale;
// extern GXRModeObj TVEurgb60Hz240Ds;
// extern GXRModeObj TVEurgb60Hz240DsAa;
// extern GXRModeObj TVEurgb60Hz240Int;
// extern GXRModeObj TVEurgb60Hz240IntAa;
// extern GXRModeObj TVEurgb60Hz480Int;
// extern GXRModeObj TVEurgb60Hz480IntDf;
// extern GXRModeObj TVEurgb60Hz480IntAa;
// extern GXRModeObj TVEurgb60Hz480Prog;
// extern GXRModeObj TVEurgb60Hz480ProgSoft;
// extern GXRModeObj TVEurgb60Hz480ProgAa;
// extern GXRModeObj TVRgb480Prog;             /*!< Video and render mode configuration for 480 lines,progressive,singlefield RGB mode */
// extern GXRModeObj TVRgb480ProgSoft;
// extern GXRModeObj TVRgb480ProgAa;

// VIDEO

// Function pointer typedef for the user's retrace callback
// `retraceCnt`: current retrace count
// typedef void (*VIRetraceCallback)(u32 retraceCnt);

// typedef void (*VIPositionCallback)(u32 posX,u32 posY);

// void* VIDEO_GetNextFramebuffer(void);
// void* VIDEO_GetCurrentFramebuffer(void);

/// Initializes the VIDEO subsystem. This call should be done in the early stages of your `main()`
pub const init = @extern(*const fn () callconv(.c) void, .{ .name = "VIDEO_Init" });

/// Flushes the shadow registers to the drivers video registers
pub const flush = @extern(*const fn () callconv(.c) void, .{ .name = "VIDEO_Flush" });

/// Blackouts the VIDEO interface. Takes flag to determine whether to blackout the VI or not.
pub const setBlack = @extern(*const fn (black: bool) callconv(.c) void, .{ .name = "VIDEO_SetBlack" });

// Gets the next field in DS mode.
// Returns \ref vi_fielddef "field"
// u32 VIDEO_GetNextField(void);

//  * \brief Get current video line
//  * \return linenumber
// u32 VIDEO_GetCurrentLine(void);

//  * \brief Get current configured TV mode
//  * \return \ref vi_standardtypedef "tvmode"
// u32 VIDEO_GetCurrentTvMode(void);

/// Configure the VI with the given render mode object. rmode is a pointer to the video/render mode "configuration".
pub const configure = @extern(*const fn (rmode: *RModeObj) callconv(.c) void, .{ .name = "VIDEO_Configure" });

pub const getFrameBufferSize = @extern(*const fn (rmode: *RModeObj) callconv(.c) u32, .{ .name = "VIDEO_GetFrameBufferSize" });

/// Clear the given framebuffer
/// `rmode`: pointer to a RModeObj, specifying the mode.
/// `fb`: pointer to the startaddress of the framebuffer to clear.
/// `color`: YUYUV value to use for clearing.
pub const clearFrameBuffer = @extern(*const fn (rmode: *RModeObj, fb: *align(32) void, color: u32) callconv(.c) void, .{ .name = "VIDEO_ClearFrameBuffer" });

/// Wait on the next vertical retrace
pub const waitVSync = @extern(*const fn () callconv(.c) void, .{ .name = "VIDEO_WaitVSync" });

/// Set the framebuffer for the next VI register update.
pub const setNextFramebuffer = @extern(*const fn (fb: *align(32) void) callconv(.c) void, .{ .name = "VIDEO_SetNextFramebuffer" });

/// Set the right framebuffer for the next VI register update. This is used for 3D Gloves for instance.
pub const setNextRightFramebuffer = @extern(*const fn (fb: *align(32) void) callconv(.c) void, .{ .name = "VIDEO_SetNextRightFramebuffer" });

// Sets the Pre-Retrace callback function. This function is called within the video interrupt handler before the VI
// registers will be updated.
// `callback`: pointer to the callback function which is called at pre-retrace.
// Returns old pre-retrace callback or NULL
// VIRetraceCallback VIDEO_SetPreRetraceCallback(VIRetraceCallback callback);

// Sets the Post-Retrace callback function. This function is called within the video interrupt handler after the VI registers are updated.
// `callback`: pointer to the callback function which is called at post-retrace.
// Returns old post-retrace callback or NULL
// VIRetraceCallback VIDEO_SetPostRetraceCallback(VIRetraceCallback callback);

/// Check for a component cable. This function returns 1 when a Component (YPbPr) cable is connected.
pub const haveComponentCable = @extern(*const fn () callconv(.c) u32, .{ .name = "VIDEO_HaveComponentCable" });

pub const getPreferredMode = @extern(*const fn (rmode: ?*RModeObj) callconv(.c) *RModeObj, .{ .name = "VIDEO_GetPreferredMode" });

/// Get video scan mode
pub const getVideoScanMode = @extern(*const fn () callconv(.c) ScanMode, .{ .name = "VIDEO_GetVideoScanMode" });
