v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -350 -420 -250 -420 {lab=#net1}
N -350 -380 -350 -310 {lab=0}
N -290 -400 -280 -400 {lab=Y}
N -290 -400 -290 -160 {lab=Y}
N -350 -400 -290 -400 {lab=Y}
N -1010 -345 -1010 -340 {lab=0}
N -1010 -420 -650 -420 {lab=#net2}
N -1010 -420 -1010 -405 {lab=#net2}
N -1010 -340 -950 -340 {lab=0}
N -950 -340 -650 -340 {lab=0}
N -950 -340 -650 -380 {lab=0}
N -950 -340 -650 -360 {lab=0}
N -1010 -350 -1010 -345 {lab=0}
N -950 -400 -650 -400 {lab=#net3}
C {vsource.sym} -250 -390 0 0 {name=V2 value=1.8 savecurrent=false}
C {gnd.sym} -350 -310 0 0 {name=l1 lab=0}
C {lab_pin.sym} -290 -160 0 0 {name=p1 sig_type=std_logic lab=Y
}
C {gnd.sym} -250 -360 0 0 {name=l2 lab=0}
C {code_shown.sym} -1130 -255 0 0 {name=s1 only_toplevel=false value=".control
save all
tran 1n 500n 
meas tran t1 WHEN v(y)=0.9 RISE=1 TD=10n
meas tran t2 WHEN v(y)=0.9 RISE=21 TD=10n
meas tran vmax MAX v(y) from=10n to=50n
meas tran vavg AVG v(y) from=10n to=50n
meas tran vmin MIN v(y) from=10n to=50n
meas tran iavg AVG i(V2) from=10n to=50n
let tper = (t2 - t1)/20
let freq = 1/tper
echo Period = $&tper s  Frequency = $&freq Hz
plot v(y)
.endc"}
C {code_shown.sym} -570 -20 0 0 {name=s2 only_toplevel=false value=".lib /foss/pdks/sky130A/libs.tech/ngspice/sky130.lib.spice tt"}
C {vsource.sym} -950 -370 0 0 {name=V1 value=1.8 savecurrent=false}
C {gnd.sym} -950 -340 0 0 {name=l3 lab=0}
C {DCO_1.sym} -500 -380 0 0 {name=x1}
C {vsource.sym} -1010 -375 0 0 {name=V3 value=1.8 savecurrent=false}
