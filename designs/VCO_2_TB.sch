v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -650 -635 -550 -635 {lab=#net1}
N -650 -595 -650 -525 {lab=0}
N -1020 -635 -1020 -625 {lab=#net2}
N -1020 -635 -950 -635 {lab=#net2}
N -950 -635 -950 -630 {lab=#net2}
N -950 -640 -950 -635 {lab=#net2}
N -650 -635 -650 -630 {lab=#net1}
N -650 -640 -650 -635 {lab=#net1}
N -600 -620 -600 -610 {lab=Y}
N -650 -610 -600 -610 {lab=Y}
C {vsource.sym} -550 -605 0 0 {name=V2 value=1.8 savecurrent=false}
C {gnd.sym} -650 -525 0 0 {name=l1 lab=0}
C {lab_pin.sym} -600 -615 0 0 {name=p1 sig_type=std_logic lab=Y
}
C {gnd.sym} -550 -575 0 0 {name=l2 lab=0}
C {code_shown.sym} -1440 -475 0 0 {name=s1 only_toplevel=false value=".control
save all
tran 5p 5n 
meas tran t1 WHEN v(y)=0.9 RISE=1 TD=10n
meas tran t2 WHEN v(y)=0.9 RISE=6 TD=10n
meas tran vmax MAX v(y) from=30n to=50n
meas tran vavg AVG v(y) from=30n to=50n
meas tran vmin MIN v(y) from=30n to=50n
meas tran iavg AVG i(V2) from=30n to=50n
let tper = (t2 - t1)/5
let freq = 1/tper
echo Period = $&tper s  Frequency = $&freq Hz
plot v(y)
.endc"}
C {code_shown.sym} -870 -245 0 0 {name=s2 only_toplevel=false value=".lib /foss/pdks/sky130A/libs.tech/ngspice/sky130.lib.spice tt"}
C {vsource.sym} -1020 -595 0 0 {name=V1 value=0 savecurrent=false}
C {gnd.sym} -1020 -565 0 0 {name=l3 lab=0}
C {VCO_2.sym} -800 -610 0 0 {name=x1}
