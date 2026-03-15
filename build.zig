const std = @import("std");

pub fn build(b: *std.Build) void {
    _ = b.addModule("libogc_bindings", .{
        .root_source_file = b.path("src/root.zig"),
    });

    // const mod_tests = b.addTest(.{
    //     .root_module = mod,
    // });

    // const test_step = b.step("test", "Run tests");
    // const run_mod_tests = b.addRunArtifact(mod_tests);
    // test_step.dependOn(&run_mod_tests.step);
}
