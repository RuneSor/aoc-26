/**
 * Day 1: Dusty Shed
 * Part 1: product of the three most common IDs.
 * Part 2: product of the three least common IDs.
 */
public with sharing class AocDay1 {

    /** One ID with how many times it appears. Sorts by count ascending, then by ID. */
    public class IdCount implements Comparable {
        public Integer id;
        public Integer count;

        public IdCount(Integer id, Integer count) {
            this.id = id;
            this.count = count;
        }

        public Integer compareTo(Object other) {
            IdCount o = (IdCount) other;
            if (count != o.count) {
                return count - o.count;
            }
            return id - o.id;
        }
    }

    public static Long partOne(String input) {
        List<IdCount> sorted = sortedCounts(input);
        Long product = 1;
        // Most common are at the end of the ascending list.
        for (Integer i = sorted.size() - 1; i >= sorted.size() - 3; i--) {
            product *= sorted[i].id;
        }
        return product;
    }

    public static Long partTwo(String input) {
        List<IdCount> sorted = sortedCounts(input);
        Long product = 1;
        // Least common are at the start.
        for (Integer i = 0; i < 3; i++) {
            product *= sorted[i].id;
        }
        return product;
    }

    /** Counts each ID and returns them sorted by count, lowest first. */
    @TestVisible
    private static List<IdCount> sortedCounts(String input) {
        Map<Integer, Integer> counts = new Map<Integer, Integer>();
        for (String line : input.split('\\r?\\n')) {
            String trimmed = line.trim();
            if (String.isBlank(trimmed)) {
                continue;
            }
            Integer id = Integer.valueOf(trimmed);
            Integer current = counts.get(id);
            counts.put(id, current == null ? 1 : current + 1);
        }

        List<IdCount> result = new List<IdCount>();
        for (Integer id : counts.keySet()) {
            result.add(new IdCount(id, counts.get(id)));
        }
        if (result.size() < 3) {
            throw new IllegalArgumentException('Need at least three distinct IDs, got ' + result.size());
        }
        result.sort();
        return result;
    }

    /** Convenience for Anonymous Apex: reads the input from the AocDay1Input static resource. */
    public static String loadInput() {
        StaticResource sr = [SELECT Body FROM StaticResource WHERE Name = 'AocDay1Input' LIMIT 1];
        return sr.Body.toString();
    }
}
