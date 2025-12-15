use strict;
use warnings;
use Data::Dumper;
use List::Util qw(sum max min);

open(my $in, "<", "../input.txt");

my @lines;
my @answers;
my @ops;

while (my $line = <$in>) {
  chomp $line;
  if ($line =~ /\+|\*.*/) {
    @ops = $line =~ /(\+|\*)/g;
  }
  push @lines, [$line =~ /(\d+)/g];
}

for my $op (@ops) {
  if ($op eq "+") {
    push @answers, 0;
  } else {
    push @answers, 1;
  }
}

for my $line_ref (@lines) {
  for my $i (0 .. scalar @{$line_ref}-1) {
    if ($ops[$i] eq "+") {
      $answers[$i] += $line_ref->[$i]
    } else {
      $answers[$i] *= $line_ref->[$i]
    }
  }
}

print sum @answers;

