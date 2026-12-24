v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -720 -630 -620 -630 {lab=#net1}
N -720 -590 -720 -520 {lab=0}
N -660 -610 -650 -610 {lab=#net2}
N -1090 -630 -1090 -620 {lab=#net3}
N -1090 -630 -1020 -630 {lab=#net3}
N -660 -610 -660 -480 {lab=#net2}
N -720 -610 -660 -610 {lab=#net2}
N -660 -420 -660 -370 {lab=Y}
C {vsource.sym} -620 -600 0 0 {name=V2 value=1.8 savecurrent=false}
C {gnd.sym} -720 -520 0 0 {name=l1 lab=0}
C {lab_pin.sym} -660 -370 0 0 {name=p1 sig_type=std_logic lab=Y
}
C {gnd.sym} -620 -570 0 0 {name=l2 lab=0}
C {code_shown.sym} -1510 -470 0 0 {name=s1 only_toplevel=false value=".control
save all
tran 50p 500n 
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
C {code_shown.sym} -940 -240 0 0 {name=s2 only_toplevel=false value=".lib /foss/pdks/sky130A/libs.tech/ngspice/sky130.lib.spice tt"}
C {VCO_1.sym} -870 -610 0 0 {name=x1}
C {vsource.sym} -1090 -590 0 0 {name=V1 value="pwl(0 1.8 1n 1.8 1.1n 1.8)" savecurrent=false}
C {gnd.sym} -1090 -560 0 0 {name=l3 lab=0}
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_fd_pr/cap_mim_m3_1.sym} -660 -450 0 0 {name=C1 model=cap_mim_m3_1 W=3 L=1 MF=1 spiceprefix=X}
