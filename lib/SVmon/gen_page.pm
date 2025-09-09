package SVmon::gen_page;

use strict;
use warnings;

use Exporter;
use vars qw($VERSION @ISA @EXPORT @EXPORT_OK);
@ISA       = qw(Exporter);
@EXPORT    = qw( gen_page );
@EXPORT_OK = qw( gen_page );


use vars qw/
  $qemu_info
  $cpuUsage
  $memUsage
  $battery_svg
  $battery_percent
  $battery_textt
  $chargeState
  $battery_text
  @wireless
  $wifi_signal
  @sensors
  $verbose
/;


# default javascript reload in seconds
my $reload = 60;

use SVmon::get_values;
use Sys::Hostname;

our $style :shared;
our $template_str : shared;
our $str :shared;


sub gen_page {

  my ($short_Hostname) = split /\./, hostname();
  my ($sec,$min,$hour) = localtime();
  my $datestring = sprintf("%02d:%02d:%02d", $hour, $min, $sec);  
  $reload = $reload * 1000;

  # Shared variables available at Templates
  our $qemu_str;
  our $cpu_str;
  our $mem_str;
  our $sens_str;
  our $wifi_str;
  our $wifi_signal;
  our $batt_str;

  my $battery_style;
  my $battery_text;

  my $chargeState  = $SVmon::get_values::chargeState;
  my $chargeUpdate = $SVmon::get_values::chargeUpdate;
  my $battery_percent = $SVmon::get_values::battery_percent;
  my @sensors      = @SVmon::get_values::sensors;
  my @wireless     = @SVmon::get_values::wireless;
  my $template     = $SVmon::template;
  my $templateDir  = $SVmon::templateDir;

  if ( $SVmon::verbose eq 1 ) {
    print("Generating page...\n");
  }

  if ( length($SVmon::get_values::qemu_info) gt 1 ) {
    $qemu_str = $SVmon::get_values::qemu_info;

  }

  $cpu_str = <<END;
        CPU use: $SVmon::Host::cpuUsage
END

  $mem_str = <<END;
        Mem use: $SVmon::Host::memUsage
END

  # Sensors
  if ( scalar(@sensors) ne 0 ) { 
    $sens_str = "<h4>Sensors</h4>";
    foreach my $sens ( @sensors ) {
      my ($sensName, $sensValue) = split /:/, $sens;
      $sens_str .= "<p>$sensName: $sensValue</p>\n";
    }
  } else {
    $sens_str = "";
  }

  # Wireless
  if ( scalar(@wireless) ne 0 ) { 
    $wifi_str = "<h4>Wireless</h4>";
    foreach my $wif ( @wireless ) {
      my ($devName, $devType, $devSignal) = split /:/, $wif;

      if ( $SVmon::DEBUG eq 1 ) {
        printf("WIFI: %s - %s\n", $devName, $devType);
      }

      # Set a signal strenght value for managed devices
      if ( defined $devSignal ) {

        if ( $devSignal ge 80 ) {
          $wifi_signal = 1;
        } elsif ( $devSignal ge 70 ) {
          $wifi_signal = 2;
        } elsif ( $devSignal ge 42 ) {
          $wifi_signal = 3;
        } elsif ( $devSignal lt 42 ) {
          $wifi_signal = 4;
        } else {
          $wifi_signal = 1;
        }
        if ( $SVmon::DEBUG ) {
          print "Wireless: $devName: $devSignal\n";
        }

        $wifi_str .= <<END;
      <div class="box f">
        Wifi signal: $wifi_signal
      </div>
END
      }
      if ( $devType eq "ap" ) {
        $wifi_str .= <<END;
      <div class="box f">
        AP enabled
      </div>
END
      }
    }
  } else {
    $wifi_str = "";
  }

  if ( $battery_percent ) {
    if ( $chargeState eq 1 ) {
      $battery_text .= "\nCharging...";
    } else {
      $battery_text .= "\nDischarging...";
    }

    $batt_str .= "<p>Battery level: $battery_percent%</p>";

    # Normalize for fitting svg size
    $battery_percent = ( ($battery_percent - 10) / 10 ) * 10;
    $battery_text = "$battery_percent%";
 
    if ( $chargeUpdate eq 1 and  $chargeState eq 1 ) {
      $battery_svg = '.battery_svg .fill { animation: battery_charge 4s cubic-bezier(.17, .67, .54, .9) infinite, changeCol 3.5s ease-in infinite; }';
    } 
    if ( $chargeUpdate eq 1 and $chargeState eq 0 ) {
      $battery_svg = '.battery_svg .fill { animation: battery_charge 4s cubic-bezier(.17, .67, .54, .9), changeCol 3.5s ease-in; }';
    }
    if ( $chargeUpdate eq 1 and $chargeState eq 0 ) {
      $battery_svg = '.battery_svg .fill { }';
    }
  } else {
    $batt_str = ""
  }


  if ( $battery_percent ) {
    my $battery_style = <<END
        .battery { 
            width: $battery_percent%; 
        } 
END
  } else {
    $battery_style = "";
  }

  if ( $chargeState ) {
    $batt_str = "<p>Power state: $chargeState</p>";
  }



if ( length $template ) {
  if ( -r "$templateDir/$template.pl" ) {
    my $template_file = "$templateDir/$template.pl";
    require $template_file;
  } else {
    warn ( "Unable to open $templateDir/$template.pl" )
  }
} else {
#########################################
# default page if no template specified #
#########################################
  $style = "";
  $template_str = <<END;
   <div style="background-color:#e5e5e5;padding:4px;text-align:center;">
     <h1>SlackVirt</h1>
   </div>

   $short_Hostname ($datestring)

   <h3>VMs</h3>
    <div style="overflow:auto">
      <div class="menu">
        <table>
          $qemu_str
	</table>
      </div>
    </div>

    <h3>Host</h3>
      $cpu_str
      $mem_str
      $sens_str
      $wifi_str
      $batt_str
END
}



$str = <<END;
<!DOCTYPE html >
<html >
	<head>
		<meta name="viewport" content="width=device-width, initial-scale=1.0">
		<title>SlackVirt Monitor</title>
		<meta charset="UTF-8">
		<meta name="viewport" content="width=device-width, initial-scale=1">		
		$style
	</head>

        <script>
          setTimeout(function(){
              location.reload();
          }, $reload);
        </script>	
<body>

  $template_str

   <div style="background-color:#e5e5e5;padding:8px;margin-top:7px;text-align:center;font-size:10px;">
     <p>© copyright slack-it.com</p>
   </div>

</body>
</html>
END


}


1;
