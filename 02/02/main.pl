use strict;
use warnings;
use Data::Dumper;
use List::Util qw(sum);

open(my $in, "<", "../input.txt");

my $line = <$in>;

my @ranges = split(/,/, $line);
my %wrong_ids;

sub is_wrong {
  my $val = shift;

  for my $l (1 .. int(length($val)/2)) {
    if (length($val) % $l != 0) {
      next;
    }

    my %parts;
    my $parts_count = length($val)/$l;
    for my $p (0 .. int(length($val)/$l)-1) {
      my $part_start = $p/$parts_count*length($val);
      $parts{substr($val, $part_start, $l)} = 1;
    }
    if (scalar(keys %parts) == 1) {
      $wrong_ids{$val} = 1
    }
  }
}

for my $range (@ranges) {
  my $range_start;
  my $range_end;
  if ($range =~ /(\d*)-(\d*)/) {
    $range_start = $1;
    $range_end = $2;
  }
  for my $i ($range_start .. $range_end) {
    if (is_wrong($i)) {
      $wrong_ids{$i} = 1
    }
  }
  
}

print sum(keys %wrong_ids);
