//! By convention, root.zig is the root source file when making a library.
const std = @import("std");

const day1 = @import("1.zig");
const day2 = @import("2.zig");
// const day3 = @import("3.zig");
// const day4 = @import("4.zig");
//
// could I define an enum instead and switch on day?
// fn GenDay(comptime day: u8) type {
//     const day_str = std.fmt.comptimePrint("{d}.zig", .{day});
//     return @import(day_str);
// }

pub fn bufferedPrint() !void {
    // Stdout is for the actual output of your application, for example if you
    // are implementing gzip, then only the compressed bytes should be sent to
    // stdout, not any debugging messages.
    var stdout_buffer: [1024]u8 = undefined;
    var stdout_writer = std.fs.File.stdout().writer(&stdout_buffer);
    const stdout = &stdout_writer.interface;

    const gpa = std.heap.page_allocator;
    // const d1p1 = try day1.part1(gpa, "inputs/1.txt");
    // const d1p2 = try day1.part2(gpa, "inputs/1.txt");

    // try stdout.print("d1 p1: {}\n", .{d1p1});
    // try stdout.print("d1 p2: {}\n", .{d1p2});

    const d2p1 = try day2.part1(gpa, "inputs/2.txt");
    const d2p2 = try day2.part2(gpa, "inputs/2.txt");

    try stdout.print("d2 p1: {}\n", .{d2p1});
    try stdout.print("d2 p2: {}\n", .{d2p2});
    //
    // const d3p1 = try day3.part1(gpa, "inputs/3.txt");
    // const d3p2 = try day3.part2(gpa, "inputs/3.txt");
    //
    // try stdout.print("d3 p1: {}\n", .{d3p1});
    // try stdout.print("d3 p2: {}\n", .{d3p2});
    //
    // const d4p1 = try day4.part1(gpa, "inputs/4.txt");
    // const d4p2 = try day4.part2(gpa, "inputs/4.txt");
    // try stdout.print("d4 p1: {}\n", .{d4p1});
    // try stdout.print("d4 p2: {}\n", .{d4p2});

    try stdout.flush(); // Don't forget to flush!
}
