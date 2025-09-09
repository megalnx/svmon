package SVmon::Host::power;
use strict;
use warnings;

require Exporter;
our @ISA       = qw(Exporter);
our @EXPORT    = qw( power_supply );
our @EXPORT_OK = qw( power_supply );

#use SVmon qw / $DEBUG /;
#our $DEBUG;

sub power_supply {
  my $status;

  if ( -f "/sys/class/power_supply/AC/online" ) {
    open(opStateFd, "/sys/class/power_supply/AC/online") or warn("unable to get power supply information");
    my $opState = <opStateFd>;
    $status = "$opState";
  }

  if ( $SVmon::DEBUG ne 0 ) { 
    printf("Power state: %s", $status);
  }

  return $status;

}

1;
