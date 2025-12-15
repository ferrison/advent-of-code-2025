use strict;
use warnings;
use Data::Dumper;
use List::Util qw(sum max min);

open(my $in, "<", "../input.txt");

my @points;

while (my $line = <$in>) {
  chomp $line;
  push @points, $line;
}

my @distances;

sub distance {
  my ($point1, $point2) = @_;
  my @point1 = split /,/, $point1;
  my @point2 = split /,/, $point2;
  return sqrt(($point1[0]-$point2[0])**2+($point1[1]-$point2[1])**2+($point1[2]-$point2[2])**2)
}

for my $i (0 .. $#points) {
  my $point= $points[$i];
  for my $j ($i+1 .. $#points) {
    my $other_point = $points[$j];
    next if $point eq $other_point;
    push @distances, [$point, $other_point, distance($point, $other_point)];
  }
}

@distances = sort { $a->[2] <=> $b->[2] } @distances;

my %cluster_id_to_points;
my %point_to_cluster_id;
my $next_id = 1;

for my $i (0 .. 999) {
  my $distance_ref = $distances[$i];
  my $cluster_id1 = $point_to_cluster_id{$distance_ref->[0]};
  my $cluster_id2 = $point_to_cluster_id{$distance_ref->[1]};
  if (!defined $cluster_id1 && !defined $cluster_id2) {
    $cluster_id_to_points{$next_id} = [$distance_ref->[0], $distance_ref->[1]];
    $point_to_cluster_id{$distance_ref->[0]} = $next_id;
    $point_to_cluster_id{$distance_ref->[1]} = $next_id;
    $next_id++;
  }
  elsif (defined $cluster_id1 && !defined $cluster_id2) {
    push @{$cluster_id_to_points{$cluster_id1}}, $distance_ref->[1];
    $point_to_cluster_id{$distance_ref->[1]} = $cluster_id1;
  }
  elsif (!defined $cluster_id1 && defined $cluster_id2) {
    push @{$cluster_id_to_points{$cluster_id2}}, $distance_ref->[0];
    $point_to_cluster_id{$distance_ref->[0]} = $cluster_id2;
  }
  elsif ($cluster_id1 != $cluster_id2) {
    for my $point (@{$cluster_id_to_points{$cluster_id2}}) {
	$point_to_cluster_id{$point} = $cluster_id1;
	push @{$cluster_id_to_points{$cluster_id1}}, $point;
    }
    delete $cluster_id_to_points{$cluster_id2};
  }
}

my @sizes = sort { $b <=> $a } map { scalar @{$_} } values %cluster_id_to_points;

my $mult = 1;

for my $i (0 .. 2) {
  $mult *= $sizes[$i];
}

#print Dumper %cluster_id_to_points, "\n";
print $mult, "\n";
