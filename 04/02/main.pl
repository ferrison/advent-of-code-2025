use strict;
use warnings;
use Data::Dumper;
use List::Util qw(sum max);

open(my $in, "<", "../input.txt");


my $sum = 0;
my @grid;

while (my $line = <$in>) {
  my @row = $line =~ /./g;
  push @grid, \@row;
}

my $width = scalar @{@grid[0]};
my $height = scalar @grid;

print $width, "\n";
print $height, "\n";

my $running = 1;

while ($running) {
  $running = 0;
  for my $x (0 .. $width-1) {
    for my $y (0 .. $height-1) {
      if ($grid[$y][$x] eq '.') {next;}
      my $curr_empties = 0;
      for my $dx (-1 .. 1) {
        for my $dy (-1 .. 1) {
  	if ($dx == 0 and $dy == 0) {next;}
          my $x_ = $x + $dx;
          my $y_ = $y + $dy;
  	if ($x_ < 0 or $x_ >=$width or $y_ < 0 or $y_ >=$height) {
  	  $curr_empties++;
  	  next;
          }
  	if ($grid[$y_][$x_] eq ".") {$curr_empties++;}
        }
      }
      if ($curr_empties >=5) {
	$running = 1;
        $sum++;
	$grid[$y][$x] = ".";
      }
    }
  }
}

print $sum;
