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

my %cache;

sub dfs {
  #sleep(0.5);
  my ($name, $fft_visited, $dac_visited) = @_;
  if ($name eq "out") {
    return 1 if ($fft_visited && $dac_visited);
    return 0
  }
  $fft_visited = 1 if ($name eq "fft");
  $dac_visited = 1 if ($name eq "dac");

  my $sum = 0;
  for my $out (@{$connections{$name}}) {
    my $cached = $cache{$out.$fft_visited.$dac_visited};
    if (defined $cached) {
      $sum += $cached;
    } else {
      my $res = dfs($out, $fft_visited, $dac_visited);
      $sum += $res;
      $cache{$out.$fft_visited.$dac_visited} = $res;
    }
  }
  return $sum;
}

print dfs("svr", 0, 0), "\n";
