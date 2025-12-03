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
    var line_it = std.mem.splitScalar(u8, file_contents, '\n');
    while (line_it.next()) |line| {
        const line_trimmed = std.mem.trim(u8, line, &std.ascii.whitespace);
        if (line_trimmed.len == 0) {
            break;
        }
        total += @intCast(try evalLineP1(line_trimmed));
    }

    return total;
}

fn evalLineP1(line: []const u8) !u64 {
    var surface_area: u64 = 0;

    var dim_it = std.mem.splitScalar(u8, line, 'x');

    const x = try std.fmt.parseInt(u64, dim_it.next().?, 10);
    const y = try std.fmt.parseInt(u64, dim_it.next().?, 10);
    const z = try std.fmt.parseInt(u64, dim_it.next().?, 10);
    surface_area += 2 * x * y;
    surface_area += 2 * y * z;
    surface_area += 2 * z * x;
    surface_area += @min(x * y, @min(y * z, z * x));

    // std.debug.print("{s}: {d}\n", .{ line, surface_area });
    return surface_area;
}

test "evalLineP1" {
    const t1 = try evalLineP1("2x3x4");
    try std.testing.expect(t1 == 58);
    const t2 = try evalLineP1("1x1x10");
    try std.testing.expect(t2 == 43);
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
    var line_it = std.mem.splitScalar(u8, file_contents, '\n');
    while (line_it.next()) |line| {
        const line_trimmed = std.mem.trim(u8, line, &std.ascii.whitespace);
        if (line_trimmed.len == 0) {
            break;
        }
        total += @intCast(try evalLineP2(line_trimmed));
    }

    return total;
}

fn evalLineP2(line: []const u8) !u64 {
    var surface_area: u64 = 0;

    var dim_it = std.mem.splitScalar(u8, line, 'x');

    const x = try std.fmt.parseInt(u64, dim_it.next().?, 10);
    const y = try std.fmt.parseInt(u64, dim_it.next().?, 10);
    const z = try std.fmt.parseInt(u64, dim_it.next().?, 10);

    var arr: [3]u64 = .{ x, y, z };
    std.mem.sort(u64, &arr, {}, std.sort.asc(u64));
    surface_area += 2 * arr[0];
    surface_area += 2 * arr[1];
    surface_area += x * y * z;

    // std.debug.print("{s}: {d}\n", .{ line, surface_area });
    return surface_area;
}

test "evalLineP2" {
    const t1 = try evalLineP2("2x3x4");
    try std.testing.expect(t1 == 34);
    const t2 = try evalLineP2("1x1x10");
    try std.testing.expect(t2 == 14);
}
