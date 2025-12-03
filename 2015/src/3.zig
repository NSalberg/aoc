const std = @import("std");
const utils = @import("utils.zig");

const Pos = struct {
    x: i64,
    y: i64,

    fn moveUp(self: *Pos) void {
        self.y += 1;
    }

    fn moveDown(self: *Pos) void {
        self.y -= 1;
    }

    fn moveLeft(self: *Pos) void {
        self.x -= 1;
    }

    fn moveRight(self: *Pos) void {
        self.x += 1;
    }

    fn hash(
        self: Pos,
    ) u64 {
        var h = std.hash.Wyhash.init(0);
        h.update(std.mem.asBytes(&self.x));
        h.update(std.mem.asBytes(&self.y));
        return h.final();
    }

    pub fn eql(self: Pos, a: []const u8, b: []const u8) bool {
        _ = self;
        return std.ascii.eqlIgnoreCase(a, b);
    }
};

const PosContext = struct {
    pub fn hash(self: @This(), pos: Pos) u64 {
        _ = self;
        var h = std.hash.Wyhash.init(0);
        h.update(std.mem.asBytes(&pos.x));
        h.update(std.mem.asBytes(&pos.y));
        return h.final();
    }

    pub fn eql(self: @This(), a: Pos, b: Pos) bool {
        _ = self;
        return a.x == b.x and a.y == b.y;
    }
};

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
    return visitHouses(alloc, file_contents);
}

fn visitHouses(alloc: std.mem.Allocator, dirs: []const u8) !i64 {
    var coords = Pos{ .x = 0, .y = 0 };

    var visited = std.HashMap(Pos, void, PosContext, std.hash_map.default_max_load_percentage).init(alloc);
    defer visited.deinit();

    try visited.put(coords, {});
    for (dirs) |dir| {
        if (dir == '^') {
            coords.moveUp();
        } else if (dir == 'v') {
            coords.moveDown();
        } else if (dir == '>') {
            coords.moveRight();
        } else if (dir == '<') {
            coords.moveLeft();
        }
        try visited.put(coords, {});
    }

    return @intCast(visited.count());
}

test "visit" {
    const a = std.testing.allocator;
    try std.testing.expectEqual(try visitHouses(a, ">"), 2);
    try std.testing.expectEqual(try visitHouses(a, "^>v<"), 4);
    try std.testing.expectEqual(try visitHouses(a, "^v^v^v^v^v"), 2);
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
    return visitHouses2(alloc, file_contents);
}

fn visitHouses2(alloc: std.mem.Allocator, dirs: []const u8) !i64 {
    var santa = Pos{ .x = 0, .y = 0 };
    var robo = Pos{ .x = 0, .y = 0 };

    var visited = std.AutoHashMap(Pos, void).init(alloc);
    defer visited.deinit();

    try visited.put(santa, {});
    for (dirs, 0..) |dir, i| {
        var cur: *Pos = undefined;
        if (i % 2 == 0) {
            cur = &santa;
        } else {
            cur = &robo;
        }

        if (dir == '^') {
            cur.moveUp();
        } else if (dir == 'v') {
            cur.moveDown();
        } else if (dir == '>') {
            cur.moveRight();
        } else if (dir == '<') {
            cur.moveLeft();
        }
        try visited.put(cur.*, {});
    }

    return @intCast(visited.count());
}

test "visit2" {
    const a = std.testing.allocator;
    try std.testing.expectEqual(3, try visitHouses2(a, "^v"));
    try std.testing.expectEqual(3, try visitHouses2(a, "^>v<"));
    try std.testing.expectEqual(11, try visitHouses2(a, "^v^v^v^v^v"));
}
