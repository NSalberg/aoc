const input = "bgvyzdsv";
const std = @import("std");
const crypto = std.crypto;
const utils = @import("utils.zig");

pub fn part1(alloc: std.mem.Allocator, input_path: []const u8) !i64 {
    _ = alloc;
    _ = input_path;
    return try findHash(true);
}

pub fn part2(alloc: std.mem.Allocator, input_path: []const u8) !i64 {
    _ = alloc;
    _ = input_path;
    return try findHash(false);
}

fn findHash(is_p1: bool) !i64 {
    var out = std.mem.zeroes([16]u8);
    var s: [128]u8 = undefined;

    for (0..10000000) |i| {
        const new_s = try std.fmt.bufPrint(&s, input ++ "{}", .{i});
        std.crypto.hash.Md5.hash(new_s, &out, .{});

        if (is_p1) {
            if (out[0] == 0 and out[1] == 0 and out[2] & 0xF0 == 0) {
                // std.debug.print("{s}\n", .{s});
                // std.debug.print("out: {x}\n", .{out});
                return @intCast(i);
            }
        } else {
            if (out[0] == 0 and out[1] == 0 and out[2] & 0xFF == 0) {
                // std.debug.print("{s}\n", .{s});
                // std.debug.print("out: {x}\n", .{out});
                return @intCast(i);
            }
        }
    }
    return 0;
}
