package SVmon::Host::wireless;
use strict;
use warnings;

use Exporter;
our @ISA       = qw(Exporter);
our @EXPORT    = qw( wireless );
our @EXPORT_OK = qw( wireless );

#use vars qw( $DEBUG );
#our $DEBUG;


# Retrieve list of running wireless devices
# Return device-name:type
sub get_sys() {
  my $type;
  my @devs;

  my $sys_path = "/sys/class/ieee80211/phy0";

  if ( -e "$sys_path" ) {
    open(my $fh, '-|', "ls $sys_path/device/net");
    while (my $line = <$fh>) {
      $line =~ s/\s+$//;
      open(opStateFd, "$sys_path/device/net/$line/operstate");
      my $opState = <opStateFd>;
      if ( $opState =~ /up/ ) {
        if ( $SVmon::DEBUG eq 1 ) {
          printf("iwface: %s - %s", $line, $opState);
	}
        open(my $fh, '-|', "iw dev $line info") or warn("Unable retrieve information about $line");
        while (my $line = <$fh>) {
          if ($line =~ /.*(type) (managed|AP)/ ) {
    	    $type = $2;
          }
        }
        push @devs, "$line:$type";
      }
    }
  }

  return @devs;
}

# get signal strength of device type managed
sub get_signal {

  my ($device) = @_;
  my $signal;

  if ( -x "/sbin/iwconfig" ) {
    open(my $fh, '-|', "iwconfig $device | awk '/SSID:|Encryption key:|Signal level=/ {print \$0}'") or warn("Unable retrieve information about $device");
    while (my $line = <$fh>) {
          #if ($line =~ /(ESSID):(.*)/ ) {
      	    #        print $2;
      	    #}
      if ($line =~ /(Signal level)=-(\d+)/ ) {
            $signal = $2;
      }
    }
  }

  if ( $SVmon::DEBUG eq 1 ) {
    printf("Dev: %s, signal: %s\n", $device, $signal);
  }

  # wireless
#  if ( $wireless ge 80 ) {
#    if ( $wireless ge 80 ) {
#      $wifi_signal = 1;
#    } elsif ( $wireless ge 70 ) {
#      $wifi_signal = 2;
#    } elsif ( $wireless ge 42 ) {
#      $wifi_signal = 3;
#    } elsif ( $wireless lt 42 ) {
#      $wifi_signal = 4;
#    } else {
#      $wifi_signal = 1;
#    }
#
#    print "Wireless: $wireless: $wifi_signal\n";
#  }


  return "$signal";
}

# Retrieve information of wireless network interfaces
sub wireless {
  
  my @wireless;
  my $signalStrength;

  my @devs = get_sys();

  foreach my $dev ( @devs ) {
    my $devName = (split(/:/, $dev))[0];
    if ( $dev =~ /:managed/ ) {
      $signalStrength = get_signal($devName);
      push @wireless, "$devName:managed:$signalStrength";
    }
    if ( $dev =~ /:AP/ ) {
      push @wireless, "$devName:ap";
    }
  }


  return @wireless;
}

1;
