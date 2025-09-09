#!/usr/bin/perl

use vars qw/ $battery_percent /;

my $battery_percent    = $SVmon::get_values::battery_percent;

if ( $battery_percent ) {
  $batt_str = ", Bat: $battery_percent%";
}

$style = <<END;
<style>
* {
  box-sizing: border-box;
}

body {
  font-family: Arial;
  margin: 0;
}

.header {
  padding: 10px;
  text-align: center;
  background: #1abc9c;
  color: white;
}

.navbar {
  display: flow-root;
  background-color: #333;
  color: #ffffff;
}

.navbar a {
  float:left;
  color: white;
  padding: 14px 20px;
  text-decoration: none;
  text-align: center;
}

.status {
  float:right;
  padding-right: 10px;
}

.navbar a:hover {
  background-color: #ddd;
  color: black;
}

.row {  
  display: flex;
  flex-wrap: wrap;
}

.side {
  flex: 50%;
  background-color: #f1f1f1;
  padding: 20px;
}

.main {
  flex: 40%;
  background-color: white;
  padding: 20px;
}

.fakeimg {
  background-color: #aaa;
  width: 100%;
  padding: 20px;
}

\@media (max-width: 700px) {
  .row, .navbar {   
    flex-direction: column;
  }
}
</style>
END

$template_str = <<END;

<!-- Header -->
<div class="header">
  <h3>SlackVirt</h3>
  <p>Status</p>
</div>

<!-- Navigation Bar -->
<div class="navbar">
  <a href="qemu">QEMU</a>
  <a href="host">Host</a>
  <div class="status">
    <p>$cpu_str, $mem_str$batt_str</p>
  </div>
</div>

<!-- The flexible grid (content) -->
<div class="row">
  <div class="side">
    <h2>VMs</h2>
    <div class="fakeimg" style="height:180px;">
      <table>
        $qemu_str
      </table>
    </div>
  </div>
  <div class="main">
    <h2>Host</h2>
    <div class="fakeimg" style="height:80%;">
        $sens_str
        $wifi_str
    </div>
  </div>
</div>
END
