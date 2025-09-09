#!/usr/bin/perl

use vars qw/ $battery_percent /;

my $battery_percent    = $SVmon::get_values::battery_percent;
my $battWidth = $battery_percent - 10;

my @wireless     = @SVmon::get_values::wireless;
if ( scalar(@wireless) ne 0 ) { 
  $wifi_str = <<END;
      <div class="box-area">
        <div class="icon-area">
          <i class="lni lni-island"></i>
        </div>
        <h6>Wireless</h6>
END

  foreach my $wif ( @wireless ) {

    my ($devName, $devType, $devSignal) = split /:/, $wif; 

    if ( defined $devSignal ) {
      $wifi_str .= <<END;
        <p>Wifi signal: $wifi_signal</p>
END
    }
    if ( $devType eq "ap" ) {
      $wifi_str .= <<END;
        <p>AP Enabled</p>
END
    }
  }
  $wifi_str .= <<END;
      </div>
END

} else {
  $wifi_str = "";
}

if ( $battery_percent ) {
  $batt_str = <<END;
      <div class="box-area">
        <div class="icon-area">
          <i class="lni lni-trees"></i>

        </div>
        <h6>Battery</h6>
        <p>$battery_percent%</p>

        <div class="svg">
            <svg width="100%" height="92%" viewbox="0 0 219.5 66">
              <g>
                <rect class="battFill" x="4.583" y="5" fill="#72CC58" width="$battWidth%" height="56" stroke="#000000" stroke-width="1" stroke-miterlimit="10" />
        	<title>$battery_text</title>
              </g>
              <g>
                <path class="battOutline" d="M219.5,14.25h-11.456V0H0v66h208.044V51.75H219.5V14.25z M198.879,56H9.165V10h189.714V56z" stroke="#000000" stroke-width="1" stroke-miterlimit="10"/>
              </g>
            </svg>
        </div>
END
}


$style = <<END;
<style>
.container {
    display: flex;
}


.navbar {
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 10px;
}

.menu {
    display: flex;
    gap: 15px;
}

.menu a {
    text-decoration: none;
    color: black;
}


.grid {
    display: flex;
    flex-wrap: wrap;
    gap: 20px;
}

.item {
    flex: 1 1 calc(25% - 20px);
    background-color: lightgrey;
    padding: 20px;
    box-sizing: border-box;
    text-align: center;
}


.card-container {
    display: flex;
    flex-wrap: wrap;
    gap: 20px;
}

.card {
    flex: 1 1 calc(33.333% - 20px);
    background-color: #f8f8f8;
    padding: 20px;
    box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
    box-sizing: border-box;
}

.card-header, .card-content, .card-footer {
    margin-bottom: 10px;
}




.dashboard {
    display: flex;
    flex-direction: column;
    height: 100vh;
}

.dashboard-header, .dashboard-footer {
    background-color: #333;
    color: white;
    text-align: center;
    padding: 10px;
}

.dashboard-content {
    display: flex;
    flex: 1;
}

.sidebar {
    flex: 1;
    background-color: #ccc;
    padding: 20px;
}

.main-panel {
    flex: 3;
    background-color: #f0f0f0;
    padding: 20px;
}



* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
}
body {
	display: flex;
	align-items: center;
	justify-content: center;
	min-height: 100vh;
	background-color: #99A1AF;
	font-family: poppins;
	text-align: center;
}
.wrapper {
	padding: 40px;
	display: flex;
	align-items: center;
	justify-content: center;
	flex-wrap: wrap;
}
.box-area {
	width: 350px;
	margin: 25px;
	padding: 40px;
	background-color: #f5f5f5;
	transition: all 0.6s ease-in-out;
}
.box-area .icon-area {
	width: 100%;
	margin-bottom: 40px;
}
.icon-area i {
	font-size: 70px;
	color: #262626;
}
.box-area h6 {
	margin-bottom: 10px;
	color: #262626;
	font-size: 50px;
	font-family: bebas neue;
}
.box-area:hover {
	background-color: #161619;
	box-shadow: 15px 15px 30px rgba(0, 0, 0, 0.3);
}
.box-area:hover i {
	color: #fff;
}
.box-area:hover h6 {
	color: #fff;
}
.box-area:hover p {
	color: #fff;
}


.box-area table, th, td {
	font-size: 22px;
	color: black;
	border: 1px solid black;
	padding: 2px;
}

.box-area:hover table {
	color: white;
	border: 1px solid white;
}

.box-area:hover th {
	color: white;
	border: 1px solid white;
}

.box-area:hover td {
	color: white;
	border: 1px solid white;
}

.box-area:hover svg {
	fill: #fff;
}
</style>
END

$template_str = <<END;	
<body>
    <div class="wrapper">

      <div class="box-area" qemu>
        <div class="icon-area">
          <i class="lni lni-island"></i>
        </div>
        <h6>QEMU</h6>
        <table>
          $qemu_str
        </table>
	</center>
      </div>

      <div class="box-area custom">
        <div class="icon-area">
          <i class="lni lni-mashroom"></i>
        </div>
        <h6>Host</h6>
        <h3>CPU</h3>
        <p>$cpu_str<p>
        <h3>Memory</h3>
        <p>$mem_str</p>
        <h6>Sensors</h6>
        <p>$sens_str</p>
      </div>

      $wifi_str

      $batt_Str
       
      </div>
    </div>    

END
