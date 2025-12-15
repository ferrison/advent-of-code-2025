use strict;
use warnings;
use Data::Dumper;
use List::Util qw(sum max);

open(my $in, "<", "../input.txt");


my $sum = 0;

while (my $line = <$in>) {
  my @digits = $line =~ /(\d(?!$))/g;
  my $max = max @digits;
  $line =~ /${max}(\d*)/;
  my $subline = $1;
  my @subdigits = $subline =~ /(\d)/g;
  my $submax = max @subdigits;
  $sum += "$max$submax";
}

print $sum;
