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

my $last_connected_point1;
my $last_connected_point2;

for my $i (0 .. $#distances) {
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
  if (scalar keys %cluster_id_to_points == 1) {
    my @clusters = values %cluster_id_to_points;
    if (scalar @{$clusters[0]} == scalar @points) {
      $last_connected_point1 = $distance_ref->[0];
      $last_connected_point2 = $distance_ref->[1];
      last;
    }
  }
}


#print Dumper %cluster_id_to_points, "\n";
my @last_connected_point1_arr = split /,/, $last_connected_point1;
my @last_connected_point2_arr = split /,/, $last_connected_point2;
print $last_connected_point1_arr[0]*$last_connected_point2_arr[0], "\n";
