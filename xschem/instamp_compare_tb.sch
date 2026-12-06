v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -60 -110 -20 -110 {lab=#net1}
N -60 -50 -20 -50 {lab=#net2}
N -260 -20 -260 0 {lab=0}
N -260 -120 -260 -80 {lab=Vmid}
N 280 -20 300 -20 {lab=0}
N 300 -20 300 -0 {lab=0}
N -460 210 -460 230 {lab=0}
N -460 130 -460 150 {lab=Vn}
N -460 100 -460 130 {lab=Vn}
N -460 10 -460 40 {lab=Vp}
N 280 -90 420 -90 {lab=Vref}
N 420 -90 420 -70 {lab=Vref}
N 420 -10 420 10 {lab=0}
N 280 -130 360 -130 {lab=Vout}
N -360 -20 -360 0 {lab=0}
N -360 -120 -360 -80 {lab=VDD}
N 280 -40 310 -40 {lab=VDD}
N -80 -10 -20 -10 {lab=Vn}
N -80 -130 -20 -130 {lab=Vp}
N -250 130 -210 130 {lab=#net3}
N -250 190 -210 190 {lab=#net4}
N 140 200 160 200 {lab=0}
N 160 200 160 220 {lab=0}
N 150 140 290 140 {lab=Vref_w}
N 290 140 290 160 {lab=Vref_w}
N 290 220 290 240 {lab=0}
N 160 110 240 110 {lab=Vout_wizard}
N 140 180 170 180 {lab=VDD}
N -270 230 -210 230 {lab=Vn}
N -270 110 -210 110 {lab=Vp}
N -210 110 -160 110 {lab=Vp}
N -210 130 -160 130 {lab=#net3}
N -200 170 -160 170 {lab=#net4}
N -200 170 -200 190 {lab=#net4}
N -210 190 -200 190 {lab=#net4}
N -180 190 -160 190 {lab=Vmid}
N -180 190 -180 210 {lab=Vmid}
N -210 210 -180 210 {lab=Vmid}
N -160 210 -160 230 {lab=Vn}
N -210 230 -160 230 {lab=Vn}
N 140 110 160 110 {lab=Vout_wizard}
N 140 140 150 140 {lab=Vref_w}
N -80 -30 -20 -30 {lab=Vmid}
C {instamp_x.sym} 130 -70 0 0 {name=x1}
C {res.sym} -60 -80 0 1 {name=Rg
value=90k
footprint=1206
device=resistor
m=1}
C {vsource.sym} -260 -50 0 0 {name=Vmid value=1.65 savecurrent=false}
C {gnd.sym} -260 0 0 0 {name=l11 lab=0}
C {vsource.sym} -460 180 0 0 {name=Vcm value=1.65 savecurrent=false}
C {gnd.sym} -460 230 0 0 {name=l5 lab=0}
C {capa.sym} 420 -40 0 0 {name=C1
m=1
value=100n
footprint=1206
device="ceramic capacitor"}
C {gnd.sym} 420 10 0 0 {name=l4 lab=0}
C {vsource.sym} -460 70 0 0 {name=Vdiff value="0 sin(0 10m 1k)AC=1" savecurrent=false}
C {lab_wire.sym} 360 -130 0 0 {name=p3 sig_type=std_logic lab=Vout
}
C {lab_wire.sym} -460 120 0 0 {name=p2 sig_type=std_logic lab=Vn
}
C {lab_wire.sym} 330 -90 0 0 {name=p4 sig_type=std_logic lab=Vref
}
C {code.sym} -570 -200 0 0 {
name=TT_MODELS
only_toplevel=true
format="tcleval( @value )"
value="
** opencircuitdesign pdks install
.lib $::SKYWATER_MODELS/sky130.lib.spice tt
"
spice_ignore=false
      }
C {devices/launcher.sym} -350 -230 0 0 {name=h1
descr="Annotate OP" 
tclcommand="set show_hidden_texts 1; xschem annotate_op"
}
C {vsource.sym} -360 -50 0 0 {name=Vdd value=3.3 savecurrent=false}
C {vdd.sym} -360 -120 0 0 {name=Vdd1 lab=VDD}
C {gnd.sym} -360 0 0 0 {name=Vdd2 lab=0}
C {vdd.sym} 310 -40 0 0 {name=Vdd3 lab=VDD}
C {code.sym} 370 140 0 0 {name=AUGHHH only_toplevel=false value=".control

* ==========================================
* INITIAL SETUP
* ==========================================

set gnuplot_terminal=png/quit
unset appendwrite
save all

* ==========================================
* DC OPERATING POINT
* ==========================================

op

print v(vp)
print v(vn)
print v(vmid)
print v(vout)
print v(vout_wizard)
print v(vref)
print v(vref_w)

write instamp_compare_tb.raw
set appendwrite

* ==========================================
* AC ANALYSIS - Rg = 90k
* ==========================================

ac dec 100 1 10Meg

let gain_xschem = db(v(vout)/v(vp,vn))
let gain_magic = db(v(vout_wizard)/v(vp,vn))

let phase_xschem = 180/PI*cph(v(vout)/v(vp,vn))
let phase_magic = 180/PI*cph(v(vout_wizard)/v(vp,vn))

plot gain_xschem gain_magic
plot phase_xschem phase_magic

gnuplot instamp_compare_gain gain_xschem gain_magic
gnuplot instamp_compare_phase phase_xschem phase_magic

write instamp_compare_tb.raw

* ==========================================
* TRANSIENT 1 - Rg = 90k
* ==========================================

alter rg 90k
alter rg1 90k

tran 1u 2m 0 1u

let xschem_90k = v(vout)
let magic_90k = v(vout_wizard)

write instamp_compare_tb.raw

* ==========================================
* TRANSIENT 2 - Rg = 3k
* ==========================================

alter rg 3k
alter rg1 3k

tran 1u 2m 0 1u

let xschem_3k = v(vout)
let magic_3k = v(vout_wizard)

write instamp_compare_tb.raw

* ==========================================
* TRANSIENT 3 - Rg = 560 ohms
* ==========================================

alter rg 560
alter rg1 560

tran 1u 2m 0 1u

let xschem_560 = v(vout)
let magic_560 = v(vout_wizard)

write instamp_compare_tb.raw

* ==========================================
* XSCHEM TRANSIENT - ALL GAINS
* ==========================================

plot tran1.v(vp) tran1.xschem_90k tran2.xschem_3k tran3.xschem_560

* ==========================================
* MAGIC TRANSIENT - ALL GAINS
* ==========================================

plot tran1.v(vp) tran1.magic_90k tran2.magic_3k tran3.magic_560

* ==========================================
* XSCHEM VS MAGIC - ALL GAINS
* ==========================================

plot tran1.xschem_90k tran1.magic_90k tran2.xschem_3k tran2.magic_3k tran3.xschem_560 tran3.magic_560

gnuplot instamp_compare_tran_all tran1.xschem_90k tran1.magic_90k tran2.xschem_3k tran2.magic_3k tran3.xschem_560 tran3.magic_560

* ==========================================
* INDIVIDUAL GAIN COMPARISONS
* ==========================================

plot tran1.xschem_90k tran1.magic_90k
plot tran2.xschem_3k tran2.magic_3k
plot tran3.xschem_560 tran3.magic_560

* ==========================================
* RESTORE ORIGINAL RESISTANCE
* ==========================================

alter rg 90k
alter rg1 90k

unset appendwrite

.endc"}
C {gnd.sym} 300 0 0 0 {name=l1 lab=0}
C {res.sym} -250 160 0 1 {name=Rg1
value=90k
footprint=1206
device=resistor
m=1}
C {capa.sym} 290 190 0 0 {name=C2
m=1
value=100n
footprint=1206
device="ceramic capacitor"}
C {gnd.sym} 290 240 0 0 {name=l10 lab=0}
C {lab_wire.sym} 240 110 0 0 {name=p5 sig_type=std_logic lab=Vout_wizard
}
C {lab_wire.sym} 200 140 0 0 {name=p6 sig_type=std_logic lab=Vref_w
}
C {vdd.sym} 170 180 0 0 {name=Vdd4 lab=VDD}
C {gnd.sym} 160 220 0 0 {name=l12 lab=0}
C {inst_amp.sym} -10 160 0 0 {name=x2}
C {lab_wire.sym} -270 110 0 0 {name=p9 sig_type=std_logic lab=Vp
}
C {lab_wire.sym} -80 -130 0 0 {name=p10 sig_type=std_logic lab=Vp
}
C {lab_wire.sym} -460 10 0 0 {name=p11 sig_type=std_logic lab=Vp
}
C {lab_wire.sym} -80 -10 0 0 {name=p1 sig_type=std_logic lab=Vn
}
C {lab_wire.sym} -260 -120 0 0 {name=p12 sig_type=std_logic lab=Vmid
}
C {lab_wire.sym} -80 -30 0 0 {name=p13 sig_type=std_logic lab=Vmid
}
C {lab_wire.sym} -210 210 0 0 {name=p14 sig_type=std_logic lab=Vmid
}
C {lab_wire.sym} -270 230 0 0 {name=p15 sig_type=std_logic lab=Vn
}
