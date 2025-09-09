package SVmon::Host::sensors;
use strict;
use warnings;

require Exporter;
our @ISA = qw(Exporter);
our @EXPORT_OK = qw(sensors);
our @EXPORT = qw(sensors);

sub sensors {
  my @sensors;

  if ( -x "/usr/bin/sensors" ) {
    open(my $fh, '-|', "sensors -u 2>/dev/null") or warn("unable get the ourput of sensors");
    while (my $line = <$fh>) {
      if ($line =~ /(temp1_input):\s+(\d+)/ ){
#        $status = "<p>Temp: $2</p>";
        push @sensors, "Temp: $2";
      }
      if ($line =~ /(fan1_input):\s+(\d+)/ ){
	      #$status .= "<p>FAN: $2</p>";
        push @sensors, "FAN: $2";
      }
    }
  }

  if ( $SVmon::DEBUG ne 0 ) { 
    printf("@sensors");
  }

  return @sensors;
}

1;
