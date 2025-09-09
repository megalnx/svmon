package SVmon;
#use strict;
use warnings;

use Exporter;
our @ISA = qw(Exporter);
our @EXPORT = qw(
  logger
  $config_file
  $template
  $address
  $port
  start_svmon
  $verbose
  $DEBUG
);
our @EXPORT_OK = qw( logger start_svmon );

use vars qw/ $verbose $port $address $addr_listen $port_listen $DEBUG /;

use threads;
use threads::shared;

use SVmon::get_values;
use SVmon::gen_page;
use SVmon::webserver;

use File::Basename qw(dirname);
use File::Spec::Functions qw(catfile);


use Thread qw/async/;
use Thread::Queue;

my $work_q = Thread::Queue->new();
async {
  while ( defined($SVmon::page = $work_q->dequeue)) {
    print "Generate new page\n";
    $SVmon::page = gen_page();
  }
}

# set defaults
#my $address     = 0.0.0.0;
#my $port        = 8888;
our $config_file = '';
our $templateDir = "/tmp/mytest/usr/local/share/svmon";
our $pid_file    = "/var/run/svmon.pid";
our $log_file    = "/var/log/svmon.log";
our $verbose     = 0;
our $DEBUG       = 0;

#our  $reload_time = 15;
#  # convert to seconds
#  $reload_time = $reload_time * 10000;
 

sub start_monitor {
  while(1){
    get_values();
    sleep 5;
  }
}


sub start_svmon { 

  if ( $verbose eq 1 ) {
    if ( length $template ) {
      print "Using template: $template\n";
    }    
    print "Using interface:port: $address $port\n";
  }

  my $thread1 = async {
      print "Starting monitor...\n";
      return start_monitor();
  };

  $thread1->detach();

  my $webserver = async {
      print "Starting webserver...\n";
      return start_webserver($address, $port);
  };
  $webserver->join();

#  $work_q->enqueue(get_values());
#
#  while(1) {
#    $work_q->enqueue(get_values());
#    sleep 10;
#  }


}

sub main {

  if ( $config_file ne '' ) {
    print "Using cfg: $config_file\n";
    read_config();
  }

  logger('starting');
 
  $SIG{TERM} = sub {
      logger('TERM received');
      logger('stopping');
      #sleep 1;
      threads->exit()
  };
 
  $SIG{HUP} = sub {
      logger('HUP received');
      read_config();
  };

  start_svmon();

}

sub daemonize {
  use POSIX;
  POSIX::setsid or die "setsid: $!";

  $verbose = 0;

  my $pid = fork() // die $!;

  if ($pid == 0) {
    open(FH, '>', $pid_file) or die "Could not open '$pid_file'\n";
    print FH $$;
    close FH;
    main();
  }

  exit(0) if $pid;

  chdir "/";
  umask 0;
  for (0 .. (POSIX::sysconf (&POSIX::_SC_OPEN_MAX) || 1024))
     { POSIX::close $_ }
  open (STDIN, "</dev/null");
  open (STDOUT, ">/dev/null");
  open (STDERR, ">&STDOUT");
}

sub read_config {
  open CONFIG, '<', $config_file or die "Could not open '$config_file'\n";
  my $config = join "", <CONFIG>;
  close CONFIG;
  eval $config;
  die "Couldn't interpret the configuration file ($config_file) that was given.\nError details follow: $@\n" if $@;
}

sub logger {
  my ($text) = @_; 
  if (open my $fh, '>>', $log_file) {
    print $fh scalar localtime();
    print $fh " - ";
    print $fh "$text\n";
  }
}


$VERSION = 0.1;

=head1 NAME

SVmon - A Mini Webserver monitor module.

=head1 DESCRIPTION

This is a stub module, see F<scripts/svmon.pl> for details of the app.

=head1 AUTHOR

Bill PC (slack-it)

=head1 LICENSE

FreeBSD

=cut

1;
