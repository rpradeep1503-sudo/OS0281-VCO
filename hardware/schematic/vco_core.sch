v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
C {pmos4_p_c1d.sym} 0 0 0 0 {name=M1
W=28u
L=2u
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 3.9e-6')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 3.9e-6)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 3.9e-6')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 3.9e-6)')"
nrd="expr('3.9e-6 / @W ')" nrs="expr('3.9e-6 / @W ')"
sa=0 sb=0 sd=0
model=P
spiceprefix=M
}
C {lab_pin.sym} -20 0 0 0 {name=l1 lab=PB}
C {lab_pin.sym} 20 -30 0 1 {name=l2 lab=VDD}
C {lab_pin.sym} 20 30 0 1 {name=l3 lab=PB}
C {lab_pin.sym} 20 0 0 1 {name=l4 lab=VDD}
C {nmos4_n_c1d.sym} 0 600 0 0 {name=M2
W=14u
L=2u
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 3.9e-6')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 3.9e-6)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 3.9e-6')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 3.9e-6)')"
nrd="expr('3.9e-6 / @W ')" nrs="expr('3.9e-6 / @W ')"
sa=0 sb=0 sd=0
model=N
spiceprefix=M
}
C {lab_pin.sym} -20 600 0 0 {name=l5 lab=VCTRL}
C {lab_pin.sym} 20 570 0 1 {name=l6 lab=PB}
C {lab_pin.sym} 20 630 0 1 {name=l7 lab=VSS}
C {lab_pin.sym} 20 600 0 1 {name=l8 lab=VSS}
C {pmos4_p_c1d.sym} 250 0 0 0 {name=M3
W=28u
L=2u
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 3.9e-6')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 3.9e-6)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 3.9e-6')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 3.9e-6)')"
nrd="expr('3.9e-6 / @W ')" nrs="expr('3.9e-6 / @W ')"
sa=0 sb=0 sd=0
model=P
spiceprefix=M
}
C {lab_pin.sym} 230 0 0 0 {name=l9 lab=PB}
C {lab_pin.sym} 270 -30 0 1 {name=l10 lab=VDD}
C {lab_pin.sym} 270 30 0 1 {name=l11 lab=SP1}
C {lab_pin.sym} 270 0 0 1 {name=l12 lab=VDD}
C {pmos4_p_c1d.sym} 250 150 0 0 {name=M4
W=14u
L=1.5u
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 3.9e-6')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 3.9e-6)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 3.9e-6')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 3.9e-6)')"
nrd="expr('3.9e-6 / @W ')" nrs="expr('3.9e-6 / @W ')"
sa=0 sb=0 sd=0
model=P
spiceprefix=M
}
C {lab_pin.sym} 230 150 0 0 {name=l13 lab=N5}
C {lab_pin.sym} 270 120 0 1 {name=l14 lab=SP1}
C {lab_pin.sym} 270 180 0 1 {name=l15 lab=N1}
C {lab_pin.sym} 270 150 0 1 {name=l16 lab=VDD}
C {pmos4_p_c1d.sym} 450 150 0 0 {name=M5
W=14u
L=1.5u
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 3.9e-6')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 3.9e-6)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 3.9e-6')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 3.9e-6)')"
nrd="expr('3.9e-6 / @W ')" nrs="expr('3.9e-6 / @W ')"
sa=0 sb=0 sd=0
model=P
spiceprefix=M
}
C {lab_pin.sym} 430 150 0 0 {name=l17 lab=EN}
C {lab_pin.sym} 470 120 0 1 {name=l18 lab=SP1}
C {lab_pin.sym} 470 180 0 1 {name=l19 lab=N1}
C {lab_pin.sym} 470 150 0 1 {name=l20 lab=VDD}
C {nmos4_n_c1d.sym} 250 300 0 0 {name=M6
W=14u
L=1.2u
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 3.9e-6')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 3.9e-6)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 3.9e-6')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 3.9e-6)')"
nrd="expr('3.9e-6 / @W ')" nrs="expr('3.9e-6 / @W ')"
sa=0 sb=0 sd=0
model=N
spiceprefix=M
}
C {lab_pin.sym} 230 300 0 0 {name=l21 lab=N5}
C {lab_pin.sym} 270 270 0 1 {name=l22 lab=N1}
C {lab_pin.sym} 270 330 0 1 {name=l23 lab=MID}
C {lab_pin.sym} 270 300 0 1 {name=l24 lab=VSS}
C {nmos4_n_c1d.sym} 250 450 0 0 {name=M7
W=14u
L=1.2u
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 3.9e-6')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 3.9e-6)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 3.9e-6')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 3.9e-6)')"
nrd="expr('3.9e-6 / @W ')" nrs="expr('3.9e-6 / @W ')"
sa=0 sb=0 sd=0
model=N
spiceprefix=M
}
C {lab_pin.sym} 230 450 0 0 {name=l25 lab=EN}
C {lab_pin.sym} 270 420 0 1 {name=l26 lab=MID}
C {lab_pin.sym} 270 480 0 1 {name=l27 lab=SN1}
C {lab_pin.sym} 270 450 0 1 {name=l28 lab=VSS}
C {nmos4_n_c1d.sym} 250 600 0 0 {name=M8
W=14u
L=2u
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 3.9e-6')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 3.9e-6)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 3.9e-6')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 3.9e-6)')"
nrd="expr('3.9e-6 / @W ')" nrs="expr('3.9e-6 / @W ')"
sa=0 sb=0 sd=0
model=N
spiceprefix=M
}
C {lab_pin.sym} 230 600 0 0 {name=l29 lab=VCTRL}
C {lab_pin.sym} 270 570 0 1 {name=l30 lab=SN1}
C {lab_pin.sym} 270 630 0 1 {name=l31 lab=VSS}
C {lab_pin.sym} 270 600 0 1 {name=l32 lab=VSS}
C {pmos4_p_c1d.sym} 650 0 0 0 {name=M9
W=28u
L=2u
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 3.9e-6')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 3.9e-6)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 3.9e-6')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 3.9e-6)')"
nrd="expr('3.9e-6 / @W ')" nrs="expr('3.9e-6 / @W ')"
sa=0 sb=0 sd=0
model=P
spiceprefix=M
}
C {lab_pin.sym} 630 0 0 0 {name=l33 lab=PB}
C {lab_pin.sym} 670 -30 0 1 {name=l34 lab=VDD}
C {lab_pin.sym} 670 30 0 1 {name=l35 lab=SP2}
C {lab_pin.sym} 670 0 0 1 {name=l36 lab=VDD}
C {pmos4_p_c1d.sym} 650 150 0 0 {name=M10
W=14u
L=1.5u
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 3.9e-6')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 3.9e-6)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 3.9e-6')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 3.9e-6)')"
nrd="expr('3.9e-6 / @W ')" nrs="expr('3.9e-6 / @W ')"
sa=0 sb=0 sd=0
model=P
spiceprefix=M
}
C {lab_pin.sym} 630 150 0 0 {name=l37 lab=N1}
C {lab_pin.sym} 670 120 0 1 {name=l38 lab=SP2}
C {lab_pin.sym} 670 180 0 1 {name=l39 lab=N2}
C {lab_pin.sym} 670 150 0 1 {name=l40 lab=VDD}
C {nmos4_n_c1d.sym} 650 300 0 0 {name=M11
W=7u
L=1.2u
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 3.9e-6')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 3.9e-6)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 3.9e-6')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 3.9e-6)')"
nrd="expr('3.9e-6 / @W ')" nrs="expr('3.9e-6 / @W ')"
sa=0 sb=0 sd=0
model=N
spiceprefix=M
}
C {lab_pin.sym} 630 300 0 0 {name=l41 lab=N1}
C {lab_pin.sym} 670 270 0 1 {name=l42 lab=N2}
C {lab_pin.sym} 670 330 0 1 {name=l43 lab=SN2}
C {lab_pin.sym} 670 300 0 1 {name=l44 lab=VSS}
C {nmos4_n_c1d.sym} 650 600 0 0 {name=M12
W=14u
L=2u
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 3.9e-6')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 3.9e-6)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 3.9e-6')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 3.9e-6)')"
nrd="expr('3.9e-6 / @W ')" nrs="expr('3.9e-6 / @W ')"
sa=0 sb=0 sd=0
model=N
spiceprefix=M
}
C {lab_pin.sym} 630 600 0 0 {name=l45 lab=VCTRL}
C {lab_pin.sym} 670 570 0 1 {name=l46 lab=SN2}
C {lab_pin.sym} 670 630 0 1 {name=l47 lab=VSS}
C {lab_pin.sym} 670 600 0 1 {name=l48 lab=VSS}
C {pmos4_p_c1d.sym} 900 0 0 0 {name=M13
W=28u
L=2u
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 3.9e-6')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 3.9e-6)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 3.9e-6')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 3.9e-6)')"
nrd="expr('3.9e-6 / @W ')" nrs="expr('3.9e-6 / @W ')"
sa=0 sb=0 sd=0
model=P
spiceprefix=M
}
C {lab_pin.sym} 880 0 0 0 {name=l49 lab=PB}
C {lab_pin.sym} 920 -30 0 1 {name=l50 lab=VDD}
C {lab_pin.sym} 920 30 0 1 {name=l51 lab=SP3}
C {lab_pin.sym} 920 0 0 1 {name=l52 lab=VDD}
C {pmos4_p_c1d.sym} 900 150 0 0 {name=M14
W=14u
L=1.5u
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 3.9e-6')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 3.9e-6)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 3.9e-6')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 3.9e-6)')"
nrd="expr('3.9e-6 / @W ')" nrs="expr('3.9e-6 / @W ')"
sa=0 sb=0 sd=0
model=P
spiceprefix=M
}
C {lab_pin.sym} 880 150 0 0 {name=l53 lab=N2}
C {lab_pin.sym} 920 120 0 1 {name=l54 lab=SP3}
C {lab_pin.sym} 920 180 0 1 {name=l55 lab=N3}
C {lab_pin.sym} 920 150 0 1 {name=l56 lab=VDD}
C {nmos4_n_c1d.sym} 900 300 0 0 {name=M15
W=7u
L=1.2u
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 3.9e-6')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 3.9e-6)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 3.9e-6')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 3.9e-6)')"
nrd="expr('3.9e-6 / @W ')" nrs="expr('3.9e-6 / @W ')"
sa=0 sb=0 sd=0
model=N
spiceprefix=M
}
C {lab_pin.sym} 880 300 0 0 {name=l57 lab=N2}
C {lab_pin.sym} 920 270 0 1 {name=l58 lab=N3}
C {lab_pin.sym} 920 330 0 1 {name=l59 lab=SN3}
C {lab_pin.sym} 920 300 0 1 {name=l60 lab=VSS}
C {nmos4_n_c1d.sym} 900 600 0 0 {name=M16
W=14u
L=2u
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 3.9e-6')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 3.9e-6)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 3.9e-6')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 3.9e-6)')"
nrd="expr('3.9e-6 / @W ')" nrs="expr('3.9e-6 / @W ')"
sa=0 sb=0 sd=0
model=N
spiceprefix=M
}
C {lab_pin.sym} 880 600 0 0 {name=l61 lab=VCTRL}
C {lab_pin.sym} 920 570 0 1 {name=l62 lab=SN3}
C {lab_pin.sym} 920 630 0 1 {name=l63 lab=VSS}
C {lab_pin.sym} 920 600 0 1 {name=l64 lab=VSS}
C {pmos4_p_c1d.sym} 1150 0 0 0 {name=M17
W=28u
L=2u
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 3.9e-6')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 3.9e-6)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 3.9e-6')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 3.9e-6)')"
nrd="expr('3.9e-6 / @W ')" nrs="expr('3.9e-6 / @W ')"
sa=0 sb=0 sd=0
model=P
spiceprefix=M
}
C {lab_pin.sym} 1130 0 0 0 {name=l65 lab=PB}
C {lab_pin.sym} 1170 -30 0 1 {name=l66 lab=VDD}
C {lab_pin.sym} 1170 30 0 1 {name=l67 lab=SP4}
C {lab_pin.sym} 1170 0 0 1 {name=l68 lab=VDD}
C {pmos4_p_c1d.sym} 1150 150 0 0 {name=M18
W=14u
L=1.5u
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 3.9e-6')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 3.9e-6)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 3.9e-6')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 3.9e-6)')"
nrd="expr('3.9e-6 / @W ')" nrs="expr('3.9e-6 / @W ')"
sa=0 sb=0 sd=0
model=P
spiceprefix=M
}
C {lab_pin.sym} 1130 150 0 0 {name=l69 lab=N3}
C {lab_pin.sym} 1170 120 0 1 {name=l70 lab=SP4}
C {lab_pin.sym} 1170 180 0 1 {name=l71 lab=N4}
C {lab_pin.sym} 1170 150 0 1 {name=l72 lab=VDD}
C {nmos4_n_c1d.sym} 1150 300 0 0 {name=M19
W=7u
L=1.2u
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 3.9e-6')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 3.9e-6)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 3.9e-6')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 3.9e-6)')"
nrd="expr('3.9e-6 / @W ')" nrs="expr('3.9e-6 / @W ')"
sa=0 sb=0 sd=0
model=N
spiceprefix=M
}
C {lab_pin.sym} 1130 300 0 0 {name=l73 lab=N3}
C {lab_pin.sym} 1170 270 0 1 {name=l74 lab=N4}
C {lab_pin.sym} 1170 330 0 1 {name=l75 lab=SN4}
C {lab_pin.sym} 1170 300 0 1 {name=l76 lab=VSS}
C {nmos4_n_c1d.sym} 1150 600 0 0 {name=M20
W=14u
L=2u
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 3.9e-6')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 3.9e-6)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 3.9e-6')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 3.9e-6)')"
nrd="expr('3.9e-6 / @W ')" nrs="expr('3.9e-6 / @W ')"
sa=0 sb=0 sd=0
model=N
spiceprefix=M
}
C {lab_pin.sym} 1130 600 0 0 {name=l77 lab=VCTRL}
C {lab_pin.sym} 1170 570 0 1 {name=l78 lab=SN4}
C {lab_pin.sym} 1170 630 0 1 {name=l79 lab=VSS}
C {lab_pin.sym} 1170 600 0 1 {name=l80 lab=VSS}
C {pmos4_p_c1d.sym} 1400 0 0 0 {name=M21
W=28u
L=2u
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 3.9e-6')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 3.9e-6)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 3.9e-6')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 3.9e-6)')"
nrd="expr('3.9e-6 / @W ')" nrs="expr('3.9e-6 / @W ')"
sa=0 sb=0 sd=0
model=P
spiceprefix=M
}
C {lab_pin.sym} 1380 0 0 0 {name=l81 lab=PB}
C {lab_pin.sym} 1420 -30 0 1 {name=l82 lab=VDD}
C {lab_pin.sym} 1420 30 0 1 {name=l83 lab=SP5}
C {lab_pin.sym} 1420 0 0 1 {name=l84 lab=VDD}
C {pmos4_p_c1d.sym} 1400 150 0 0 {name=M22
W=14u
L=1.5u
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 3.9e-6')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 3.9e-6)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 3.9e-6')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 3.9e-6)')"
nrd="expr('3.9e-6 / @W ')" nrs="expr('3.9e-6 / @W ')"
sa=0 sb=0 sd=0
model=P
spiceprefix=M
}
C {lab_pin.sym} 1380 150 0 0 {name=l85 lab=N4}
C {lab_pin.sym} 1420 120 0 1 {name=l86 lab=SP5}
C {lab_pin.sym} 1420 180 0 1 {name=l87 lab=N5}
C {lab_pin.sym} 1420 150 0 1 {name=l88 lab=VDD}
C {nmos4_n_c1d.sym} 1400 300 0 0 {name=M23
W=7u
L=1.2u
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 3.9e-6')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 3.9e-6)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 3.9e-6')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 3.9e-6)')"
nrd="expr('3.9e-6 / @W ')" nrs="expr('3.9e-6 / @W ')"
sa=0 sb=0 sd=0
model=N
spiceprefix=M
}
C {lab_pin.sym} 1380 300 0 0 {name=l89 lab=N4}
C {lab_pin.sym} 1420 270 0 1 {name=l90 lab=N5}
C {lab_pin.sym} 1420 330 0 1 {name=l91 lab=SN5}
C {lab_pin.sym} 1420 300 0 1 {name=l92 lab=VSS}
C {nmos4_n_c1d.sym} 1400 600 0 0 {name=M24
W=14u
L=2u
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 3.9e-6')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 3.9e-6)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 3.9e-6')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 3.9e-6)')"
nrd="expr('3.9e-6 / @W ')" nrs="expr('3.9e-6 / @W ')"
sa=0 sb=0 sd=0
model=N
spiceprefix=M
}
C {lab_pin.sym} 1380 600 0 0 {name=l93 lab=VCTRL}
C {lab_pin.sym} 1420 570 0 1 {name=l94 lab=SN5}
C {lab_pin.sym} 1420 630 0 1 {name=l95 lab=VSS}
C {lab_pin.sym} 1420 600 0 1 {name=l96 lab=VSS}
C {pmos4_p_c1d.sym} 1700 150 0 0 {name=M25
W=14u
L=1.5u
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 3.9e-6')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 3.9e-6)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 3.9e-6')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 3.9e-6)')"
nrd="expr('3.9e-6 / @W ')" nrs="expr('3.9e-6 / @W ')"
sa=0 sb=0 sd=0
model=P
spiceprefix=M
}
C {lab_pin.sym} 1680 150 0 0 {name=l97 lab=N5}
C {lab_pin.sym} 1720 120 0 1 {name=l98 lab=VDD}
C {lab_pin.sym} 1720 180 0 1 {name=l99 lab=B1}
C {lab_pin.sym} 1720 150 0 1 {name=l100 lab=VDD}
C {nmos4_n_c1d.sym} 1700 300 0 0 {name=M26
W=7u
L=1.2u
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 3.9e-6')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 3.9e-6)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 3.9e-6')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 3.9e-6)')"
nrd="expr('3.9e-6 / @W ')" nrs="expr('3.9e-6 / @W ')"
sa=0 sb=0 sd=0
model=N
spiceprefix=M
}
C {lab_pin.sym} 1680 300 0 0 {name=l101 lab=N5}
C {lab_pin.sym} 1720 270 0 1 {name=l102 lab=B1}
C {lab_pin.sym} 1720 330 0 1 {name=l103 lab=VSS}
C {lab_pin.sym} 1720 300 0 1 {name=l104 lab=VSS}
C {pmos4_p_c1d.sym} 1950 150 0 0 {name=M27
W=14u
L=1.5u
nf=1
mult=4
ad="expr('int((@nf + 1)/2) * @W / @nf * 3.9e-6')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 3.9e-6)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 3.9e-6')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 3.9e-6)')"
nrd="expr('3.9e-6 / @W ')" nrs="expr('3.9e-6 / @W ')"
sa=0 sb=0 sd=0
model=P
spiceprefix=M
}
C {lab_pin.sym} 1930 150 0 0 {name=l105 lab=B1}
C {lab_pin.sym} 1970 120 0 1 {name=l106 lab=VDD}
C {lab_pin.sym} 1970 180 0 1 {name=l107 lab=OUT}
C {lab_pin.sym} 1970 150 0 1 {name=l108 lab=VDD}
C {nmos4_n_c1d.sym} 1950 300 0 0 {name=M28
W=7u
L=1.2u
nf=1
mult=4
ad="expr('int((@nf + 1)/2) * @W / @nf * 3.9e-6')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 3.9e-6)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 3.9e-6')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 3.9e-6)')"
nrd="expr('3.9e-6 / @W ')" nrs="expr('3.9e-6 / @W ')"
sa=0 sb=0 sd=0
model=N
spiceprefix=M
}
C {lab_pin.sym} 1930 300 0 0 {name=l109 lab=B1}
C {lab_pin.sym} 1970 270 0 1 {name=l110 lab=OUT}
C {lab_pin.sym} 1970 330 0 1 {name=l111 lab=VSS}
C {lab_pin.sym} 1970 300 0 1 {name=l112 lab=VSS}
C {ipin.sym} -250 0 0 0 {name=p1 lab=VDD}
C {ipin.sym} -250 60 0 0 {name=p2 lab=VSS}
C {ipin.sym} -250 120 0 0 {name=p3 lab=VCTRL}
C {ipin.sym} -250 180 0 0 {name=p4 lab=EN}
C {opin.sym} -250 240 0 0 {name=p5 lab=OUT}
