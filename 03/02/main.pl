use strict;
use warnings;
use Data::Dumper;
use List::Util qw(sum max);

open(my $in, "<", "../input.txt");


my $sum = 0;

while (my $line = <$in>) {
  my $max = '';
  my $string_max = '';
  for my $c (reverse 0 .. 11) {
    $line =~ /${max}((\d*)\d{${c}})/;
    my $digits_substr = $2;
    $line = $1;
    my @digits = $digits_substr =~ /(\d)/g;
    $max = max @digits;
    $string_max = $string_max . $max;
  }
  $sum += $string_max;
}

print $sum;
