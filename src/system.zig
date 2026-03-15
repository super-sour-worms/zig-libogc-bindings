// Based on system.h (OS functions and initialization)

// #include <stdarg.h>

// #include <gcutil.h>
// #include <time.h>
// #include <ogc/lwp_queue.h>

const std = @import("std");
const video = @import("video.zig");

pub const BASE_CACHED: *void = @ptrFromInt(0x80000000);
pub const BASE_UNCACHED: *void = @ptrFromInt(0xC0000000);

// #define SYS_WD_NULL        0xffffffff

pub const ResetTypes = enum(u32) {
    /// Reboot the gamecube, force, if necessary, to boot the IPL menu. Cold reset is issued.
    restart = 0,
    /// Restart the application. Kind of softreset.
    hotreset = 1,
    /// Shutdown the thread system, card management system etc. Leave current thread running and return to caller.
    shutdown = 2,

    /// Directly load the Wii Channels menu, without actually cold-resetting the system.
    returntomenu = 3,
    /// Powers off the Wii, automatically choosing Standby or Idle mode depending on the user's configuration.
    poweroff = 4,
    /// Powers off the Wii to standby (red LED, WC24 off) mode.
    poweroff_standby = 5,
    /// Powers off the Wii to idle (yellow LED, WC24 on) mode.
    poweroff_idle = 6,
};

//  * \addtogroup sys_mprotchans OS memory protection channels
// #define SYS_PROTECTCHAN0      0     /*!< OS memory protection channel 0 */
// #define SYS_PROTECTCHAN1      1     /*!< OS memory protection channel 1 */
// #define SYS_PROTECTCHAN2      2     /*!< OS memory protection channel 2 */
// #define SYS_PROTECTCHAN3      3     /*!< OS memory protection channel 2 */
// #define SYS_PROTECTCHANMAX      4     /*!< _Termination */

// /*!
//  * \addtogroup sys_mprotmodes OS memory protection modes
//  * @{
//  */

// #define SYS_PROTECTNONE       0x00000000    /*!< Read and write operations on protected region is granted */
// #define SYS_PROTECTREAD       0x00000001    /*!< Read from protected region is permitted */
// #define SYS_PROTECTWRITE      0x00000002    /*!< Write to protected region is permitted */
// #define SYS_PROTECTRDWR       (SYS_PROTECTREAD|SYS_PROTECTWRITE)  /*!< Read and write operations on protected region is permitted */

// \sram language flags
const Language = enum(u8) {
    english = 0,
    german = 1,
    french = 2,
    spanish = 3,
    italian = 4,
    dutch = 5,
};

//  * \sram video flags
// #define SYS_VIDEO_NTSC       0
// #define SYS_VIDEO_PAL       1
// #define SYS_VIDEO_MPAL       2

//  * \sram audio flags
// #define SYS_SOUND_MONO       0
// #define SYS_SOUND_STEREO      1

// /*!
//  *@}
//  */

// #define SYS_FONTSIZE_ANSI      (288 + 131072)
// #define SYS_FONTSIZE_SJIS      (3840 + 1179648)

/// Cast virtual address to physical address, e.g. 0x8xxxxxxx -> 0x0xxxxxxx
pub fn mem_virtual_to_physical(comptime T: type, x: T) T {
    return x & ~BASE_UNCACHED;
}

/// Cast physical address to cached virtual address, e.g. 0x0xxxxxxx -> 0x8xxxxxxx
pub fn mem_physical_to_k0(comptime T: type, x: T) T {
    return x +% BASE_CACHED;
}
/// Cast physical address to uncached virtual address, e.g. 0x0xxxxxxx -> 0xCxxxxxxx
pub fn mem_physical_to_k1(comptime T: type, x: T) T {
    return x +% BASE_UNCACHED;
}

/// Cast physical address to cached virtual address, e.g. 0x0xxxxxxx -> 0x8xxxxxxx
pub fn mem_k0_to_physical(comptime T: type, x: T) T {
    return x -% BASE_CACHED;
}
/// Cast physical address to uncached virtual address, e.g. 0x0xxxxxxx -> 0xCxxxxxxx
pub fn mem_k1_to_physical(comptime T: type, x: T) T {
    return x -% BASE_UNCACHED;
}

const UNCACHED_CACHED_DIFF = @intFromPtr(BASE_UNCACHED) - @intFromPtr(BASE_CACHED);
/// Cast cached virtual address to uncached virtual address, e.g. 0x8xxxxxxx -> 0xCxxxxxxx
pub fn mem_k0_to_k1(comptime T: type, x: T) T {
    return @ptrFromInt(@intFromPtr(x) +% UNCACHED_CACHED_DIFF);
}
/// Cast uncached virtual address to cached virtual address, e.g. 0xCxxxxxxx -> 0x8xxxxxxx
pub fn mem_k1_to_k0(comptime T: type, x: T) T {
    return @ptrFromInt(@intFromPtr(x) -% UNCACHED_CACHED_DIFF);
}

// #define SYS_GetArenaLo       SYS_GetArena1Lo
// #define SYS_SetArenaLo       SYS_SetArena1Lo
// #define SYS_GetArenaHi       SYS_GetArena1Hi
// #define SYS_SetArenaHi       SYS_SetArena1Hi
// #define SYS_GetArenaSize      SYS_GetArena1Size

//  * \brief handle typedef for the alarm context
// typedef u32 syswd_t;

//  * \brief holds the stored configuration value from the system SRAM area
//  * \param checksum holds the block checksum.
//  * \param checksum_in holds the inverse block checksum
//  * \param ead0 unknown attribute
//  * \param ead1 unknown attribute
//  * \param counter_bias bias value for the realtime clock
//  * \param display_offsetH pixel offset for the VI
//  * \param ntd mostly unknown attribute
//  * \param lang language of system
//  * \param flags device and operations flag
// typedef struct _syssram syssram;

// struct _syssram {
//   u16 checksum;
//   u16 checksum_inv;
//   u32 ead0;
//   u32 ead1;
//   u32 counter_bias;
//   s8 display_offsetH;
//   u8 ntd;
//   u8 lang;
//   u8 flags;
// };

//  * \brief holds the stored configuration value from the extended SRAM area
//  * \param flash_id[2][12] 96bit memorycard unlock flash ID
//  * \param wirelessKbd_id Device ID of last connected wireless keyboard
//  * \param wirelessPad_id[4] 16bit device ID of last connected pad.
//  * \param dvderr_code last non-recoverable error from DVD interface
//  * \param __padding0 padding
//  * \param flashID_chksum[2] 8bit checksum of unlock flash ID
//  * \param gbs Game Boy Player Start-Up Disc settings
//  * \param __padding1 padding
// typedef struct _syssramex syssramex;

// struct _syssramex {
//   u8 flash_id[2][12];
//   u32 wirelessKbd_id;
//   u16 wirelessPad_id[4];
//   u8 dvderr_code;
//   u8 __padding0;
//   u8 flashID_chksum[2];
//   u16 gbs;
//   u16 __padding1;
// } ATTRIBUTE_PACKED;

// typedef void (*alarmcallback)(syswd_t alarm,void *cb_arg);

// typedef struct _sys_fontheader sys_fontheader;

// struct _sys_fontheader {
//   u16 font_type;
//   u16 first_char;
//   u16 last_char;
//   u16 inval_char;
//   u16 asc;
//   u16 desc;
//   u16 width;
//   u16 leading;
//     u16 cell_width;
//     u16 cell_height;
//     u32 sheet_size;
//     u16 sheet_format;
//     u16 sheet_column;
//     u16 sheet_row;
//     u16 sheet_width;
//     u16 sheet_height;
//     u16 width_table;
//     u32 sheet_image;
//     u32 sheet_fullsize;
//     u8  c0;
//     u8  c1;
//     u8  c2;
//     u8  c3;
// } ATTRIBUTE_PACKED;

// typedef void (*resetcallback)(u32 irq, void* ctx);
// typedef void (*powercallback)(void);
// typedef s32 (*resetfunction)(s32 final);
// typedef struct _sys_resetinfo sys_resetinfo;

// struct _sys_resetinfo {
//   lwp_node node;
//   resetfunction func;
//   u32 prio;
// };

/// Allocate cacheline aligned memory for the external frame buffer based on the `rendermode` object.
/// `rmode` is a pointer to the video/render mode configuration
/// Returns a pointer to the frame buffer's start address.
/// NOTE: Address returned is aligned to a 32byte boundery!
pub const allocateFramebuffer = @extern(*const fn (rmode: *video.RModeObj) callconv(.c) ?*align(32) void, .{ .name = "SYS_AllocateFramebuffer" });

// void SYS_ProtectRange(u32 chan,void *addr,u32 bytes,u32 cntrl);
// void SYS_StartPMC(u32 mcr0val,u32 mcr1val);
// void SYS_DumpPMC(void);
// void SYS_StopPMC(void);
// void SYS_ResetPMC(void);

// \brief Create/initialize sysalarm structure
// \param[in] thealarm pointer to the handle to store the created alarm context identifier
//
// \return 0 on success, non-zero on error
// s32 SYS_CreateAlarm(syswd_t *thealarm);

// \brief Set the alarm parameters for a one-shot alarm, add to the list of alarms and start.
// \param[in] thealarm identifier to the alarm context to be initialize for a one-shot alarm
// \param[in] tp pointer to timespec structure holding the time to fire the alarm
// \param[in] cb pointer to callback which is called when the alarm fires.
//
// \return 0 on success, non-zero on error
// s32 SYS_SetAlarm(syswd_t thealarm,const struct timespec *tp,alarmcallback cb,void *cbarg);

// \brief Set the alarm parameters for a periodioc alarm, add to the list of alarms and start. The alarm and interval persists as long as SYS_CancelAlarm() isn't called.
// \param[in] thealarm identifier to the alarm context to be initialized for a periodic alarm
// \param[in] tp_start pointer to timespec structure holding the time to fire the alarm for first time
// \param[in] tp_period pointer to timespec structure holding the interval for all following alarm triggers.
// \param[in] cb pointer to callback which is called when the alarm fires.
//
// \return 0 on success, non-zero on error
// s32 SYS_SetPeriodicAlarm(syswd_t thealarm,const struct timespec *tp_start,const struct timespec *tp_period,alarmcallback cb,void *cbarg);

// \brief Remove the given alarm context from the list of contexts and destroy it
// \param[in] thealarm identifier to the alarm context to be removed and destroyed
//
// \return 0 on success, non-zero on error
// s32 SYS_RemoveAlarm(syswd_t thealarm);

// \brief Cancel the alarm, but do not remove from the list of contexts.
// \param[in] thealarm identifier to the alarm context to be cancelled
//
// \return 0 on success, non-zero on error
// s32 SYS_CancelAlarm(syswd_t thealarm);

// void SYS_STDIO_Report(bool use_stdout);
// \brief redirect stderr to Dolphin OSReport uart
// \param[in] use_stdout also redirect stdout for use of printf
pub const stdioReport = @extern(*const fn (use_stdout: bool) callconv(.c) void, .{ .name = "SYS_STDIO_Report" });

// \brief write formatted string to Dolphin OSReport uart
// void SYS_Report (char const *const fmt_, ...);

// u32 SYS_GetCounterBias(void);
// void SYS_SetCounterBias(u32 bias);
// s8 SYS_GetDisplayOffsetH(void);
// void SYS_SetDisplayOffsetH(s8 offset);
// u8 SYS_GetEuRGB60(void);
// void SYS_SetEuRGB60(u8 enable);
// u8 SYS_GetLanguage(void);
// void SYS_SetLanguage(u8 lang);
// u8 SYS_GetProgressiveScan(void);
// void SYS_SetProgressiveScan(u8 enable);
// u8 SYS_GetSoundMode(void);
// void SYS_SetSoundMode(u8 mode);
// u8 SYS_GetVideoMode(void);
// void SYS_SetVideoMode(u8 mode);
// u16 SYS_GetWirelessID(u32 chan);
// void SYS_SetWirelessID(u32 chan,u16 id);
// u16 SYS_GetGBSMode(void);
// void SYS_SetGBSMode(u16 mode);
// u32 SYS_GetFontEncoding(void);
// u32 SYS_InitFont(sys_fontheader *font_data);
// void SYS_GetFontTexture(s32 c,void **image,s32 *xpos,s32 *ypos,s32 *width);
// void SYS_GetFontTexel(s32 c,void *image,s32 pos,s32 stride,s32 *width);
// void SYS_ResetSystem(s32 reset,u32 reset_code,s32 force_menu);
pub const resetSystem = @extern(*const fn (reset: ResetTypes, reset_code: u32, force_menu: bool) callconv(.c) void, .{ .name = "SYS_ResetSystem" });
// void SYS_RegisterResetFunc(sys_resetinfo *info);
// void SYS_UnregisterResetFunc(sys_resetinfo *info);
// void SYS_SwitchFiber(u32 arg0,u32 arg1,u32 arg2,u32 arg3,u32 pc,u32 newsp);

// void* SYS_GetArena1Lo(void);
// void SYS_SetArena1Lo(void *newLo);
// void* SYS_GetArena1Hi(void);
// void SYS_SetArena1Hi(void *newHi);
// u32 SYS_GetArena1Size(void);

// resetcallback SYS_SetResetCallback(resetcallback cb);

// u32 SYS_ResetButtonDown(void);

// #if defined(HW_RVL)
//     u32 SYS_GetHollywoodRevision(void);
//     void* SYS_GetArena2Lo(void);
//     void SYS_SetArena2Lo(void *newLo);
//     void* SYS_GetArena2Hi(void);
//     void SYS_SetArena2Hi(void *newHi);
//     u32 SYS_GetArena2Size(void);
//     powercallback SYS_SetPowerCallback(powercallback cb);
//     void SYS_DoPowerCB(void);
// #endif

// /* \fn u64 SYS_Time(void)
// \brief Returns the current time in ticks since 2000 (proper Dolphin/Wii time)
// \return ticks since 2000
// */
// u64 SYS_Time(void);

// /*! @brief Printing callback used by @ref dietPrint.
//   @note The incoming @p buf may be NULL, in which case the callback is
//   expected to output the number of space characters given by @p size.
// */
// typedef void (*DietPrintFn)(const char* buf, size_t size);

// /*! @brief Sets @p fn as the current printing callback.
//   @warning This function changes global state, and as such is not thread safe.
// */
// static inline void dietPrintSetFunc(DietPrintFn fn)
// {
//   extern DietPrintFn g_dietPrintFn;
//   g_dietPrintFn = fn;
// }

// //! @brief Prints the specified formatted text (works like vprintf).
// void dietPrintV(const char* fmt, va_list va) __attribute__((format(printf, 1, 0)));

// //! @brief Prints the specified formatted text (works like printf).
// void kprintf(const char *str, ...) __attribute__((format(printf, 1, 2)));

pub const allocator = std.heap.c_allocator;
