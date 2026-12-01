use v6.d;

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

    my $t1 = now;
    say "Part 1: ", part1(@data);
    note "Part 1 took {(now - $t1).fmt('%.3f')}s";
    
    my $t2 = now;
    say "Part 2: ", part2(@data);
    note "Part 2 took {(now - $t2).fmt('%.3f')}s";
}