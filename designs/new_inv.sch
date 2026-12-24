v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -40 -30 -40 70 {lab=A}
N -0 -30 -0 40 {lab=xxx}
N 0 -180 0 -140 {lab=VDD}
N -0 100 -0 130 {lab=GND}
N -170 -30 -40 -30 {lab=A}
N -40 -110 -40 -30 {lab=A}
N -0 -30 140 -30 {lab=xxx}
N 0 -80 -0 -30 {lab=xxx}
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_fd_pr/nfet3_01v8.sym} -20 70 0 0 {name=M1
W=1
L=0.15
body=GND
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_fd_pr/pfet3_01v8.sym} -20 -110 0 0 {name=M2
W=1
L=0.15
body=VDD
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_01v8
spiceprefix=X
}
C {iopin.sym} 0 130 0 0 {name=p2 lab=GND
}
C {iopin.sym} 0 -180 0 0 {name=p3 lab=VDD
}
C {ipin.sym} -170 -30 0 0 {name=p4 lab=A}
C {opin.sym} 140 -30 0 0 {name=p1 lab=Y
}
