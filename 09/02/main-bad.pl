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

#[[x, y1, y2]] y1 < y2
my @vertical_lines;

my $clockwise_turns = 0;
my $counter_clockwise_turns = 0;

for my $i (0 .. $#points - 2) {
  my $point1 = $points[$i];
  my $point2 = $points[$i+1];
  my $point3 = $points[$i+2];

  my @point1 = split /,/, $point1;
  my @point2 = split /,/, $point2;
  my @point3 = split /,/, $point3;

  my $vertical;
  my $horizontal;

  if ($point1[0] == $point2[0]) {
    if ($point1[1] < $point2[1]) {
      $vertical = "up";
    } else {
      $vertical = "down";
    }
    if ($point2[0] < $point3[0]) {
      $horizontal = "right";
    } else {
      $horizontal = "left";
    }
    my $direction = $vertical . $horizontal;
    if ($direction eq "upright" || $direction eq "downleft") {
      $clockwise_turns++;
    } else {
      $counter_clockwise_turns++;
    }
  } else {
    if ($point1[0] < $point2[0]) {
      $horizontal = "right";
    } else {
      $horizontal = "left";
    }
    if ($point2[1] < $point3[1]) {
      $vertical = "down";
    } else {
      $vertical = "up";
    }
    my $direction = $horizontal . $vertical;
    if ($direction eq "rightdown" || $direction eq "leftup") {
      $clockwise_turns++;
    } else {
      $counter_clockwise_turns++;
    }
  }
}

my $is_clockwise;

if ($clockwise_turns > $counter_clockwise_turns) {
  $is_clockwise = 1;
} else {
  $is_clockwise = 0;
}


sub is_clockwise_turn {
  my ($point1, $point2, $point3) = @_;


  my @point1 = split /,/, $point1;
  my @point2 = split /,/, $point2;
  my @point3 = split /,/, $point3;

  my $vertical;
  my $horizontal;

  if ($point1[0] == $point2[0]) {
    if ($point1[1] < $point2[1]) {
      $vertical = "up";
    } else {
      $vertical = "down";
    }
    if ($point2[0] < $point3[0]) {
      $horizontal = "right";
    } else {
      $horizontal = "left";
    }
    my $direction = $vertical . $horizontal;
    if ($direction eq "upright" || $direction eq "downleft") {
      return 1;
    } else {
      return 0;
    }
  } else {
    if ($point1[0] < $point2[0]) {
      $horizontal = "right";
    } else {
      $horizontal = "left";
    }
    if ($point2[1] < $point3[1]) {
      $vertical = "down";
    } else {
      $vertical = "up";
    }
    my $direction = $horizontal . $vertical;
    if ($direction eq "rightdown" || $direction eq "leftup") {
      return 1;
    } else {
      return 0;
    }
  }
}

my $points_length = scalar @points;

for my $i (0 .. $#points) {
  my $point1 = $points[($i-1) % $points_length];
  my $point2 = $points[$i % $points_length];
  my $point3 = $points[($i+1) % $points_length];
  my $point4 = $points[($i+2) % $points_length];

  my @point1 = split /,/, $point1;
  my @point2 = split /,/, $point2;
  my @point3 = split /,/, $point3;
  my @point4 = split /,/, $point4;

  next if ($point2[0] != $point3[0]);

  my $is_up;
  if ($point2[1] < $point3[1]) {
    $is_up = 1;
  } else {
    $is_up = 0;
  }

  my $y1;
  my $y2;

  if (is_clockwise_turn($point1, $point2, $point3)) {
    if ($is_clockwise) {
      $y1 = $point2[1];
    } else {
      if ($is_up) {
        $y1 = $point2[1] + 1;
      } else {
	$y1 = $point2[1] - 1;
      }
    }
  } else {
    if ($is_clockwise) {
      if ($is_up) {
        $y1 = $point2[1] + 1;
      } else {
	$y1 = $point2[1] - 1;
      }
    } else {
      $y1 = $point2[1];
    }
  }

  if (is_clockwise_turn($point2, $point3, $point4)) {
    if ($is_clockwise) {
      $y2 = $point3[1];
    } else {
      if ($is_up) {
        $y2 = $point3[1] + 1;
      } else {
	$y2 = $point3[1] - 1;
      }
    }
  } else {
    if ($is_clockwise) {
      if ($is_up) {
        $y2 = $point3[1] + 1;
      } else {
	$y2 = $point3[1] - 1;
      }
    } else {
      $y2 = $point3[1];
    }
  }
  
  push @vertical_lines, [$point2[0], min($y1, $y2), max($y1, $y2)];
}

my @areas;

sub area {
  my ($point1, $point2) = @_;
  my @point1 = split /,/, $point1;
  my @point2 = split /,/, $point2;
  return (abs($point1[0]-$point2[0])+1)*(abs($point1[1]-$point2[1])+1)
}

sub inside {
  my ($point1, $point2) = @_;
  my @point1 = split /,/, $point1;
  my @point2 = split /,/, $point2;
  for my $y (min($point1[1], $point2[1]) .. max($point1[1], $point2[1])) {
    my $is_inside_polygon = 0;
    my $is_inside_square = 0;
    X:
    for my $x (0 .. max($point1[0], $point2[0])) {
      for my $vertical_line (@vertical_lines) {
	if ($x == $vertical_line->[0] && $y >= $vertical_line->[1] && $y <=$vertical_line->[2]) {
	  $is_inside_polygon ^= 1;
	  next X;
	}
      }
      if ($x >= min($point1[0], $point2[0])) {
        $is_inside_square = 1;
      }
      if ($is_inside_square && !$is_inside_polygon) {
        return 0
      }
    }
  }
  return 1;
}

for my $i (0 .. $#points) {
  print "i: " . $i, "\n";
  my $point= $points[$i];
  for my $j ($i+1 .. $#points) {
    print "j: " . $j, "\n";
    my $other_point = $points[$j];
    next if $point eq $other_point;
    next if !inside($point, $other_point);
    push @areas, area($point, $other_point);
  }
}

@areas = sort { $b <=> $a } @areas;

print $areas[0], "\n";
