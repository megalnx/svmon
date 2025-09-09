#!/usr/bin/perl

use strict;
use warnings;

use Test::More tests => 2;

use SVmon::Host;

ok ( $cpuUsage =~ m/[0-9[0-9]%/, 'cpuUsage');
ok ( $memUsage =~ m/[0-9[0-9]%/, 'memUsage');
