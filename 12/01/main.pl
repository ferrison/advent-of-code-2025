use strict;
use warnings;
use Data::Dumper;
use List::Util qw(sum max min all);
use Time::HiRes qw(sleep);

open(my $in, "<", "../input.txt");

my @shapes;
my @regions;

sub print_grid {
  my $grid = shift;
  for my $y (0 .. 2) {
    print @{$grid->[$y]}, "\n";
  }
}

while (my $line = <$in>) {
  chomp $line;
  if ($line =~ /(.+)x(.+): (.*)/) {
    push @regions, [[$1, $2], [split / /, $3]];
  } else {
    my @trans;
    my @shape_grid;
    while (my $shape_line = <$in>) {
      chomp $shape_line;
      last if ($shape_line eq "");
      push @shape_grid, [split //, $shape_line];
    }
    my %seen_shapes;
    for my $i (0 .. 3) {
      my $shape_str = "";
      for my $shape_line (@shape_grid) {
	 @{$shape_line} = reverse @{$shape_line};
	 $shape_str .= join("", @{$shape_line});
      }
      if (!defined $seen_shapes{$shape_str}) {
        my @cur_trans;
        for my $y (0 .. $#shape_grid) {
          for my $x (0 .. $#{$shape_grid[0]}) {
            if ($shape_grid[$y]->[$x] eq "#") {
              push @cur_trans, [$x, $y];
            }
          }
        }
        push @trans, [@cur_trans];
	$seen_shapes{$shape_str} = 1;
      }

      my @new_shape_grid;
      $shape_str = "";
      for my $x (0 .. $#{$shape_grid[0]}) {
	my @new_row;
        for my $y (0 .. $#shape_grid) {
	  push @new_row, $shape_grid[$y]->[$x];
	}
	push @new_shape_grid, [@new_row];
	$shape_str .= join("", @new_row);
      }
      @shape_grid = @new_shape_grid;
      if (!defined $seen_shapes{$shape_str}) {
        my @cur_trans;
        for my $y (0 .. $#shape_grid) {
          for my $x (0 .. $#{$shape_grid[0]}) {
            if ($shape_grid[$y]->[$x] eq "#") {
              push @cur_trans, [$x, $y];
            }
          }
        }
        push @trans, [@cur_trans];
	$seen_shapes{$shape_str} = 1;
      }
    }
    push @shapes, [@trans];
  }
}

my @shape_areas;

for my $shape (@shapes) {
  push @shape_areas, $#{$shape->[0]}+1;
}

my @shape_ns;
my $height;
my $width;
my %occupied_points;
my $n = 0;

sub print_occupied {
  my $screen = "";
  for my $y (0 .. $height-1) {
    my $string = "";
    for my $x (0 .. $width-1) {
      if (defined $occupied_points{$x.$y}) {
	$string .= "A";
      } else {
	$string .= ".";
      }
    }
    $screen .= $string."\n";
  }
  $screen .= $n."\n";
  system("clear");
  print $screen, "\n";
}

sub count_empty {
  my $empty_count = 0;
  for my $y (0 .. $height-1) {
    for my $x (0 .. $width-1) {
      $empty_count++ if (!defined $occupied_points{$x.$y});
    }
  }
  return $empty_count
}

sub remaining_area {
  my $area = 0;
  for my $i (0 .. $#shape_ns) {
    $area += $shape_areas[$i] * $shape_ns[$i];
  }
  return $area;
}

sub count_unaccesable {
  my $dead_count = 0;
  my $y = 0;
  my $x = 0;
  for my $y (0 .. $height) {
    next if ($y%4 != 0);
    while ($x < $width - 5) {
      my $subgrid = "";
      for my $dy (0 .. 3) {
	for my $dx (0 .. 3) {
	  if (defined $occupied_points{($x+$dx).($y+$dy)}) {
	    $subgrid .= "#";
	  } else {
	    $subgrid .= ".";
	  }
	}
      }
      if ($subgrid =~ /#####.{2}##.{2}#####/) {
	$dead_count += ($subgrid =~ tr/\.//);
        $x += 4;
      } else {
	$x += 1;
      }
    }
  }
  return $dead_count;
}


sub is_fit {
	#print Dumper keys %occupied_points, "\n";
	#print Dumper @shape_ns, "\n";
	#print "\n\n";
	#sleep(0.1);
	#print_occupied();
	#return 0 if (count_empty() < remaining_area() - count_unaccesable());
  return 0 if (count_empty() < remaining_area());
  return 1;  # actually this is enough
  return 1 if (all {$_ == 0} @shape_ns);

  for my $y (0 .. $height-1) {
    for my $x (0 .. $width-1) {
      next if ($x>0 && $y<$width-3 && !defined $occupied_points{($x-1).$y} && !defined $occupied_points{($x-1).($y+1)} && !defined $occupied_points{($x-1).($y+2)});
      next if (defined $occupied_points{$x.$y});

      for my $i (0 .. $#shapes) {
	next if ($shape_ns[$i] == 0);

	SHAPE:
	for my $shape (@{$shapes[$i]}) {
	  for my $shape_point (@{$shape}) {
	    next SHAPE if (defined $occupied_points{($x+$shape_point->[0]).($y+$shape_point->[1])});
	    next SHAPE if ($x+$shape_point->[0] >= $width || $y+$shape_point->[1] >= $height);
	  }
	  for my $shape_point (@{$shape}) {
	    $occupied_points{($x+$shape_point->[0]).($y+$shape_point->[1])} = 1;
	  }
	  $shape_ns[$i]--;
	  my $res = is_fit();
	  $shape_ns[$i]++;
	  for my $shape_point (@{$shape}) {
	    delete $occupied_points{($x+$shape_point->[0]).($y+$shape_point->[1])};
	  }

	  return 1 if ($res);
	    
	}
      }
    }
  }
}

my $sum = 0;

for my $region (@regions) {
  $height = $region->[0]->[1];
  $width = $region->[0]->[0];
  @shape_ns = @{$region->[1]};
  %occupied_points = ();
  $sum++ if (is_fit());
  $n++;
  print $n, "\n";
}

print $sum, "\n";
