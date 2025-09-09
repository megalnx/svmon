#!/usr/bin/env perl

# defaults
#   interfaces: all
#   port: 8888

use strict;
use warnings;
 
use SVmon;

my $reload_time = 30;
my $daemon = 0;

sub show_usage {
  print "Usage svmon.pl [options]\n
  Options:
  --config <file>               configuration file
  --interface <ip4>             interface address to listen (default: all)
  --port <N>                    port to listen (default: 8888)
  --reload <N>                  reload time (in seconds)
  --template <template-name>    template name
  --daemon                      run in the background
  --verbose
  --help\n"
}

if (defined $ARGV[0]) {
  if ($#ARGV gt -1) {
    foreach my $argnum (0 .. $#ARGV) {
      if ( defined $ARGV[$argnum] ) {
        if ( $ARGV[$argnum] eq "--config" ) {
          shift;
          $config_file = $ARGV[$argnum];
        }
        if ( $ARGV[$argnum] eq "--daemon" ) {
          $daemon = 1;
        } 
        if ( $ARGV[$argnum] eq "--interface" ) {
          shift;
          $address = $ARGV[$argnum];
        }
        if ( $ARGV[$argnum] eq "--port" ) {
          shift;
          $port = $ARGV[$argnum];
        }
        if ( $ARGV[$argnum] eq "--reload" ) {
          shift;
          $reload_time = $ARGV[$argnum];
        }
        if ( $ARGV[$argnum] eq "--template" ) {
          shift;
          $template = $ARGV[$argnum];
        } 
        if ( $ARGV[$argnum] eq "--verbose" ) {
          $verbose = 1;
        }
        if ( $ARGV[$argnum] eq "--version" ) {
          print "SVmon version: " . $SVmon::VERSION . "\n";
          exit 0;
        }
        if ( $ARGV[$argnum] eq "--help" ) {
          show_usage();
          exit 0;
        }
      }
    }
  }
}

if ( $daemon eq 1 ) {
  SVmon::daemonize();
} else {
  SVmon::main();
}
