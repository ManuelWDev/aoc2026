use v6.d;
use lib '../lib';
use AoC;

sub parse(Str $input) {
    $input.lines
}

sub part1(@data) {
    [*] @data.Bag.sort(-*.value).head(3).map(*.key)
}

sub part2(@data) {
    [*] @data.Bag.sort(*.value).head(3).map(*.key)
}

sub MAIN(Str $file = $*PROGRAM.sibling('input.txt').Str) {
    my @data = parse($file.IO.slurp);

    timed('Part 1', { part1(@data) });
    timed('Part 2', { part2(@data) }); 
}