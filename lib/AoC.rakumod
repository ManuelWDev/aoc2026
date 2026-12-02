unit module AoC;

sub timed($label, &solve) is export {
    my $start = now;
    say "$label: ", solve();
    note "$label took {(now - $start).fmt('%.3f')}s";
}