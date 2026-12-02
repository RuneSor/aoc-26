import sys

COLORS = "roygbv"


def step(pos, target):
    """Distance from colour index pos to the next waypoint of colour target."""
    return (target - pos) % 6 or 6


def part1(program):
    pos = total = 0
    for c in program:
        t = COLORS.index(c)
        total += step(pos, t)
        pos = t
    return total


def part2(program):
    counts = [program.count(c) for c in COLORS]
    pos = total = 0
    while True:
        # best is pos itself (distance 6), then pos-1 (5), pos-2 (4), ...
        t = next(((pos - k) % 6 for k in range(6) if counts[(pos - k) % 6]), None)
        if t is None:
            return total
        counts[t] -= 1
        total += step(pos, t)
        pos = t


if __name__ == "__main__":
    for prog, want in [("obbvb", 16), ("roygbv", 11), ("vbgyor", 30), ("vvvvvv", 35)]:
        assert part1(prog) == want, prog
    for prog, want in [("rybryb", 32), ("vrvbvg", 33), ("groovyyoyo", 55), ("roygbvroygbvroygbv", 103)]:
        assert part2(prog) == want, prog

    path = sys.argv[1] if len(sys.argv) > 1 else "input.txt"
    program = "".join(c for c in open(path).read() if c in COLORS)
    print("Part 1:", part1(program))
    print("Part 2:", part2(program))