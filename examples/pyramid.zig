const std = @import("std");
const ogc = @import("libogc");

const alloc = ogc.system.allocator;
const DEFAULT_FIFO_SIZE = 256 * 1024;

pub export fn main() callconv(.c) !i32 {
    mainWithErrors() catch |err| std.debug.panic("app.run() retruned an error \"{s}\"", .{@errorName(err)});
    return 0;
}

fn mainWithErrors() !void {
    ogc.video.init();
    _ = ogc.wiiuse.init();
    const rmode = ogc.video.getPreferredMode(null);
    const frame_buffers: [2]*align(32) void = .{
        ogc.system.mem_k0_to_k1(*align(32) void, ogc.system.allocateFramebuffer(rmode).?),
        ogc.system.mem_k0_to_k1(*align(32) void, ogc.system.allocateFramebuffer(rmode).?),
    };
    ogc.video.configure(rmode);
    ogc.video.setNextFramebuffer(frame_buffers[0]);
    ogc.video.setBlack(false);
    ogc.video.flush();
    ogc.video.waitVSync();
    if (rmode.vi_tv_mode == .non_interlace) ogc.video.waitVSync();
    const gp_fifo = try ogc.system.allocator.alignedAlloc(u8, .@"32", DEFAULT_FIFO_SIZE);
    _ = ogc.gx.init(gp_fifo);

    ogc.gx.setCopyClear(&.{ .r = 0, .g = 0, .b = 0 }, 0x00ffffff);
    ogc.gx.setViewport(0, 0, @floatFromInt(rmode.fb_width), @floatFromInt(rmode.efb_height), 0, 1);
    const yscale = ogc.gx.getYScaleFactor(rmode.efb_height, rmode.xfb_height);
    const xfb_height = ogc.gx.setDispCopyYScale(yscale);
    ogc.gx.setScissor(0, 0, rmode.fb_width, rmode.efb_height);
    ogc.gx.setDispCopySrc(0, 0, rmode.fb_width, rmode.efb_height);
    ogc.gx.setDispCopyDst(rmode.fb_width, @intCast(xfb_height));
    ogc.gx.setCopyFilter(rmode.aa, &rmode.sample_pattern, true, &rmode.vfilter);
    ogc.gx.setFieldMode(rmode.field_rendering, (rmode.vi_height == 2 * rmode.xfb_height));

    ogc.gx.setCullMode(.none);
    ogc.gx.copyDisp(frame_buffers[0], true);
    ogc.gx.setDispCopyGamma(.@"1.0");

    var app = try App.init(rmode);

    var fb: u32 = 0;
    while (true) {
        _ = ogc.wiiuse.scanPads();
        if (ogc.wiiuse.buttonsDown(.wiimote0).home) std.c.exit(0);
        try app.update();
        try app.draw();
        ogc.gx.drawDone();
        fb ^= 1;
        ogc.gx.setZMode(true, .@"<=", true);
        ogc.gx.setColorUpdate(true);
        ogc.gx.copyDisp(frame_buffers[fb], true);
        ogc.video.setNextFramebuffer(frame_buffers[fb]);
        ogc.video.flush();
        ogc.video.waitVSync();
    }
}

const App = struct {
    view: ogc.gu.Matrix3x4,
    rmode: *ogc.video.RModeObj,

    rotation: f32 = 0,

    pub fn init(rmode: *ogc.video.RModeObj) !App {
        ogc.gx.clearVertexDescriptor();
        ogc.gx.setVertexDescriptor(.position, .direct);
        ogc.gx.setVertexDescriptor(.color0, .direct);
        ogc.gx.setVertexAttributeFormat(.format0, .position, .{ .position = .xyz }, .{ .number = .f32 }, 0);
        ogc.gx.setVertexAttributeFormat(.format0, .color0, .{ .color = .rgb }, .{ .color = .rgb8 }, 0);

        ogc.gx.setNumChans(1);
        ogc.gx.setNumTexGens(0);
        ogc.gx.setTevOrder(.stage0, .texture_coordinate_null, .{ .slot = .texture_map_null }, .color0a0);
        ogc.gx.setTevOp(.stage0, .pass_color);

        const view = ogc.gu.lookAt(&.ZERO, &.UP, &.{ .x = 0, .y = 0, .z = -1 });

        const w: f32 = @floatFromInt(rmode.vi_width);
        const h: f32 = @floatFromInt(rmode.vi_height);
        ogc.gx.loadProjectionMtx(&ogc.gu.perspective(45, w / h, 0.1, 300), .perspective);
        return .{ .view = view, .rmode = rmode };
    }

    pub fn update(self: *App) !void {
        self.rotation += 1;
    }

    pub fn draw(self: *App) !void {
        ogc.gx.setViewport(0, 0, @floatFromInt(self.rmode.fb_width), @floatFromInt(self.rmode.efb_height), 0, 1);

        var model: ogc.gu.Matrix3x4 = .{};
        var modelview: ogc.gu.Matrix3x4 = .{};
        var axis: ogc.gu.Vector = .{ .x = 0, .y = 1, .z = 0 };
        model.rotAxisDeg(&axis, self.rotation);
        model = model.transApply(0, 0, -6);
        modelview = self.view.concat(&model);
        ogc.gx.loadPosMtxImm(&modelview, .position_matrix0);

        ogc.gx.begin(.trianglefan, .format0, 6);
        {
            ogc.gx.position3f32(0, 1, 0);
            ogc.gx.color3f32(1, 0, 0);

            ogc.gx.position3f32(1, -1, 1);
            ogc.gx.color3f32(0, 1, 0);

            ogc.gx.position3f32(-1, -1, 1);
            ogc.gx.color3f32(0, 0, 1);

            ogc.gx.position3f32(-1, -1, -1);
            ogc.gx.color3f32(0, 1, 0);

            ogc.gx.position3f32(1, -1, -1);
            ogc.gx.color3f32(0, 0, 1);

            ogc.gx.position3f32(1, -1, 1);
            ogc.gx.color3f32(0, 1, 0);
        }
        ogc.gx.end();
    }
};
