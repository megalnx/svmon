#!/usr/bin/perl

use vars qw/ $battery_percent /;

# adjust batwidth to fit svg size
my $battWidth    = $SVmon::get_values::battery_percent - 10;
my $battText     = $SVmon::gen_page::battery_text;
my @sensors      = @SVmon::get_values::sensors;
my @wireless     = @SVmon::get_values::wireless;

#$wifiStrength s]


print $battText;

print @wifiStrenght;

##if ( $qemu_info ) {
##  $qemu_str = $qemu_info;
##} else {
##  $qemu_str = "";
##};
##

$host_str = <<END;
      <div class="box f">
        CPU: $SVmon::Host::cpuUsage
        Mem: $SVmon::Host::memUsage
      </div>
END

if ( scalar(@sensors) ne 0 ) { 
  $sens_str = <<END;
      <div class="box f">
END
  foreach my $sens ( @sensors ) {
    $sens_str .= <<END;
        $sens
END
  }
  $sens_str .= <<END;
      </div>
END
} else {
  $sens_str = "";
}


if ( scalar(@wireless) ne 0 ) { 
  $wifi_str = "";

  foreach my $wif ( @wireless ) {

    my ($devName, $devType, $devSignal) = split /:/, $wif; 

    if ( defined $devSignal ) {
      $wifi_str .= <<END;
      <div class="box e">
        <div class="waveStrength-$wifi_signal">
          <div class="wv4 wave" style="">
            <div class="wv3 wave" style="">
              <div class="wv2 wave" style="">
                <div class="wv1 wave">
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>
END
    }
    if ( $devType eq "ap" ) {
      $wifi_str .= <<END;
      <div class="box f">
        <p>AP Enabled</p>
      </div>
END
    }
  }
} else {
  $wifi_str = "";
}


if ( $batt_str ) {
$batt_str = <<END;
      <div class="box f">
        <div class="battery_svg">
            <svg width="100%" height="92%" viewbox="0 0 219.5 66">
              <g>
                <rect class="fill" x="4.583" y="5" fill="#72CC58" width="$battWidth%" height="56" stroke="#000000" stroke-width="1" stroke-miterlimit="10" />
        	<title>$battery_text</title>
              </g>
              <g>
                <path class="outline" d="M219.5,14.25h-11.456V0H0v66h208.044V51.75H219.5V14.25z M198.879,56H9.165V10h189.714V56z" stroke="#000000" stroke-width="1" stroke-miterlimit="10"/>
              </g>
            </svg>
        </div>
      </div>
END
} else {
  $batt_str = "";
}

$style = <<END;
<style>
\@media only screen and (max-width: 720px) and (min-width: 240px){
  table.Table thead th {
    font-size: 16px;
  }
  table.Table tbody td {
    font-size: 15px;
  }
}

\@media only screen and (max-width: 720px){
  table.Table thead th {
    font-size: 14px;
  }
  table.Table tbody td {
    font-size: 13px;
  }

}
table.Table {
  border: 0px solid #1C6EA4;
  background-color: #EEEEEE;
  width: 100%;
  text-align: left;
  border-collapse: collapse;
}
table.Table td, table.Table th {
  border: 1px solid #AAAAAA;
  padding: 3px 2px;
}
table.Table thead {
  background: #000000;
  background: -moz-linear-gradient(top, #404040 0%, #191919 66%, #000000 100%);
  background: -webkit-linear-gradient(top, #404040 0%, #191919 66%, #000000 100%);
  background: linear-gradient(to bottom, #404040 0%, #191919 66%, #000000 100%);
  border-bottom: 2px solid #444444;
}
table.Table thead th {
  font-weight: bold;
  color: #FFFFFF;
  border-left: 2px solid #D0E4F5;
}
table.Table thead th:first-child {
  border-left: none;
}

table.Table tfoot {
  font-size: 11px;
  font-weight: normal;
  color: #FFFFFF;
  border-top: 2px solid #444444;
}
table.Table tfoot td {
  font-size: 11px;
}
table.Table tfoot .links {
  text-align: right;
}
table.Table tfoot .links a{
  display: inline-block;
  background: #000000;
  color: #FFFFFF;
  padding: 2px 8px;
  border-radius: 5px;
}
\@media only screen and (max-width: 720px) and (min-width: 240px){
  table.Table thead th {
    font-size: 16px;
  }
  table.Table tbody td {
    font-size: 15px;
  }
}

\@media only screen and (max-width: 720px){
  table.Table thead th {
    font-size: 14px;
  }
  table.Table tbody td {
    font-size: 13px;
  }

}
table.Table {
  border: 0px solid #1C6EA4;
  background-color: #EEEEEE;
  width: 100%;
  text-align: left;
  border-collapse: collapse;
}
table.Table td, table.Table th {
  border: 1px solid #AAAAAA;
  padding: 3px 2px;
}
table.Table thead {
  background: #000000;
  background: -moz-linear-gradient(top, #404040 0%, #191919 66%, #000000 100%);
  background: -webkit-linear-gradient(top, #404040 0%, #191919 66%, #000000 100%);
  background: linear-gradient(to bottom, #404040 0%, #191919 66%, #000000 100%);
  border-bottom: 2px solid #444444;
}
table.Table thead th {
  font-weight: bold;
  color: #FFFFFF;
  border-left: 2px solid #D0E4F5;
}
table.Table thead th:first-child {
  border-left: none;
}

table.Table tfoot {
  font-size: 11px;
  font-weight: normal;
  color: #FFFFFF;
  border-top: 2px solid #444444;
}
table.Table tfoot td {
  font-size: 11px;
}
table.Table tfoot .links {
  text-align: right;
}
table.Table tfoot .links a{
  display: inline-block;
  background: #000000;
  color: #FFFFFF;
  padding: 2px 8px;
  border-radius: 5px;
}

@mixin getWifi($size) {
  $anim: 1.5s linear infinite;
  $border-width: $size/2.35;
  $line-color: #444;
  $line-color-weak: rgba($line-color, 0.4);
  $trans: 0.3s linear;
  
  box-sizing: border-box;
  background-color: transparent;
  border: $size/2 solid transparent;
  border-top-color: $line-color;
  border-radius: $size / 2;
  height: $size;
  left: 50%;
  position: absolute;
  top: 50%;
  transition: border-top-color $trans;
  width: $size;
  
  &:before,
  &:after {
    content: "";
    box-sizing: border-box;
    background-color: transparent;
    border: $border-width/1.2 solid transparent;
    border-top-color: $line-color;
    position: absolute;
    transition: border-top-color $trans;
  }
  
  &:before {
    border-radius: $size;
    height: $size*2;
    left: -$size;
    top: -$size;
    width: $size*2;
  }
  
  &:after {
    border-radius: $size*3;
    height: $size*3;
    left: -$size*1.5;
    top: -$size*1.5;
    width: $size*3;
  }
  
  &.loading {
    animation: blink-1 $anim;
    
    &:before {
      animation: blink-2 $anim;
    }
    
    &:after {
      animation: blink-3 $anim;
    }
  }
  
  &.none:not(.loading) {
    border-top-color: $line-color-weak;
    
    &:before,
    &:after {
      border-top-color: $line-color-weak;
    }
  }
  
  &.weak:not(.loading) {
    &:before,
    &:after {
      border-top-color: $line-color-weak;
    }
  }
  
  &.medium:not(.loading) {
    &:after {
      border-top-color: $line-color-weak;
    }
  }
  
  @at-root {
    @keyframes blink-1 {
      0% {
        border-top-color: $line-color-weak;
      }

      50%,
      100% {
        border-top-color: $line-color;
      }
    }
    
    @keyframes blink-2 {
      0%,
      100% {
        border-top-color: $line-color;
      }
      
      50% {
        border-top-color: $line-color-weak;
      }
    }
    
    @keyframes blink-3 {
      0%,
      50% {
        border-top-color: $line-color;
      }
      
      100% {
        border-top-color: $line-color-weak;
      }
    }
  }
}

.wifi {
  @include getWifi(120px);
  transform: translate(-25%);
}';


\@media only screen and (max-width: 720px) and (min-width: 240px){
  h2 {
    font-size: 38px;
  }
  h3 {
    font-size: 32px;
  }
  .battery_svg {
    transform: rotate(-90deg);
    height: 90%;
    width: 90%;
  }
}

\@media only screen and (max-width: 720px){
  h2 {
    font-size: 18px;
  }
  h3 {
    font-size: 12px;
  }
  .battery_svg {
    height: 90%;
    width: 80%;
  }
}

h2 {
  border-bottotop: 2px solid #1375b0;
  width: 100%;
  float: none;
  display: flex;
  font-family: "Courier";
}

h2::before {
  content: "";
  display: block;
  position: relative;
  top: 0px;
  left: 0;
  font-size: 36px;
  font-family: "Courier";
  padding: 1px 4px;
}

.footer {
  padding: 8px;
  margin-top: 7px;
  text-align: center;
  background: #e5e5e5;
  font-size:10px;
}


.main {
  float: left;
  width: 60%;
  padding: 0 20px;
}


.container {
  display: grid;
  grid-template-rows: 100px;
  grid-auto-rows: 100px;
  grid-template-columns: repeat(auto-fit, minmax(100px, 1fr));
  gap: 10px;
}

.container-header2 {
  display: grid;
  grid-template-rows: 100px;
  grid-auto-rows: 100px;
  grid-template-columns: repeat(auto-fit, minmax(100px, 1fr));
  gap: 10px;
}


  .wrapper {
    display: grid;
    grid-gap: 10px;
    grid-template-columns: repeat(auto-fit, [col] minmax(120px, 1fr) ) ;
    grid-template-rows: repeat(2, [row] auto  );
    background-color: #fff;
    color: #444;
  }

  .box {
    background-color: #444;
    color: #fff;
    border-radius: 5px;
    padding: 14px;
    font-size: 100%;
  }

  .box .box {
    background-color: #ccc;
    color: #444;
  }

  .a {
    grid-column: col / span 2;
    grid-row: row;
  }

  .b {
    grid-column: col 3 / span 2;
    grid-row: row ;
    display: grid;
    grid-gap: 10px;
    grid-template-columns: 1fr 1fr;
  }

  .systray {
    grid-column: col 3 / span 2;
    grid-row: row ;
    display: grid;
    grid-gap: 10px;
    grid-template-columns: 1fr 1fr;
    font-size: 11px;
  }

  .f_wifi {
    grid-column: 1;
    grid-row: 1;
  }

  .g_battery {
    grid-column: 2;
    grid-row: 1;
    align-content: center;
  }

  .c {
    grid-column: col / span 2;
    grid-row: row 2;
  }

  .d {
    grid-column: col 3 / span 2;
    grid-row: row 2;
    display: grid;
    grid-gap: 10px;
    grid-template-columns: inherit;
  }

  .e {
    grid-column: 1;
    grid-row: 2;
    align-content: center;
    grid-area: initial;
  }

  .f {
    grid-column: 2;
    grid-row: 2;
    align-content: center;
    grid-area: initial;
  }


.grid-container--fit {
    grid-template-columns: repeat(auto-fit, minmax(100px, 1fr));
}




.notemon {
  font-size: 11px;
  line-height: 0.8;
  background-color: lightgrey;
  width: 40%;
  height: 10%;
  border: 1px solid black;
  padding: 5px;
  margin: 5px;
}


        .container { 
            background-color: rgb(192, 192, 192); 
            width: 80%; 
            border-radius: 15px; 
        } 
  
        .skill { 
            background-color: rgb(116, 194, 92); 
            color: white; 
            padding: 1%; 
            text-align: right; 
            font-size: 18px; 
            border-radius: 15px; 
        } 
  
$battery_style	

.wrap {
  width: 90%;
  margin: 4em auto;
  padding-top: 4em;
}

if ( $battery_svg ) {
  $battery_svg
}

\@keyframes battery_charge {
  0% {transform: scaleX(0.1);}
  100% {transform: scale(1);}
}

\@keyframes battery_changeCol {
  0%, 5% {fill: red;}
  6%, 15% {fill: orange;} 
  16%, 100% {fill: #72CC58;}
}

\@keyframes draw {
  100%
}

/* wifi signal */
.wave {
	display: inline-block;
	border: 12px solid transparent;
	border-top-color: currentColor;
	border-radius: 60%;
	border-style: solid;
	margin: 4px;
	height: 10px;
}
   
.waveStrength-3 .wv4.wave,
.waveStrength-2 .wv4.wave,
.waveStrength-2 .wv3.wave,
.waveStrength-1 .wv4.wave,
.waveStrength-1 .wv3.wave,
.waveStrength-1 .wv2.wave {
	border-top-color: #eee;
}  


</style>
END


$template_str = <<END;
    <div style="background-color:#e5e5e5;padding:4px;text-align:center;">
      <h2>SlackVirt</h2>
    </div>

<div class="container-header">
  <div class="wrapper">
    <div class="box c">
      <h3>VMs</h3>
      <div class="box c">

        <table class="Table">
<tfoot>
<tr>
<td colspan="4">
<div class="links"><a href="#">&laquo;</a> <a class="active" href="#">1</a> <a href="#">2</a> <a href="#">&raquo;</a></div>
</td>
</tr>
</tfoot>


          $qemu_str
        </table>
      </div>
    </div>


    <div class="box d">
	    <h3>Host</h3>
      $host_str
      $sens_str
      $wifi_str
      $batt_str
    </div>
  </div>
</div>
END
