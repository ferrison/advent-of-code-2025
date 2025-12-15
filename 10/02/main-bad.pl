use strict;
use warnings;
use Data::Dumper;
use List::Util qw(sum max min);
use Time::HiRes qw(sleep);

open(my $in, "<", "../input.txt");

my @machines;

while (my $line = <$in>) {
  chomp $line;
  my @machine;
  my $lights = 0;
  $line =~ /\{(.*)\}/;
  push @machine, [split /,/, $1];

  my @buttons;
  while ($line =~ /\(([^)]+)\)/g) {
    push @buttons, [split /,/, $1];
  }
  push @machine, [@buttons];
  push @machines, [@machine];
}

my $min_buttons;
my @target_joltages;
my @buttons;
my $num_buttons;

sub is_arrays_eq {
  my $array_ref1 = shift;
  for my $i (0 .. $#$array_ref1) {
    return 0 unless $array_ref1->[$i] == $target_joltages[$i];
  }
  return 1
}

sub dfs {
  my ($idx, $cur_joltages, $pressed_buttons) = @_;
  my @cur_joltages = @{$cur_joltages};
  my @pressed_buttons = @{$pressed_buttons};
  return if scalar @pressed_buttons >= $min_buttons;
  for my $i (0 .. $#cur_joltages) {
    if ($cur_joltages[$i] > $target_joltages[$i]) {
	return
    }
  }
  return if $idx >= $num_buttons;
  if (is_arrays_eq(\@cur_joltages)) {
    $min_buttons = scalar @pressed_buttons;
    return;
  }

  my @new_joltages = @cur_joltages;
  for my $b (@{$buttons[$idx]}) {
    $new_joltages[$b]++;
  }
  my @new_pressed_buttons = (@pressed_buttons, $idx);

  dfs($idx+1, \@new_joltages, \@new_pressed_buttons);
  dfs($idx, \@new_joltages, \@new_pressed_buttons);

  dfs($idx+1, \@cur_joltages, \@pressed_buttons);
}

my $sum = 0;

my $i = 0;
for my $machine (@machines) {
  print $i, "\n";
  $i++;
  @target_joltages = @{$machine->[0]};
  $min_buttons = max(@{$machine->[1]});
  @buttons = @{$machine->[1]};
  $num_buttons = scalar @{$machine->[1]};
  my @cur_joltages;
  for my $i (0 .. $#{$machine->[0]}) {
    push @cur_joltages, 0
  }
  my @pressed_buttons;
  dfs(0, \@cur_joltages, \@pressed_buttons);
  $sum += $min_buttons;
}

print $sum, "\n";
