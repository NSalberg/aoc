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
    var batteries = std.mem.tokenizeScalar(u8, input, '\n');

    var total: i64 = 0;
    var pair_buf = std.mem.zeroes([200]u8);
    while (batteries.next()) |batter_list| {
        var max1: u64 = 0;
        var idx: u32 = 0;
        for (batter_list[0..(batter_list.len - 1)], 0..) |volatage_str, i| {
            const v = volatage_str - '0';
            if (v > max1) {
                max1 = v;
                idx = @intCast(i);
            }
        }

        var max2: u64 = 0;
        for (batter_list[(idx + 1)..batter_list.len], (idx + 1)..) |volatage_str, i| {
            _ = i;
            const v = volatage_str - '0';
            if (v > max2) {
                max2 = v;
            }
        }
        const t = try std.fmt.bufPrint(&pair_buf, "{}{}", .{ max1, max2 });

        total += try std.fmt.parseInt(i64, t, 10);
    }
    std.debug.print("total: {}\n", .{total});
    return total;
}

test "p1" {
    try std.testing.expectEqual(98, try p1(std.testing.allocator, "987654321111111"));
    try std.testing.expectEqual(89, try p1(std.testing.allocator, "811111111111119"));
    try std.testing.expectEqual(78, try p1(std.testing.allocator, "234234234234278"));
    try std.testing.expectEqual(92, try p1(std.testing.allocator, "818181911112111"));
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
                // std.debug.print("pattern is invalid {s}\n", .{print});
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
}
