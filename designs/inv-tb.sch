v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -230 -20 -150 -20 {lab=#net1}
N 150 -20 250 -20 {lab=#net2}
N 150 20 150 90 {lab=0}
N 150 -0 220 -0 {lab=Y}
N 220 0 220 100 {lab=Y}
C {new_inv.sym} 0 0 0 0 {name=x1}
C {vsource.sym} -230 10 0 0 {name=V1 value=0 savecurrent=false}
C {vsource.sym} 250 10 0 0 {name=V2 value=1.8 savecurrent=false}
C {gnd.sym} 150 90 0 0 {name=l1 lab=0}
C {lab_pin.sym} 220 100 0 0 {name=p1 sig_type=std_logic lab=Y
}
C {gnd.sym} 250 40 0 0 {name=l2 lab=0}
C {gnd.sym} -230 40 0 0 {name=l3 lab=0}
C {code_shown.sym} -60 170 0 0 {name=s1 only_toplevel=false value=".control
dc V1 0 1.8 0.01
plot v(y)
.endc"}
C {code_shown.sym} -70 270 0 0 {name=s2 only_toplevel=false value=".lib /foss/pdks/sky130A/libs.tech/ngspice/sky130.lib.spice tt"}
