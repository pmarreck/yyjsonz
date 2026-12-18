const std = @import("std");

pub fn build(b: *std.Build) void {
    const lib = b.addLibrary(.{
        .name = "yyjson",
        .linkage = .static,
        .root_module = b.createModule(.{
            .target = b.standardTargetOptions(.{}),
            .optimize = b.standardOptimizeOption(.{}),
            .link_libc = true,
            .pic = true,
        }),
    });
    lib.root_module.addCSourceFile(.{ .file = b.path("src/yyjson.c") });
    lib.installHeader(b.path("src/yyjson.h"), "yyjson.h");
    b.installArtifact(lib);
}
