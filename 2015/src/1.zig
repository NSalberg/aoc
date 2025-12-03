const std = @import("std");
const utils = @import("utils.zig");

pub fn part1(alloc: std.mem.Allocator, input_path: []const u8) !i64 {
    const cur_dir = std.fs.cwd();
    var file = cur_dir.openFile(input_path, .{}) catch |err| {
        std.debug.print("Error: Could not open file '{s}': {}\n", .{ input_path, err });
        std.process.exit(1);
    };
    defer file.close();

    var read_buf: [8192]u8 = undefined;
    var file_reader = file.reader(&read_buf);
    const file_contents = try utils.readToSlice(alloc, &file_reader.interface);

    var total: i64 = 0;
    for (file_contents) |char| {
        if (char == '(') {
            total += 1;
        } else if (char == ')') {
            total -= 1;
        }
    }
    return total;
}

pub fn part2(alloc: std.mem.Allocator, input_path: []const u8) !i64 {
    const cur_dir = std.fs.cwd();
    var file = cur_dir.openFile(input_path, .{}) catch |err| {
        std.debug.print("Error: Could not open file '{s}': {}\n", .{ input_path, err });
        std.process.exit(1);
    };
    defer file.close();

    var read_buf: [8192]u8 = undefined;
    var file_reader = file.reader(&read_buf);
    const file_contents = try utils.readToSlice(alloc, &file_reader.interface);

    var total: i64 = 0;
    for (file_contents, 1..) |char, i| {
        if (char == '(') {
            total += 1;
        } else if (char == ')') {
            total -= 1;
        }

        if (total == -1) {
            return @intCast(i);
        }
    }
    return error.BasementNotFound;
}
