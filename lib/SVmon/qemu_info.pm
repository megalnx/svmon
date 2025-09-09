package SVmon::qemu_info;
use strict;
use warnings;

require Exporter;
our @ISA       = qw(Exporter);
our @EXPORT    = qw(qemu_info);
our @EXPORT_OK = qw(qemu_info);

my $status;

my $DEBUG = 0;

sub qemu_info {

  if ( ! -x "/usr/local/sbin/slackvirt-cmd.sh" ) {
    print "slackvirt-cmd.sh doesn't exist\n";
    return 0;
  }

  # get VM PIDs
  #my $vms = `pgrep -f "qemu-*.*guest=[aA0-zZ9-]"`; # 14.2
  my $vms = `ps aux | grep -Z "qemu\-system.*" | grep -v grep | awk '{print \$2}'`;
  #my $vms = `ps aux | grep -Z "qemu\-system.*guest=" | grep -v grep | awk '{print \$2}'`;


  my $header = "%cpu,%mem,vm";
  my @header_cols = split(/,/, $header);

  $status = "<thead>\n";
  $status .= "  <tr>\n";
  for my $col (split /,/, $header) {
    $status .= "    <th>$col</th>\n";
  }
  $status .= "  </tr>\n";
  $status .= "</thead>\n";

  $status .= "  <tbody>\n";

  for my $vm (split /\n/, $vms) {
    my $vmName = `ps -q "$vm" -ho cmd --cols 1024 | grep -Z -o "guest=[aA0-zZ9]*[aA0-zZ9]" | cut -d= -f2`;
    if ( length($vmName) lt 1 ) {
      $vmName = "noname";
    }
    #my ($vmCpu,$vmMem) = split(/ /,`ps -q "$vm" -ho '%cpu,%mem' | tr -d "\\n"`);
    my $vmCpu = `ps -q "$vm" -ho %cpu | tr -d "\\n"`;
    my $vmMem = `ps -q "$vm" -ho %mem | tr -d "\\n"`;
    $status .= "  <tr>\n";
    $status .= "    <td>$vmCpu</td>\n";
    $status .= "    <td>$vmMem</td>\n";
    $status .= "    <td>$vmName</td>\n";
    $status .= "  </tr>\n";
    if ( $SVmon::verbose eq 1 ) {
      print "-----------------------------\n";
      printf "VM: %s c=%s m=%s\n", split(/\n/,$vmName), split(/\n/,$vmCpu), $vmMem;
      print "-----------------------------\n";
    }
  }

  $status .= "  </tbody>\n";
  $status .= "</table>\n";

  return $status;

}

1;
