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
  push @lines, [split //, $line];
}

for my $op (@ops) {
  if ($op eq "+") {
    push @answers, 0;
  } else {
    push @answers, 1;
  }
}

my @transposed_lines;
for my $x (0 .. $#{$lines[0]}) {
  push @transposed_lines, [];
  for my $y (0 .. $#lines) {
    push @{$transposed_lines[$x]}, $lines[$y]->[$x];
  }
}

my @problems;
my @numbers;
for my $line_ref (@transposed_lines) {
  my $line = join "", @{$line_ref};
  if ($line =~ /(\d+)/) {
    my $number = $1;
    push @numbers, $number;
  } else {
    if (scalar @numbers > 0) {
      push @problems, [@numbers];
      @numbers = ();
    }
  }
}
if (scalar @numbers > 0) {
  push @problems, [@numbers];
}

for my $i (0 .. $#ops) {
  my $problem_ref = $problems[$i];
  for my $number (@{$problem_ref}) {
    if ($ops[$i] eq "+") {
      $answers[$i] += $number;
    } else {
      $answers[$i] *= $number;
    }
  }
}

print sum @answers;

