// Core header which includes all subsequent subsystem headers

// #include "ogc/dsp.h"
// #include "ogc/aram.h"
// #include "ogc/arqueue.h" // ARAM queue management subsystem
// #include "ogc/arqmgr.h"
// #include "ogc/audio.h"
// #include "ogc/cache.h"
// #include "ogc/card.h" // Memory card subsystem
// #include "ogc/cast.h"
// #include "ogc/color.h"

/// Provides stdio integration for printing to the framebuffer as well as debug print functionality provided by stderr.
pub const console = @import("console.zig");

// #include "ogc/dvd.h"
pub const exi = @import("exi.zig");
/// gu/matrix subsystem
pub const gu = @import("gu.zig");
pub const gx = @import("gx.zig");
// #include "ogc/si.h"
// #include "ogc/irq.h"
// #include "ogc/lwp.h"
// #include "ogc/mutex.h"
// #include "ogc/message.h"
// #include "ogc/semaphore.h"
// #include "ogc/pad.h"
pub const tpl = @import("tpl.zig");
/// OS functions and initialization
pub const system = @import("system.zig");
/// Note: it also includes the `RModeObj` structure
pub const video = @import("video.zig"); // #include "ogc/video_types.h"
pub const usbgecko = @import("usbgecko.zig");
// #include "ogc/texconv.h"

// #if defined(HW_RVL)
pub const ipc = @import("ipc.zig");
//     #include "ogc/sha.h"
//     #include "ogc/aes.h"
//     #include "ogc/es.h"
//     #include "ogc/stm.h"
//     #include "ogc/ios.h"
//     #include "ogc/usb.h"
//     #include "ogc/isfs.h"
//     #include "ogc/conf.h"
//     #include "ogc/usbstorage.h"

//     #include "ogc/wiilaunch.h"
// #endif

//  * - \ref asndlib.h "ASND library"

// /*
//  * Error returns
//  */
// #define RNC_FILE_IS_NOT_RNC    -1
// #define RNC_HUF_DECODE_ERROR   -2
// #define RNC_FILE_SIZE_MISMATCH   -3
// #define RNC_PACKED_CRC_ERROR   -4
// #define RNC_UNPACKED_CRC_ERROR   -5

// #ifndef ATTRIBUTE_ALIGN
// # define ATTRIBUTE_ALIGN(v)    __attribute__((aligned(v)))
// #endif
// #ifndef ATTRIBUTE_PACKED
// # define ATTRIBUTE_PACKED    __attribute__((packed))
// #endif

// s32 depackrnc1_ulen(void *packed);
// s32 depackrnc1(void *packed,void *unpacked);

// void depackrnc2(void *packed,void *unpacked);

pub const wiiuse = @import("wiiuse.zig");
