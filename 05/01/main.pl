use strict;
use warnings;
use Data::Dumper;
use List::Util qw(sum max min);

open(my $in, "<", "../input.txt");

sub is_in_range {
  my ($val, $range_ref) = @_;
  if ($val >=$range_ref->[0] && $val <=$range_ref->[1]) {
    return 1;
  }
  return 0;
}

my $sum = 0;
my @ranges;

LINES:
while (my $line = <$in>) {
  chomp $line;
  if ($line eq "") {last;}
  $line =~ /(\d*)-(\d*)/;

  my $start = $1;
  my $stop = $2;
  
  push @ranges, [$start, $stop];
}

my $optimize_ranges = 1;

OPTIMIZE:
while ($optimize_ranges) {
  $optimize_ranges = 0;
  for my $range_ref_check (@ranges) {
    for my $range_ref (@ranges) {
      if ($range_ref == $range_ref_check) {next;}
      if (is_in_range $range_ref_check->[0], $range_ref) {
	$range_ref->[1] = max $range_ref->[1], $range_ref_check->[1];
	$optimize_ranges = 1;
	@ranges = grep { $_ ne $range_ref_check } @ranges;
	next OPTIMIZE;
      }
      if (is_in_range $range_ref_check->[1], $range_ref) {
	$range_ref->[0] = min $range_ref->[0], $range_ref_check->[0];
	$optimize_ranges = 1;
	@ranges = grep { $_ ne $range_ref_check } @ranges;
	next OPTIMIZE;
      }
    }
  }
}

while (my $line = <$in>) {
  chomp $line;
  for my $range_ref (@ranges) {
    if (is_in_range $line, $range_ref) {$sum++;}
  }
}

print $sum;
