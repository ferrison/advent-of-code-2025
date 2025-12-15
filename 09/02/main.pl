use strict;
use warnings;
use Data::Dumper;
use List::Util qw(sum max min);

open(my $in, "<", "../input.txt");

my @points;

my $height = 0;
my $width = 0;

while (my $line = <$in>) {
  chomp $line;
  push @points, $line;
  my @point = split /,/, $line;
  $width = max $width, $point[0];
  $height = max $height, $point[1];
}

my @lines;

for my $i (0 .. $#points-1) {
  push @lines, [$points[$i], $points[$i+1]];
}
push @lines, [$points[-1], $points[0]];

my @areas;

sub is_inside {
  my ($point1, $point2) = @_;
  my @point1 = split /,/, $point1;
  my @point2 = split /,/, $point2;

  my $upper_y = max($point1[1], $point2[1]);
  my $lower_y = min($point1[1], $point2[1]);
  my $upper_x = max($point1[0], $point2[0]);
  my $lower_x = min($point1[0], $point2[0]);

  for my $line (@lines) {
    my @line_point1 = split /,/, $line->[0];
    my @line_point2 = split /,/, $line->[1];

    my $x1 = min($line_point1[0], $line_point2[0]);
    my $x2 = max($line_point1[0], $line_point2[0]);
    my $y1 = min($line_point1[1], $line_point2[1]);
    my $y2 = max($line_point1[1], $line_point2[1]);

    if ($x1 < $upper_x && $x1 > $lower_x && $y1 < $upper_y && $y1 > $lower_y) {
      return 0;
    }
    if ($x2 < $upper_x && $x2 > $lower_x && $y2 < $upper_y && $y2 > $lower_y) {
      return 0;
    }

    if ($y1 == $y2) {
      # horizontal
      if ($y1 < $upper_y && $y1 > $lower_y) {
	if ($x1 <= $lower_x && $x2 >= $upper_x) {
	  return 0;
	}
      }
    } else {
      # vertical
      if ($x1 < $upper_x && $x1 > $lower_x) {
	if ($y1 <= $lower_y && $y2 >= $upper_y) {
	  return 0;
	}
      }
    }
  }
  return 1;
}

sub area {
  my ($point1, $point2) = @_;
  my @point1 = split /,/, $point1;
  my @point2 = split /,/, $point2;
  return (abs($point1[0]-$point2[0])+1)*(abs($point1[1]-$point2[1])+1)
}

for my $i (0 .. $#points) {
  print $i, "\n";
  my $point= $points[$i];
  for my $j ($i+1 .. $#points) {
    my $other_point = $points[$j];
    next if $point eq $other_point;
    next if !is_inside($point, $other_point);
    push @areas, [area($point, $other_point), $point, $other_point];
  }
}

@areas = sort { $b->[0] <=> $a->[0] } @areas;

print $areas[0]->[0], "\n";
