const std = @import("std");

pub fn readToSlice(alloc: std.mem.Allocator, reader: *std.Io.Reader) ![]u8 {
    var file_array = try std.ArrayList(u8).initCapacity(alloc, 0);

    while (true) {
        // Fails if buffer doesn't have capacity??
        reader.fillMore() catch |err| switch (err) {
            error.EndOfStream => break,
            else => return err,
        };

        const l = reader.bufferedLen();
        if (l == 0)
            continue;
        try file_array.appendSlice(alloc, try reader.take(l));
    }
    return file_array.toOwnedSlice(alloc);
}
