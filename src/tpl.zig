const gx = @import("gx.zig");

// TODO: check naming convension
pub const TPLFile = extern struct {
    type: TPLFileKind,
    ntextures: i32,
    texdesc: ?*void,
    tpl_file: ?*void,

    pub const TPLFileKind = enum(u32) { disc = 0, memory = 1 };

    pub fn openFromFile(file_name: [*:0]const u8) TPLError!TPLFile {
        const cOpenTPLFromFile = @extern(*const fn (tdf: *TPLFile, file_name: ?[*:0]const u8) callconv(.c) i32, .{ .name = "TPL_OpenTPLFromFile" });
        var tdf: TPLFile = undefined;
        switch (cOpenTPLFromFile(&tdf, file_name)) {
            1 => return tdf,
            else => return TPLError,
        }
        return tdf;
    }
    pub fn openFromMemory(memory: []const u8) TPLError!TPLFile {
        const cOpenTPLFromMemory = @extern(*const fn (tdf: *TPLFile, memory: [*]const u8, len: u32) callconv(.c) i32, .{ .name = "TPL_OpenTPLFromMemory" });
        var tdf: TPLFile = undefined;
        switch (cOpenTPLFromMemory(&tdf, memory.ptr, memory.len)) {
            1 => return tdf,
            else => return TPLError,
        }
    }
    pub fn getTexture(tdf: *TPLFile, id: i32) TPLError!gx.TextureObject {
        const cGetTexture = @extern(*const fn (tdf: *TPLFile, id: i32, texObj: *gx.TextureObject) callconv(.c) i32, .{ .name = "TPL_GetTexture" });
        var texture: gx.TextureObject = undefined;
        switch (cGetTexture(tdf, id, &texture)) {
            0 => return texture,
            else => return TPLError,
        }
    }
    // TODO: figure out what it does and document
    pub fn getTextureCI(tdf: *TPLFile, id: i32, tlut_name: gx.tlut_name) TPLError!struct { gx.TextureObject, gx.TextureLookUpTableObject } {
        //s32 TPL_GetTextureCI(TPLFile *tdf, s32 id, GXTexObj *texObj, GXTlutObj *tlutObj, u8 tluts);
        const cGetTextureCI = @extern(*const fn (
            tdf: *TPLFile,
            id: i32,
            texObj: *gx.TextureObject,
            tlutObj: gx.TextureLookUpTableObject,
            tluts: u8,
        ) callconv(.c) i32, .{ .name = "TPL_GetTextureCI" });
        var texture: gx.TextureObject = undefined;
        var tlut_object: gx.TextureLookUpTableObject = undefined;
        switch (cGetTextureCI(tdf, id, &texture, &tlut_object, tlut_name)) {
            0 => return .{ texture, tlut_object },
            else => return TPLError,
        }
    }
    pub fn getTextureInfo(tdf: *TPLFile, id: i32) TPLError!struct { TPLFileKind, u16, u16 } {
        const cGetTextureInfo = @extern(*const fn (tdf: *TPLFile, id: i32, fmt: *TPLFileKind, width: *u16, height: *u16) callconv(.c) i32, .{ .name = "TPL_GetTextureInfo" });
        var fmt: TPLFileKind = undefined;
        var width: u16 = undefined;
        var height: u16 = undefined;
        switch (cGetTextureInfo(tdf, id, &fmt, &width, &height)) {
            0 => return .{ fmt, width, height },
            else => return TPLError,
        }
    }
    pub fn close(tdf: *TPLFile) void {
        const cClose = @extern(*const fn (tdf: *TPLFile) callconv(.c) void, .{ .name = "TPL_CloseTPLFile" });
        cClose(tdf);
    }
};

pub const TPLError = error.TPLError; // TODO: specialized errors
