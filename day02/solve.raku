use v6.d;
use lib '../lib';
use AoC;

my %idx = 'roygbv'.comb.antipairs;
my $n   = +%idx;

sub dist($a, $b) { (%idx{$b} - %idx{$a}) % $n || $n }

my %part2-order = 'rvbgyo'.comb.antipairs;

sub path-length(@path) { [+] @path Z[&dist] @path.skip }

sub part1($input) { path-length($input.comb) }

sub part2($input) { path-length($input.comb.sort({%part2-order{$_}})) }

sub MAIN($file = $*PROGRAM.sibling('input.txt')) {
    my $data = 'r' ~ $file.IO.slurp;

    timed('Part 1', { part1 $data });
    timed('Part 2', { part2 $data });
}