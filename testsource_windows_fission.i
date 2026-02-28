point Cf-252 fission source in a cylinder of water
c begin cell cards
1 1 -1.      -1 -2  3       #4 #5 #6 #7   imp:n=1     $water
2 2 -7.92  1 -2 3  -4         imp:n=1    $steel PV
3 3 -0.005               -800  -881 882       imp:n=1   $BF3 detector    
4 4 -10       -1 -2  3        6 -7    imp:n=1  $uranium plate 1
5 4 -10       -1 -2  3        8 -9    imp:n=1  $uranium plate 2
6 4 -10       -1 -2  3        10 -11    imp:n=1  $uranium plate 3
7 4 -10       -1 -2  3        12 -13    imp:n=1  $uranium plate 4
10 5 -0.001           -990 -991 992 #1 #2 #3 #4 #5 #6 #7       imp:n=1   $air 
99 0            990:991:-992  imp:n=0     $graveyard
c end cell cards

c begin surface specs
1 cz 45            $steel shell inner radius
2 pz 10             $top plane
3 pz -10            $bottom plane
c rcc 0 -10 0 0 20 0 25
4 cz 40            $steel shell outer radius
6 px 10             $fuel plate 1 inner
7 px 12.5           $fuel plate 1 outer
8 px 17.5             $fuel plate 2 inner
9 px 20           $fuel plate 2 outer
10 px 25             $fuel plate 3 inner
11 px 27.5           $fuel plate 3 outer
12 px 32.5             $fuel plate 4 inner
13 px 35           $fuel plate 4 outer
800 c/z 49 0 3          $helium sphere, 5cm radius
881 pz 5 
882 pz -5
990 cz 250         $graveyard
991 pz 50
992 pz -50
c end surface cards

c begin data section
mode n 
sdef erg=d1 pos=5 5 0
sp1 -3 1.025 2.926 $watt fission spectium for cf-252
c NONU
m1 1001.10c .66667 &
   8016.10c .33333
m2 24052.10c -0.190 &$Cr
   25055.10c -0.020 &$Mn
   26056.10c -0.695 &$Fe
   28059.10c -0.095  $Ni
m3 5010.10c 0.25 &
   9019.10c 0.75  $BF3
m4 92235.10c 1 $U-235
m5        6012 -1.24000E-04
          7014 -7.52324E-01
          7015 -2.94416E-03
          8016 -2.31687E-01
          8017 -9.36043E-05
         18036 -3.85273E-05
         18038 -7.66726E-06
         18040 -1.27808E-02
         NLIB=10c
f1:n 800 6 7
f4:n 3         $tally the average neutron flux in the detector
WWG 4 0 0.5 0
Mesh GEOM=RZT  ORIGIN= 0 0 -15 &
   IMESH= 60 &
   IINTS= 30 &
   JMESH = 30 &
   JINTS = 6 &
   KMESH = 1 &
   KINTS = 6 &
   REF= 7 15 .25 
nps 100000       $terminate after ### neutron histories
WWP:N 15 3 J J -1 J J J 0 0 0
print
c end data section
