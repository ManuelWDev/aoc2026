use v6.d;
use lib '../lib';
use AoC;

sub parse($input) { $input.lines.map(*.comb.map(* eq '#').Array).Array }

sub part1(@map) {
    my ($rows, $cols) = @map.elems, @map[0].elems;
    my $count = 0;
    for ^$rows -> $r {
        for @map[$r].grep(?*, :k) -> $c {
            for 1 ..^ min($rows - $r, $cols - $c) -> $a {
                $count++ if @map[$r + $a][$c] && @map[$r][$c + $a] && @map[$r + $a][$c + $a];
            }
        }
    }
    $count
}

sub part2(@map) {
    my ($rows, $cols) = @map.elems, @map[0].elems;
    my $count = 0;
    for ^$rows -> $r {
        for @map[$r].grep(?*, :k) -> $c {
            for 1 ..^ $rows - $r -> $a {
                for 0 .. min($r, $cols - 1 - $c - $a) -> $b {
                    $count++ if @map[$r + $a][$c + $b] && @map[$r - $b][$c + $a] && @map[$r + $a - $b][$c + $a + $b];
                }
            }
        }
    }
    $count
}

sub MAIN(Str $file = $*PROGRAM.sibling('input.txt').Str) {
    my @map = parse($file.IO.slurp);

    timed('Part 1', { part1(@map) });
    timed('Part 2', { part2(@map) });
}
