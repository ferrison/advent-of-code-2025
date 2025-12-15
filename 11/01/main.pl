use strict;
use warnings;
use Data::Dumper;
use List::Util qw(sum max min);
use Time::HiRes qw(sleep);

open(my $in, "<", "../input.txt");

my %connections;

while (my $line = <$in>) {
  chomp $line;
  my $name;
  my @outs;
  if ($line =~ /(.*):/){
    $name = $1;
  }
  if ($line =~ /: (.*)/) {
    @outs = split / /, $1;
  }
  $connections{$name} = \@outs;
}

sub dfs {
  #sleep(0.5);
  my $name = shift;
  #print $name, "\n";
  #print Dumper @{$connections{$name}}, "\n";
  #print "\n\n\n";
  return 1 if ($name eq "out");

  my $sum = 0;
  for my $out (@{$connections{$name}}) {
    $sum += dfs($out);
  }
  return $sum;
}

print dfs("you");
