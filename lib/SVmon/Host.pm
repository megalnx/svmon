package SVmon::Host;

use strict;
use warnings;

our $DEBUG = 1;
use vars qw / $verbose $DEBUG /;

use SVmon::Host::battery;
use SVmon::Host::power;
use SVmon::Host::sensors;
use SVmon::Host::wireless;

require Exporter;
our @ISA       = qw(Exporter);
our @EXPORT    = qw( $cpuUsage $memUsage battery_status sensors power_supply wireless );
our @EXPORT_OK = qw( $cpuUsage $memUsage battery_status sensors power_supply wireless );

my $cpu_usage = 'grep "cpu " /proc/stat | awk \'{printf "%.0f%", ($2+$4) * 100/($2+$4+$5)}\'';
my $mem_usage = 'free | grep "^Mem" | awk \'{printf "%.0f%", ($3 /$2) * 100}\'';

# percent cpu
open(my $cfh, '-|', "$cpu_usage") or warn("Unable retrieve information about cpu");
while (my $line = <$cfh>) {
  our $cpuUsage = $line;
}

# percent memory
open(my $mfh, '-|', "$mem_usage") or warn("Unable retrieve information about memory");
while (my $line = <$mfh>) {
  our $memUsage = $line;
}

1;
