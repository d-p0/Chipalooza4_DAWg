v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -450 -440 -450 -400 {lab=VDD}
N -450 -160 -450 -130 {lab=GND}
N -320 -290 -310 -290 {lab=Y}
N -620 -290 -620 -220 {lab=#net1}
N -620 -440 -620 -400 {lab=VDD}
N -620 -160 -620 -130 {lab=GND}
N -620 -340 -620 -290 {lab=#net1}
N -790 -440 -790 -400 {lab=VDD}
N -450 -290 -320 -290 {lab=Y}
N -620 -440 -450 -440 {lab=VDD}
N -790 -440 -620 -440 {lab=VDD}
N -620 -130 -450 -130 {lab=GND}
N -790 -130 -620 -130 {lab=GND}
N -620 -460 -620 -440 {lab=VDD}
N -620 -130 -620 -100 {lab=GND}
N -450 -290 -450 -220 {lab=Y}
N -450 -340 -450 -290 {lab=Y}
N -790 -290 -790 -220 {lab=#net2}
N -790 -160 -790 -130 {lab=GND}
N -790 -340 -790 -290 {lab=#net2}
N -960 -290 -960 -30 {lab=Y}
N -960 -30 -320 -30 {lab=Y}
N -320 -290 -320 -30 {lab=Y}
N -830 -290 -830 -190 {lab=Y}
N -960 -290 -830 -290 {lab=Y}
N -830 -370 -830 -290 {lab=Y}
N -660 -290 -660 -190 {lab=#net2}
N -790 -290 -660 -290 {lab=#net2}
N -660 -370 -660 -290 {lab=#net2}
N -490 -290 -490 -190 {lab=#net1}
N -620 -290 -490 -290 {lab=#net1}
N -490 -370 -490 -290 {lab=#net1}
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_fd_pr/nfet3_01v8.sym} -470 -190 0 0 {name=M1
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
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_fd_pr/pfet3_01v8.sym} -470 -370 0 0 {name=M2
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
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_fd_pr/nfet3_01v8.sym} -640 -190 0 0 {name=M3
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
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_fd_pr/pfet3_01v8.sym} -640 -370 0 0 {name=M4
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
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_fd_pr/nfet3_01v8.sym} -810 -190 0 0 {name=M5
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
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_fd_pr/pfet3_01v8.sym} -810 -370 0 0 {name=M6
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
C {opin.sym} -310 -290 0 0 {name=p1 lab=Y
}
C {iopin.sym} -620 -460 0 0 {name=p2 lab=VDD}
C {iopin.sym} -620 -100 0 0 {name=p3 lab=GND}
