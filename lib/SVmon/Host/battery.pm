package SVmon::Host::battery;
use strict;
use warnings;

require Exporter;
our @ISA       = qw(Exporter);
our @EXPORT    = qw(battery_status);
our @EXPORT_OK = qw(battery_status);

my $status;

my $batfd = "";
my $stateStr = "";
my $statusFull;
my $fullStr;

sub proc_get {
  open (BATT, $batfd) || die("Can't Open: $batfd");
  while (<BATT>) {
    if ($_ =~ /($stateStr)(\s+)(\d+)/ ) {
      $status = $3;
      open (BATT_INFO, "/proc/acpi/battery/BAT0/info") || die("Can't Open: $!");
      while (<BATT_INFO>) {
        if ($_ =~ /($fullStr)(\s+)(\d+)/ ){
          $statusFull = $3;
        }
      }
      close BATT_INFO;
    }	
  }
  close BATT;
}

sub sys_get {
  $status = 10;
  $statusFull= 100;;
  open (BATT, $batfd) || warn("Can't Open: $batfd");
  while (<BATT>) {
    if ($_ =~ /($stateStr)=(\d+)/ ) {
      $status = $3;
    }
    if ($_ =~ /($fullStr)=(\d+)/ ) {
      $statusFull = $3;
    }
  }
  close BATT;
}

sub battery_status {

	#if ( -e "/proc/acpi/battery/BAT0/state" ) {
  	#  $batfd = "/proc/acpi/battery/BAT0/state";
  	#  $stateStr = 'remaining capacity:';
  	#  $fullStr = 'design capacity:';
  	#  proc_get();
  	#} else {
   if ( -e "/proc/acpi/battery/BAT0/state" ) {
    $batfd = "/sys/class/power_supply/BAT0/uevent";
    $stateStr = 'POWER_SUPPLY_(ENERGY|CHARGE)_NOW';
    $fullStr = 'POWER_SUPPLY_(ENERGY|CHARGE)_FULL';
    sys_get();
   } else {
     return;
   }
  
  my $perc = $status/$statusFull;
 
  if ( our $DEBUG ) { 
    print "\n";
    printf "The battery is %s", $status;
    printf "Battery percentage is: %.0f", $perc*100;
    print "\n-----------------------------\n\n";
  }

  return $perc*100;

}

1;
