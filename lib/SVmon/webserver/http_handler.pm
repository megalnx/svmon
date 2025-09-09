package SVmon::webserver::http_handler;
use strict;
use warnings;

require Exporter;
our @ISA       = qw(Exporter);
our @EXPORT    = qw( http_request_handler );
our @EXPORT_OK = qw( http_request_handler );

sub http_request_handler {
  my $fh     =   shift;
  my $req_   =   shift;

  my %req    =   %$req_;

  my %header = %{$req{HEADER}};

  print $fh "HTTP/1.0 200 OK\r\n";
  print $fh "Server: adp perl webserver\r\n";

  #print $fh "content-length: ... \r\n";

  print $fh "\r\n";

  #print $fh "Method: $req{METHOD}<br>"; # GET
  #print $fh "Object: $req{OBJECT}<br>"; # /....


  my $htdoc = SVmon::gen_page();
  #my $htdoc = $SVmon::gen_page::str;
  #my $htdoc = $SVmon::gen_page::template_str;
  print $fh $htdoc;

}

sub init_webserver_extension {
  our $port_listen = 8888;
}

1;   # CKN this is the return value that will be sent back when thread ends
