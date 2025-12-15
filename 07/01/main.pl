use strict;
use warnings;
use Data::Dumper;
use List::Util qw(sum max min);

open(my $in, "<", "../input.txt");

my $sum = 0;
my @grid;

while (my $line = <$in>) {
  chomp $line;
  push @grid, [split //, $line];
}

my $height = $#grid;
my $width = $#{$grid[0]};

for my $y (0 .. $height) {
  for my $x (0 .. $width) {
    my $char = $grid[$y][$x];
    my $prev_y = $y-1;
    next if ($prev_y < 0);
    my $above_char = $grid[$prev_y][$x];

    if ($char eq ".") {
      if ($above_char eq "|" || $above_char eq "S") {
	$grid[$y][$x] = "|";
      }
    }

    if ($char eq "^") {
      if ($above_char eq "|" || $above_char eq "S") {
	my $left_x = $x-1;
	my $right_x = $x+1;
	if ($left_x >=0) {
	  $grid[$y][$left_x] = "|";
	}
	if ($right_x <= $width) {
	  $grid[$y][$right_x] = "|";
	}
	$sum++;
      }
    }
  }
}

print $sum, "\n";

#for my $row_ref (@grid) {
#  my $row = join "", @{$row_ref};
#  print $row, "\n"
#}

#print Dumper @grid;

