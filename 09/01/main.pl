use strict;
use warnings;
use Data::Dumper;
use List::Util qw(sum max min);

open(my $in, "<", "../input.txt");

my @points;

while (my $line = <$in>) {
  chomp $line;
  push @points, $line;
}

my @areas;

sub area {
  my ($point1, $point2) = @_;
  my @point1 = split /,/, $point1;
  my @point2 = split /,/, $point2;
  return (abs($point1[0]-$point2[0])+1)*(abs($point1[1]-$point2[1])+1)
}

for my $i (0 .. $#points) {
  my $point= $points[$i];
  for my $j ($i+1 .. $#points) {
    my $other_point = $points[$j];
    next if $point eq $other_point;
    push @areas, area($point, $other_point);
  }
}

@areas = sort { $b <=> $a } @areas;

print $areas[0];
