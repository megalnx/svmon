#!/usr/bin/perl
use warnings;
use strict;

my $status;

sub ping {
  if ( -x "/usr/local/sbin/ping-vms.sh" ) {
    open(my $fh, '-|', "/usr/local/sbin/ping-vms.sh monitor") or die $!;
    while (my $line = <$fh>) {
      $status .= "<p>$line</p>";
    }
  }
  return $status;
}

1;
