use strict;
use warnings;
use Data::Dumper;
use List::Util qw(sum max min);
use Time::HiRes qw(sleep);

open(my $in, "<", "../input.txt");

my $sum = 0;
my @grid;

sub print_grid {
  for my $row_ref (@grid) {
    my $row = join "", @{$row_ref};
    print $row, "\n"
  }
  print "\n\n\n";
}

while (my $line = <$in>) {
  chomp $line;
  push @grid, [split //, $line];
}

my $height = $#grid;
my $width = $#{$grid[0]};

my @cache;
for my $y (0 .. $height) {
  push @cache, [];
  for my $x (0 .. $height) {
    push @{$cache[$y]}, 0
  }
}

sub process_row {
  #print_grid;
  #sleep(0.1);
  my $y = shift;
  if ($y > $height) {
    $sum++;
    return;
  }
  my $row_ref = $grid[$y];
  my $prev_row_ref = $grid[$y-1];
  for my $x (0 .. $width) {
    my $char = $row_ref->[$x];
    my $above_char = $prev_row_ref->[$x];
    if ($char eq ".") {
      if ($above_char eq "|" || $above_char eq "S") {
	$row_ref->[$x] = "|";
	process_row ($y+1);
	$row_ref->[$x] = ".";
      }
    }

    if ($char eq "^") {
      next if ($above_char ne "|" && $above_char ne "S");
      if ($cache[$y][$x] != 0) {
	$sum += $cache[$y][$x];
	next;
      }
      my $curr_sum = $sum;
      my $left_x = $x-1;
      my $right_x = $x+1;
      if ($left_x >=0) {
	my $prev_left_char = $row_ref->[$left_x];
        $row_ref->[$left_x] = "|";
	process_row ($y+1);
        $row_ref->[$left_x] = $prev_left_char;
      }
      if ($right_x <= $width) {
	my $prev_right_char = $row_ref->[$right_x];
        $row_ref->[$right_x] = "|";
	process_row ($y+1);
	$row_ref->[$right_x] = $prev_right_char;
      }
      $cache[$y][$x] = $sum - $curr_sum;
    }
  }
}

process_row 1;

print $sum, "\n";

