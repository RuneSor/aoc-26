@IsTest
private class AocDay1Test {

    private static final String EXAMPLE = String.join(new List<String>{
        '57', '57', '55', '57', '76', '78', '57', '45', '43', '78', '43',
        '76', '43', '78', '57', '45', '57', '76', '43', '43', '76', ''
    }, '\n');

    @IsTest
    static void partOneMatchesExample() {
        Assert.areEqual(186276L, AocDay1.partOne(EXAMPLE));
    }

    @IsTest
    static void partTwoMatchesExample() {
        Assert.areEqual(193050L, AocDay1.partTwo(EXAMPLE));
    }

    @IsTest
    static void handlesWindowsLineEndingsAndBlankLines() {
        String crlf = EXAMPLE.replace('\n', '\r\n') + '\r\n\r\n';
        Assert.areEqual(186276L, AocDay1.partOne(crlf));
        Assert.areEqual(193050L, AocDay1.partTwo(crlf));
    }

    @IsTest
    static void tooFewDistinctIdsThrows() {
        try {
            AocDay1.partOne('1\n1\n2');
            Assert.fail('Expected IllegalArgumentException');
        } catch (IllegalArgumentException e) {
            Assert.isTrue(e.getMessage().contains('three distinct'));
        }
    }
}
