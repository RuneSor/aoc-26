public with sharing class Day2 {
    private static final String COLORS = 'roygbv';

    private static Integer step(Integer pos, Integer target) {
        Integer d = Math.mod(target - pos + 6, 6);
        return d == 0 ? 6 : d;
    }

    // Converts the program to colour indexes 0..5, ignoring anything else (newlines etc.)
    private static List<Integer> parse(String program) {
        List<Integer> result = new List<Integer>();
        for (Integer i = 0; i < program.length(); i++) {
            Integer t = COLORS.indexOf(program.substring(i, i + 1));
            if (t >= 0) {
                result.add(t);
            }
        }
        return result;
    }

    public static Integer part1(String program) {
        Integer pos = 0;
        Integer total = 0;
        for (Integer t : parse(program)) {
            total += step(pos, t);
            pos = t;
        }
        return total;
    }

    public static Integer part2(String program) {
        List<Integer> counts = new List<Integer>{ 0, 0, 0, 0, 0, 0 };
        for (Integer t : parse(program)) {
            counts[t]++;
        }
        Integer pos = 0;
        Integer total = 0;
        while (true) {
            // best is pos itself (distance 6), then pos-1 (5), pos-2 (4), ...
            Integer best = -1;
            for (Integer k = 0; k < 6; k++) {
                Integer c = Math.mod(pos - k + 6, 6);
                if (counts[c] > 0) {
                    best = c;
                    break;
                }
            }
            if (best == -1) {
                return total;
            }
            counts[best]--;
            total += step(pos, best);
            pos = best;
        }
        return total; // unreachable, keeps the compiler happy
    }
}
