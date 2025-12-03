const std = @import("std");
const utils = @import("utils.zig");

pub fn part1(alloc: std.mem.Allocator, input_path: []const u8) !i64 {
    const cur_dir = std.fs.cwd();
    const file_contents = try cur_dir.readFileAlloc(alloc, input_path, std.math.maxInt(usize));
    const c = std.mem.trimRight(u8, file_contents, &std.ascii.whitespace);

    return try p1(alloc, c);
}

pub fn p1(alloc: std.mem.Allocator, input: []const u8) !i64 {
    _ = alloc;
    var id_pairs = std.mem.tokenizeScalar(u8, input, ',');

    var total: i64 = 0;
    var pair_buf = std.mem.zeroes([200]u8);
    while (id_pairs.next()) |pair| {
        var p = std.mem.tokenizeScalar(u8, pair, '-');
        const buf_1 = p.next().?;
        const buf_2 = p.next().?;

        const pair1 = try std.fmt.parseInt(u64, buf_1, 10);
        const pair2 = try std.fmt.parseInt(u64, buf_2, 10);

        blk: for (pair1..pair2 + 1) |i| {
            const print = try std.fmt.bufPrint(&pair_buf, "{}", .{i});
            // std.debug.print("{s}\n", .{print});

            if (@rem(print.len, 2) != 0) {
                continue;
            }
            const mid = @divFloor(print.len, 2);
            // std.debug.print("{} mid\n", .{mid});

            for (0..mid) |j| {
                if (print[j] != print[j + mid]) {
                    continue :blk;
                }
            }

            total += @intCast(i);
        }
    }
    // std.debug.print("total: {}\n", .{total});
    return total;
}

test "p1" {
    const input = "11-22,95-115,998-1012,1188511880-1188511890,222220-222224,1698522-1698528,446443-446449,38593856-38593862,565653-565659,824824821-824824827,2121212118-2121212124";
    try std.testing.expectEqual(33, try p1(std.testing.allocator, "11-22"));
    try std.testing.expectEqual(99, try p1(std.testing.allocator, "95-115"));
    try std.testing.expectEqual(1010, try p1(std.testing.allocator, "998-1012"));
    try std.testing.expectEqual(1188511885, try p1(std.testing.allocator, "1188511880-1188511890"));
    try std.testing.expectEqual(222222, try p1(std.testing.allocator, "222220-222224"));
    try std.testing.expectEqual(0, try p1(std.testing.allocator, "1698522-1698528"));
    try std.testing.expectEqual(1227775554, try p1(std.testing.allocator, input));
    // try std.testing.expectEqual(1, try p2(std.testing.allocator, "R68"));
    // try std.testing.expectEqual(1, try p2(std.testing.allocator, "L68"));
    // try std.testing.expectEqual(10, try p2(std.testing.allocator, "R1000"));
}

pub fn part2(alloc: std.mem.Allocator, input_path: []const u8) !i64 {
    const cur_dir = std.fs.cwd();
    const file_contents = try cur_dir.readFileAlloc(alloc, input_path, std.math.maxInt(usize));
    const c = std.mem.trimRight(u8, file_contents, &std.ascii.whitespace);

    return try p2(alloc, c);
}

pub fn p2(alloc: std.mem.Allocator, input: []const u8) !i64 {
    _ = alloc;
    var id_pairs = std.mem.tokenizeScalar(u8, input, ',');

    var total: i64 = 0;
    var pair_buf = std.mem.zeroes([200]u8);
    while (id_pairs.next()) |pair| {
        var p = std.mem.tokenizeScalar(u8, pair, '-');
        const buf_1 = p.next().?;
        const buf_2 = p.next().?;

        const pair1 = try std.fmt.parseInt(u64, buf_1, 10);
        const pair2 = try std.fmt.parseInt(u64, buf_2, 10);

        for (pair1..pair2 + 1) |i| {
            const print = try std.fmt.bufPrint(&pair_buf, "{}", .{i});
            // std.debug.print("{s}\n", .{print});

            const mid = @divFloor(print.len, 2);
            // std.debug.print("{} mid\n", .{mid});

            blk: for (1..(mid + 1)) |j| {
                // my window is 0..j - slide window across 'print'
                // std.debug.print("j: {}", .{j});
                var window_it = std.mem.window(u8, print, j, j);
                const pattern = window_it.first();
                // std.debug.print("{s}\n", .{pattern});
                while (window_it.next()) |window| {
                    // std.debug.print("pattern, window: {s} {s}\n", .{ pattern, window });
                    if (!std.mem.eql(u8, pattern, window)) {
                        continue :blk;
                    }
                }
                std.debug.print("pattern is invalid {s}\n", .{print});
                total += @intCast(i);
                break :blk;
            }
        }
    }
    // std.debug.print("total: {}\n", .{total});
    return total;
}

test "p2" {
    try std.testing.expectEqual(33, try p2(std.testing.allocator, "11-22"));
    try std.testing.expectEqual(210, try p2(std.testing.allocator, "95-115"));
    try std.testing.expectEqual(999 + 1010, try p2(std.testing.allocator, "998-1012"));
    try std.testing.expectEqual(1188511885, try p2(std.testing.allocator, "1188511880-1188511890"));
    try std.testing.expectEqual(222222, try p2(std.testing.allocator, "222220-222224"));
    try std.testing.expectEqual(0, try p2(std.testing.allocator, "1698522-1698528"));
    try std.testing.expectEqual(565656, try p2(std.testing.allocator, "565653-565659"));
    try std.testing.expectEqual(824824824, try p2(std.testing.allocator, "824824821-824824827"));
    try std.testing.expectEqual(2121212121, try p2(std.testing.allocator, "2121212118-2121212124"));
    const input = "11-22,95-115,998-1012,1188511880-1188511890,222220-222224,1698522-1698528,446443-446449,38593856-38593862,565653-565659,824824821-824824827,2121212118-2121212124";
    try std.testing.expectEqual(4174379265, try p2(std.testing.allocator, input));
    // try std.testing.expectEqual(1, try p2(std.testing.allocator, "R68"));
    // try std.testing.expectEqual(1, try p2(std.testing.allocator, "L68"));
    // try std.testing.expectEqual(10, try p2(std.testing.allocator, "R1000"));
}
