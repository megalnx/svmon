#!/usr/bin/perl

use IO::Socket;
use IO::Socket::UNIX;

my $SOCK_PATH = "/var/run/slackvirt/desktop-monitor.sock";

# qmp-client:
my $client = IO::Socket::UNIX->new(
    Type => SOCK_STREAM(),
    Peer => $SOCK_PATH,
);

my $size = $client->send("query-version\n");

$client->shutdown(SHUT_WR);

my $buffer;
$client->recv($buffer, 1024);
print $buffer;

$client->close();
