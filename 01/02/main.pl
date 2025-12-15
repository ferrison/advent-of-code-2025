open(my $in, "<", "../input.txt");

my $pos = 50;
my $count = 0;
my $delta;
my $dir;

while (my $line = <$in>) {
  if ($line =~ /R(.*)/) {
    $delta = $1;
    $dir = 1;
  }
  if ($line =~ /L(.*)/) {
    $delta = $1;
    $dir = -1;
  }
  while ($delta > 0) {
    $pos = $pos + $dir;
    $delta--;

    $pos %= 100;

    if ($pos == 0) {
      $count++;
    }
  }
}

print $count, "\n";
