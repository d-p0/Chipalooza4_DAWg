v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -620 -450 -520 -450 {lab=#net1}
N -620 -410 -620 -340 {lab=0}
N -620 -430 -550 -430 {lab=Y}
N -550 -430 -550 -330 {lab=Y}
C {vsource.sym} -520 -420 0 0 {name=V2 value=1.8 savecurrent=false}
C {gnd.sym} -620 -340 0 0 {name=l1 lab=0}
C {lab_pin.sym} -550 -330 0 0 {name=p1 sig_type=std_logic lab=Y
}
C {gnd.sym} -520 -390 0 0 {name=l2 lab=0}
C {code_shown.sym} -1230 -250 0 0 {name=s1 only_toplevel=false value=".control
save all
tran 10p 5n uic
meas tran t1 WHEN v(y)=0.9 RISE=5
meas tran t2 WHEN v(y)=0.9 RISE=15
meas tran tper param='(t2-t1)/10'
meas tran freq param='1/tper'
meas tran vmax MAX v(Y) from=1n to=5n
meas tran vmin MIN v(Y) from=1n to=5n
meas tran iavg AVG i(V2) from=1n to=5n
plot v(y)
.endc"}
C {code_shown.sym} -840 -60 0 0 {name=s2 only_toplevel=false value=".lib /foss/pdks/sky130A/libs.tech/ngspice/sky130.lib.spice tt"}
C {ring_oscillator_1.sym} -770 -430 0 0 {name=x1}
