// Based on file audio.h (AUDIO subsystem)

const std = @import("std");

/// AI (Audio Interface) streaming states
pub const StreamState = enum(u32) {
    /// Stop streaming audio playback
    stop = 0,
    /// Start streaming audio playback
    start = 1,
};

/// AI (Audio Interface) sampling rates
pub const SampleRate = enum(u32) {
    /// AI sampling rate at 32kHz
    @"32khz" = 0,
    /// AI sampling rate at 48kHz
    @"48khz" = 1,
};

// typedef void (*AIDCallback)(void);
/// function type for the user's Audio DMA interrupt callback
const DMACallback = fn () callconv(.c) void;

// typedef void (*AISCallback)(u32 smp_cnt);
/// Function type for the user's Audio Streaming interrupt callback
/// `sample_count`: AI sample count
const StreamingCallback = fn (sample_count: u32) callconv(.c) void;

// TODO: better docs
// AISCallback AUDIO_RegisterStreamCallback(AISCallback callback);
/// Register a user callback function for the AUDIO streaming interface
/// Returns a pointer to the old callback function or `null` respectively
/// `callback`: pointer to the function which to call when AIS interrupt has triggered
pub const registerStreamCallback = @extern(*const fn (callback: ?*const StreamingCallback) callconv(.c) ?*const StreamingCallback, .{ .name = "AUDIO_RegisterStreamCallback" });

// void AUDIO_Init(u8 *stack);
/// Initializes the AUDIO subsystem
/// `stack`: Pointer to a memory area to work as stack when calling the callbacks. May be null.
pub const init = @extern(*const fn (stack: ?[*]u8) callconv(.c) void, .{ .name = "AUDIO_Init" }); // TODO: more precise arg type

// void AUDIO_SetStreamVolLeft(u8 vol);
/// Sets streaming volume on the left channel
/// 0 <= volume <= 255
pub const setStreamVolLeft = @extern(*const fn (volume: u8) callconv(.c) void, .{ .name = "AUDIO_SetStreamVolLeft" });

// u8 AUDIO_GetStreamVolLeft(void);
/// Gets streaming volume on the left channel
/// 0 <= volume <= 255
pub const getStreamVolLeft = @extern(*const fn () callconv(.c) u8, .{ .name = "AUDIO_GetStreamVolLeft" });

// void AUDIO_SetStreamVolRight(u8 vol);
/// Sets streaming volume on the right channel
/// 0 <= volume <= 255
pub const setStreamVolRight = @extern(*const fn (volume: u8) callconv(.c) void, .{ .name = "AUDIO_SetStreamVolRight" });

// u8 AUDIO_GetStreamVolRight(void);
/// Gets streaming volume on the right channel
/// 0 <= volume <= 255
pub const getStreamVolRight = @extern(*const fn () callconv(.c) u8, .{ .name = "AUDIO_GetStreamVolRight" });

// void AUDIO_SetStreamSampleRate(u32 rate);
/// Sets streaming sample rate
pub const setStreamSampleRate = @extern(*const fn (rate: SampleRate) callconv(.c) void, .{ .name = "AUDIO_SetStreamSampleRate" });

// u32 AUDIO_GetStreamSampleRate(void);
/// Returns streaming sample rate
pub const getStreamSampleRate = @extern(*const fn () callconv(.c) SampleRate, .{ .name = "AUDIO_GetStreamSampleRate" });

// AIDCallback AUDIO_RegisterDMACallback(AIDCallback callback);
/// Register a user callback function for the audio DMA interface. This callback will be called whenever the audio DMA
/// requests new data.
/// Returns a pointer to old callback function or `null` respectively.
/// `callback`: pointer to the function which to call when AID interrupt has triggered.
/// Note: Internally the DMA buffers are double buffered.
pub const registerDMACallback = @extern(*const fn (callback: ?*const DMACallback) callconv(.c) ?*const DMACallback, .{ .name = "AUDIO_RegisterDMACallback" });

// void AUDIO_InitDMA(u32 startaddr,u32 len);
/// Initializes an audio DMA transfer
/// `buffer`: Start address of the memory region to load into the audio DMA. Size must be a multiple of 32
pub inline fn initDMA(buffer: []align(32) u8) void {
    const cInitDMA = @extern(*const fn (startaddr: [*]align(32) u8, len: u32) callconv(.c) void, .{ .name = "AUDIO_InitDMA" });
    std.debug.assert(buffer.len % 32 == 0);
    cInitDMA(buffer.ptr, buffer.len);
}

//  * \brief Get the audio DMA flag
//  * \return state of the current DMA operation.
// u16 AUDIO_GetDMAEnableFlag(void);

// void AUDIO_StartDMA(void);
/// Start the audio DMA operation.
/// Starts to transfer the data from main memory to the audio interface thru DMA.
/// This call should follow the call to `AUDIO_InitDMA()` which is used to initialize DMA transfers.
pub const startDMA = @extern(*const fn () callconv(.c) void, .{ .name = "AUDIO_StartDMA" });

// void AUDIO_StopDMA(void);
/// Stop the previously started audio DMA operation.
pub const stopDMA = @extern(*const fn () callconv(.c) void, .{ .name = "AUDIO_StopDMA" });

// u32 AUDIO_GetDMABytesLeft(void);
/// Returns count of bytes left to play, from the audio DMA interface.
pub const getDMABytesLeft = @extern(*const fn () callconv(.c) u32, .{ .name = "AUDIO_GetDMABytesLeft" });

// u32 AUDIO_GetDMALength(void);
/// Returns length of the DMA transfer configured into the audio DMA interface.
pub const getDMALength = @extern(*const fn () callconv(.c) u32, .{ .name = "AUDIO_GetDMALength" });

// u32 AUDIO_GetDMAStartAddr(void);
// TODO: replace u32 with pointer
/// Returns start address of the main memory loaded into the audio DMA interface.
pub const getDMAStartAddr = @extern(*const fn () callconv(.c) u32, .{ .name = "AUDIO_GetDMAStartAddr" });

// void AUDIO_SetStreamTrigger(u32 cnt);
/// Sets the count of samples when to trigger the audio stream
pub const AUDIO_SetStreamTrigger = @extern(*const fn (count: u32) callconv(.c) void, .{ .name = "AUDIO_SetStreamTrigger" });

// void AUDIO_ResetStreamSampleCnt(void);
/// Resets the stream sample count register
pub const resetStreamSampleCnt = @extern(*const fn () callconv(.c) void, .{ .name = "AUDIO_ResetStreamSampleCnt" });

// void AUDIO_SetDSPSampleRate(u8 rate);
/// Sets the sampling rate for the DSP interface
pub const setDSPSampleRate = @extern(*const fn (rate: SampleRate) callconv(.c) void, .{ .name = "AUDIO_SetDSPSampleRate" });

// u32 AUDIO_GetDSPSampleRate(void);
/// Returns the sampling rate for the DSP interface
pub const getDSPSampleRate = @extern(*const fn () callconv(.c) SampleRate, .{ .name = "AUDIO_GetDSPSampleRate" });

// void AUDIO_SetStreamPlayState(u32 state);
/// Sets the play state for the streaming audio interface
pub const setStreamPlayState = @extern(*const fn (state: StreamState) callconv(.c) void, .{ .name = "AUDIO_SetStreamPlayState" });

// u32 AUDIO_GetStreamPlayState(void);
/// Returns the play state from the streaming audio interface
pub const getStreamPlayState = @extern(*const fn () callconv(.c) StreamState, .{ .name = "AUDIO_GetStreamPlayState" });
