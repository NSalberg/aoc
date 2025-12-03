const std = @import("std");
const utils = @import("utils.zig");

pub fn part1(alloc: std.mem.Allocator, input_path: []const u8) !i64 {
    const cur_dir = std.fs.cwd();
    // var file = cur_dir.openFile(input_path, .{}) catch |err| {
    //     std.debug.print("Error: Could not open file '{s}': {}\n", .{ input_path, err });
    //     std.process.exit(1);
    // };
    // defer file.close();
    //
    // var read_buf: [8192]u8 = undefined;
    // var file_reader = file.reader(&read_buf);
    // const file_contents = try utils.readToSlice(alloc, &file_reader.interface);
    const file_contents = try cur_dir.readFileAlloc(alloc, input_path, std.math.maxInt(usize));

    var total: i64 = 0;
    var dial: i64 = 50;
    var lines = std.mem.tokenizeSequence(u8, file_contents, "\n");
    while (lines.next()) |line| {
        var mag = try std.fmt.parseInt(i64, line[1..], 10);
        if (line[0] == 'L') {
            mag *= -1;
        }
        dial = @mod(dial + mag, 100);
        if (dial == 0)
            total += 1;
    }
    return total;
}

pub fn part2(alloc: std.mem.Allocator, input_path: []const u8) !i64 {
    const cur_dir = std.fs.cwd();
    const file_contents = try cur_dir.readFileAlloc(alloc, input_path, std.math.maxInt(usize));
    return try p2(alloc, file_contents);
}

pub fn p2(alloc: std.mem.Allocator, input: []const u8) !i64 {
    _ = alloc;
    var total: i64 = 0;
    var dial: i64 = 50;
    var lines = std.mem.tokenizeSequence(u8, input, "\n");
    // std.debug.print("Test: {s}\n", .{input});
    while (lines.next()) |line| {
        var mag = try std.fmt.parseInt(i64, line[1..], 10);
        if (line[0] == 'L') {
            mag *= -1;
        }
        var cur_total: i64 = 0;

        const old_dial = dial;
        dial = @mod(dial + mag, 100);

        cur_total += @intCast(@abs(@divTrunc(mag, 100)));

        if (old_dial != 0 and dial == 0) {
            cur_total += 1;
        }

        // std.debug.print("{} {} {} ", .{ new_dial, dial, @rem(mag, 100) });
        if (dial != old_dial + @rem(mag, 100) and dial != 0 and old_dial != 0) {
            cur_total += 1;
        }

        // std.debug.print("rotation: {}, old_dial: {}, new_dial: {}, 0's: {}\n", .{ mag, old_dial, dial, cur_total });
        total += cur_total;
    }
    return total;
}

test "p2" {
    const input = "L68\nL30\nR48\nL5\nR60\nL55\nL1\nL99\nR14\nL82";
    try std.testing.expectEqual(1, try p2(std.testing.allocator, "R68"));
    try std.testing.expectEqual(1, try p2(std.testing.allocator, "L68"));
    try std.testing.expectEqual(10, try p2(std.testing.allocator, "R1000"));
    try std.testing.expectEqual(2, try p2(std.testing.allocator, "R50\nR100"));
    try std.testing.expectEqual(1, try p2(std.testing.allocator, "R50\nL50"));
    try std.testing.expectEqual(5, try p2(std.testing.allocator, "L50\nR400"));
    try std.testing.expectEqual(5, try p2(std.testing.allocator, "L50\nL400"));
    try std.testing.expectEqual(2, try p2(std.testing.allocator, "L50\nR101"));
    try std.testing.expectEqual(6, try p2(std.testing.allocator, input));
}
