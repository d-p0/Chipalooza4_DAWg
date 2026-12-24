v {xschem version=3.4.8RC file_version=1.3}
G {}
K {type=subcircuit
format="@name @pinlist @symname"
template="name=x1"
}
V {}
S {}
F {}
E {}
B 5 -87.5 -42.5 -82.5 -37.5 {name=VDD dir=in }
N -85 35 5 35 {lab=out}
N -85 35 -85 50 {lab=out}
N -125 0 -125 75 {lab=in}
N -220 -0 -125 0 {lab=in
}
N -125 -10 -125 0 {lab=in}
N -85 20 -85 35 {lab=out}
C {vdd.sym} -85 -40 0 0 {name=l2 lab=VDD}
C {vsource.sym} -220 30 0 0 {name=V1 value=pulse(0 1.8 0.5ns 10ps 10ps 2ns 4ns) savecurrent=false}
C {gnd.sym} -220 60 0 0 {name=l1 lab=0}
C {code_shown.sym} -75 -190 0 0 {name=s2 only_toplevel=false value=.lib/foss/pdks/sky130A/libs.tech/ngspice/sky130.lib.spice tt}
C {pmos.sym} -105 -10 0 0 {name=M1 
model=DMP2035U 
device=DMP2035U 
m=1}
C {nmos.sym} -105 80 0 0 {name=M2 model=M2N7002 device=2N7002 footprint=SOT23 m=1}
C {gnd.sym} -85 110 0 0 {name=l3 lab=0}
C {lab_pin.sym} -85 -50 0 0 {name=p1 sig_type=std_logic lab=VDD
}
C {lab_pin.sym} -85 105 0 0 {name=p2 sig_type=std_logic lab=VSS
}
C {lab_pin.sym} -160 0 0 0 {name=p3 sig_type=std_logic lab=in
}
C {lab_pin.sym} -20 35 0 0 {name=p4 sig_type=std_logic lab=out}
