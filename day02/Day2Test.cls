@IsTest
private class Day2Test {
    @IsTest
    static void part1Examples() {
        Assert.areEqual(16, Day2.part1('obbvb'));
        Assert.areEqual(11, Day2.part1('roygbv'));
        Assert.areEqual(30, Day2.part1('vbgyor'));
        Assert.areEqual(35, Day2.part1('vvvvvv'));
    }

    @IsTest
    static void part2Examples() {
        Assert.areEqual(32, Day2.part2('rybryb'));
        Assert.areEqual(33, Day2.part2('vrvbvg'));
        Assert.areEqual(55, Day2.part2('groovyyoyo'));
        Assert.areEqual(103, Day2.part2('roygbvroygbvroygbv'));
    }
}
