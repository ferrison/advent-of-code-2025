open(my $in, "<", "../input.txt");

my $pos = 50;
my $count = 0;

while (my $line = <$in>) {
  if ($line =~ /R(.*)/) {
    $pos = ($pos + $1) % 100;
  }
  if ($line =~ /L(.*)/) {
    $pos = ($pos - $1) % 100;
  }
  if ($pos == 0) {
    $count ++;
  }
}

print $count, "\n"
