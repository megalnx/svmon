package SVmon::webserver;

use SVmon::webserver::webserver;
use SVmon::webserver::http_handler;

require Exporter;
our @ISA       = qw(Exporter);
our @EXPORT    = qw( start_webserver );
our @EXPORT_OK = qw( start_webserver );

# defaults
my $port_listen = 8888;
my $addr_listen = 0.0.0.0; # INADDR_ANY

sub start_webserver {
  
  my ($address, $port) = @_;

  if ( length($port) gt 1 ) {
    $port_listen = $port;
  }

  if ( length($address) gt 1 ) {
    $addr_listen = Socket::inet_aton($address);
  }  

  if ( $SVmon::verbose ge 1 ) {
    printf("Listen port: %d\n", $port_listen);
    print "Bind to interface address: $address.\n";
  }
 
  webserver($addr_listen, $port_listen);

}

1;
