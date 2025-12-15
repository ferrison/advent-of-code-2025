use strict;
use warnings;
use Data::Dumper;
use List::Util qw(sum max min);

open(my $in, "<", "../input.txt");

my @machines;

while (my $line = <$in>) {
  chomp $line;
  my @machine;
  my $lights = 0;
  $line =~ /\[(.*)\]/;
  my $lights_str = $1;
  my $i = 0;
  for my $c (split //, $lights_str) {
    if ($c eq "#") {
      $lights += 2**$i;
    }
    $i++;
  }
  push @machine, $lights;
  my @buttons;
  while ($line =~ /\(([^)]+)\)/g) {
    my $button = 0;
    for my $i (split /,/, $1) {
      $button += 2**$i;
    }
    push @buttons, $button;
  }
  push @machine, [@buttons];
  push @machines, [@machine];
}

my $min_buttons;
my $target_lights;
my $num_buttons;
my @buttons;

sub dfs {
  my ($idx, $cur_lights, @pressed_buttons) = @_;
  return if scalar @pressed_buttons >= $min_buttons;
  if ($cur_lights == $target_lights) {
    $min_buttons = scalar @pressed_buttons;
    return;
  }
  return if $idx >= $num_buttons;

  dfs($idx+1, $cur_lights^$buttons[$idx], (@pressed_buttons, $idx));
  dfs($idx+1, $cur_lights, @pressed_buttons);
}

my $sum = 0;

my $i = 0;
for my $machine (@machines) {
  print $i, "\n";
  $i++;
  $target_lights = $machine->[0];
  $num_buttons = scalar @{$machine->[1]};
  $min_buttons = $num_buttons+1;
  @buttons = @{$machine->[1]};
  dfs(0, 0, ());
  $sum += $min_buttons;
}

print $sum, "\n";
