v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -40 10 -20 10 {lab=Rgn}
N -40 -60 -40 10 {lab=Rgn}
N 230 -60 300 -60 {lab=#net1}
N 300 -60 300 10 {lab=#net1}
N 280 10 300 10 {lab=#net1}
N 140 -130 300 -130 {lab=#net1}
N 300 -130 300 -60 {lab=#net1}
N -120 -200 -120 -130 {lab=Rgp}
N -120 -360 -20 -360 {lab=Rgp}
N -120 -130 80 -130 {lab=Rgp}
N -160 -340 -20 -340 {lab=Vp}
N -120 -200 180 -200 {lab=Rgp}
N 240 -200 300 -200 {lab=Vout}
N 280 -360 300 -360 {lab=Vout}
N 300 -360 300 -200 {lab=Vout}
N 300 -360 330 -360 {lab=Vout}
N -20 -60 170 -60 {lab=Rgn}
N -120 -220 -120 -200 {lab=Rgp}
N -40 -60 -20 -60 {lab=Rgn}
N 210 140 250 140 {lab=VDD}
N 210 170 250 170 {lab=GND}
N -120 -360 -120 -220 {lab=Rgp}
N -40 90 -20 90 {lab=GND}
N -40 70 -20 70 {lab=VDD}
N -40 50 -20 50 {lab=Vref}
N -40 -320 -20 -320 {lab=Vref}
N -40 -300 -20 -300 {lab=VDD}
N -40 -280 -20 -280 {lab=GND}
N -160 30 -20 30 {lab=Vn}
N -160 -80 -120 -80 {lab=Vmid}
N -160 -120 -20 -120 {lab=Rgn}
N -160 -220 -120 -220 {lab=Rgp}
N 230 240 250 240 {lab=Vref}
N -60 -80 -40 -80 {lab=Rgn}
N -40 -80 -40 -60 {lab=Rgn}
N -20 -120 -20 -60 {lab=Rgn}
N 180 -200 180 -160 {lab=Rgp}
N 240 -200 240 -160 {lab=Vout}
N 170 -60 170 -30 {lab=Rgn}
N 230 -60 230 -30 {lab=#net1}
N 80 -130 80 -90 {lab=Rgp}
N 80 -90 90 -90 {lab=Rgp}
N 140 -100 140 -90 {lab=#net1}
N 140 -130 140 -100 {lab=#net1}
N 240 -140 250 -140 {lab=GND}
N 230 -140 240 -140 {lab=GND}
N 220 -140 230 -140 {lab=GND}
N 210 -140 220 -140 {lab=GND}
N 160 -10 200 -10 {lab=GND}
N 80 -70 110 -70 {lab=GND}
N -90 -100 -70 -100 {lab=GND}
C {opamp_x.sym} 130 -320 0 0 {name=x1}
C {opamp_x.sym} 130 50 0 0 {name=x2}
C {ipin.sym} 210 140 2 1 {name=p2 lab=VDD
}
C {ipin.sym} 210 170 2 1 {name=p3 lab=GND
}
C {opin.sym} 330 -360 0 0 {name=p6 lab=Vout}
C {ipin.sym} -160 30 2 1 {name=p8 lab=Vn
}
C {ipin.sym} -160 -340 2 1 {name=p9 lab=Vp
}
C {ipin.sym} -160 -120 2 1 {name=p10 lab=Rgn
}
C {ipin.sym} -160 -220 2 1 {name=p11 lab=Rgp
}
C {lab_pin.sym} 250 140 0 1 {name=p5 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 250 170 0 1 {name=p12 sig_type=std_logic lab=GND}
C {lab_pin.sym} -40 90 2 1 {name=p13 sig_type=std_logic lab=GND}
C {lab_pin.sym} -40 70 2 1 {name=p14 sig_type=std_logic lab=VDD}
C {lab_pin.sym} -40 50 2 1 {name=p15 sig_type=std_logic lab=Vref}
C {lab_pin.sym} -40 -320 2 1 {name=p16 sig_type=std_logic lab=Vref}
C {lab_pin.sym} -40 -300 2 1 {name=p17 sig_type=std_logic lab=VDD}
C {lab_pin.sym} -40 -280 2 1 {name=p18 sig_type=std_logic lab=GND}
C {bandgap_x.sym} 80 250 0 0 {name=x3}
C {lab_pin.sym} -70 240 0 0 {name=p19 sig_type=std_logic lab=VDD}
C {lab_pin.sym} -70 260 0 0 {name=p20 sig_type=std_logic lab=GND}
C {opin.sym} 250 240 0 0 {name=p21 lab=Vref
}
C {ipin.sym} -160 -80 2 1 {name=p1 lab=Vmid
}
C {sky130_fd_pr/res_high_po_0p35.sym} 210 -160 3 0 {name=R5
L= 35.73
W = 0.35
model=res_high_po_0p35
spiceprefix=X
mult=1}
C {sky130_fd_pr/res_high_po_0p35.sym} -90 -80 1 0 {name=R1
L= 35.73
W = 0.35
model=res_high_po_0p35
spiceprefix=X
mult=1}
C {sky130_fd_pr/res_high_po_0p35.sym} 200 -30 3 0 {name=R4
L= 8.53
W = 0.35
model=res_high_po_0p35
spiceprefix=X
mult=1}
C {sky130_fd_pr/res_high_po_0p35.sym} 110 -90 3 0 {name=R2
L= 8.795
W = 0.35
model=res_high_po_0p35
spiceprefix=X
mult=1}
C {lab_pin.sym} 250 -140 2 0 {name=p4 sig_type=std_logic lab=GND}
C {lab_pin.sym} -70 -100 2 0 {name=p7 sig_type=std_logic lab=GND}
C {lab_pin.sym} 80 -70 2 1 {name=p22 sig_type=std_logic lab=GND}
C {lab_pin.sym} 160 -10 2 1 {name=p23 sig_type=std_logic lab=GND}
