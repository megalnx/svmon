#!/usr/bin/perl

my $css_wifi = '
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

$style = <<END;
<style>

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

.menu {
  float: left;
  width: 40%;
  font-size: 12px;
  text-align: left;
}

.menu a {
  background-color: #e5e5e5;
  padding: 8px;
  margin-top: 7px;
  display: block;
  width: 100%;
  color: black;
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

  .d{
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
	border-radius: 50%;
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



