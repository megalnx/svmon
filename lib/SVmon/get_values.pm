package SVmon::get_values;

use strict;
use warnings;

require Exporter;
use vars qw($VERSION @ISA @EXPORT @EXPORT_OK);
our @ISA       = qw(Exporter);
our @EXPORT    = qw( get_values );
our @EXPORT_OK = qw( get_values );

use SVmon::qemu_info;
use SVmon::Host;
use SVmon::gen_page;

use threads ('stack_size' => 1048576);
use threads::shared;

our $qemu_info :shared;
our $memUsage :shared;
our @sensors :shared;
our @wireless :shared;
our $wifi_signal :shared;
our $chargeState :shared;
our $chargeUpdate :shared;
our $battery_percent :shared;

my $interval = 30;

sub get_values {

  printf("Getting values...\n");

#  my $chargeState = 0;
  my $prevChargeState = -1;

  $qemu_info = sprintf("%s", qemu_info());
  $memUsage  = $SVmon::Host::memUsage;
  @sensors = sensors();
  @wireless = wireless();
  $chargeState = power_supply();
  $battery_percent = battery_status();

  if ( defined $chargeState ) {
    if ( $prevChargeState eq $chargeState ) {
      $prevChargeState = $chargeState;
      $chargeUpdate = 1;
    } else {
      $chargeUpdate = 1;
    }
  }

  if ( $SVmon::verbose eq 1 ) {
    printf("Memory usage: %s\n", $memUsage);
    if ( scalar(@sensors) gt 0 ) {
      print("Sensors:\n");
      foreach my $sens ( @sensors ) {
        printf(" - %s\n", $sens);
      }
    } else {
      print("Sensors: none\n");
    } 
    if ( scalar(@wireless) gt 0 ) {
      print("Wireless:\n");
      foreach my $wif ( @wireless ) {
        print " - WIF: $wif\n";
      }
    } else {
      print("Wireless: none\n");
    } 
    if ( $chargeState ) {
      printf("Charge state: %s\n", $chargeState);
    }
    if ( $battery_percent ) {
      printf("Battery level: %s\n", $battery_percent);
    }
  }
 
}

1;
