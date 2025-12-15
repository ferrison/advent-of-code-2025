use strict;
use warnings;
use Data::Dumper;
use List::Util qw(sum);

open(my $in, "<", "../input.txt");

my $line = <$in>;

my @ranges = split(/,/, $line);
my %wrong_ids;

for my $range (@ranges) {
  my $range_start;
  my $range_end;
  if ($range =~ /(\d*)-(\d*)/) {
    $range_start = $1;
    $range_end = $2;
  }
  for my $i ($range_start .. $range_end) {
    if (length($i) % 2 != 0) {
      next;
    }
    my $first_half = substr($i, 0, length($i)/2);
    my $last_half = substr($i, length($i)/2, length($i));
    if ($first_half == $last_half) {
      $wrong_ids{$i} = 1
    }
  }
  
}

my $sum = 0;

print sum(keys %wrong_ids);

