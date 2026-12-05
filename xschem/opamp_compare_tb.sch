v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -40 -10 -20 -10 {lab=0}
N -40 -10 -40 10 {lab=0}
N 280 -90 320 -90 {lab=Vout}
N -470 70 -470 100 {lab=Vp}
N -60 -160 -60 -90 {lab=Vn}
N -60 -160 0 -160 {lab=Vn}
N 60 -160 120 -160 {lab=#net1}
N 180 -160 320 -160 {lab=Vout}
N -60 -200 -60 -160 {lab=Vn}
N -60 -280 -60 -260 {lab=Vmid}
N -60 -280 -20 -280 {lab=Vmid}
N -20 -280 -20 -270 {lab=Vmid}
N -60 -90 -20 -90 {lab=Vn}
N 320 -160 320 -90 {lab=Vout}
N -470 160 -470 200 {lab=Vmid}
N -470 -20 -470 0 {lab=0}
N -470 -120 -470 -80 {lab=Vmid}
N -280 -20 -280 0 {lab=0}
N -280 -100 -280 -80 {lab=Vdd}
N -390 -20 -390 0 {lab=0}
N -50 190 -50 270 {lab=Vn_w}
N -50 190 10 190 {lab=Vn_w}
N 70 190 130 190 {lab=#net2}
N 190 190 330 190 {lab=Vout_wizard}
N -50 150 -50 190 {lab=Vn_w}
N -50 70 -50 90 {lab=Vmid}
N -50 70 -10 70 {lab=Vmid}
N -10 70 -10 80 {lab=Vmid}
N 330 190 330 270 {lab=Vout_wizard}
N -50 270 -10 270 {lab=Vn_w}
N 290 270 330 270 {lab=Vout_wizard}
N -390 -100 -390 -80 {lab=Vref}
N -120 -50 -20 -50 {lab=Vref}
N -80 -70 -20 -70 {lab=Vp}
N -160 -30 -20 -30 {lab=Vdd}
N -90 290 -10 290 {lab=Vp}
N -130 310 -10 310 {lab=Vref}
N -20 330 -10 330 {lab=Vdd}
N -30 330 -20 330 {lab=Vdd}
N -40 330 -30 330 {lab=Vdd}
N -50 330 -40 330 {lab=Vdd}
N -60 330 -50 330 {lab=Vdd}
N -70 330 -60 330 {lab=Vdd}
N -80 330 -70 330 {lab=Vdd}
N -90 330 -80 330 {lab=Vdd}
N -100 330 -90 330 {lab=Vdd}
N -110 330 -100 330 {lab=Vdd}
N -120 330 -110 330 {lab=Vdd}
N -170 330 -120 330 {lab=Vdd}
N -20 350 -10 350 {lab=0}
N -30 350 -20 350 {lab=0}
N -30 360 -30 370 {lab=0}
N -30 370 -30 380 {lab=0}
N -30 350 -30 360 {lab=0}
C {opamp_x.sym} 130 -50 0 0 {name=x1}
C {vsource.sym} -280 -50 0 0 {name=Vdd value=3.3 savecurrent=false}
C {gnd.sym} -280 0 0 0 {name=l1 lab=0}
C {gnd.sym} -40 10 0 0 {name=l2 lab=0}
C {vsource.sym} -390 -50 0 0 {name=Vref_source value=1.2 savecurrent=false}
C {code.sym} -580 -320 0 0 {
name=TT_MODELS
only_toplevel=true
format="tcleval( @value )"
value="
** opencircuitdesign pdks install
.lib $::SKYWATER_MODELS/sky130.lib.spice tt
"
spice_ignore=false
      }
C {lab_wire.sym} 320 -90 0 0 {name=p2 sig_type=std_logic lab=Vout
}
C {lab_wire.sym} -80 -50 0 0 {name=p3 sig_type=std_logic lab=Vref
}
C {res.sym} 30 -160 1 0 {name=R1
value=1Meg
footprint=1206
device=resistor
m=1}
C {ind.sym} 150 -160 1 0 {name=L4
m=1
value=1G
footprint=1206
device=inductor}
C {res.sym} -60 -230 0 1 {name=R2
value=1Meg
footprint=1206
device=resistor
m=1}
C {vdd.sym} -20 -270 2 0 {name=l15 lab=Vmid}
C {vsource.sym} -470 130 0 0 {name=Vin value="0 SIN(0 1.65 1k) AC=1" savecurrent=false}
C {vdd.sym} -470 200 2 0 {name=l7 lab=Vmid}
C {vsource.sym} -470 -50 0 0 {name=Vmid value=1.65 savecurrent=false}
C {vdd.sym} -470 -120 0 0 {name=l9 lab=Vmid}
C {gnd.sym} -470 0 0 0 {name=l11 lab=0}
C {gnd.sym} -390 0 0 0 {name=l8 lab=0}
C {lab_wire.sym} -30 -70 0 0 {name=p4 sig_type=std_logic lab=Vp

}
C {lab_wire.sym} -30 -90 0 0 {name=p5 sig_type=std_logic lab=Vn

}
C {devices/launcher.sym} -330 -340 0 0 {name=h1
descr="Annotate OP" 
tclcommand="set show_hidden_texts 1; xschem annotate_op"
}
C {opamp.sym} 140 310 0 0 {name=x2}
C {res.sym} 40 190 1 0 {name=R3
value=1Meg
footprint=1206
device=resistor
m=1}
C {ind.sym} 160 190 1 0 {name=L3
m=1
value=1G
footprint=1206
device=inductor}
C {res.sym} -50 120 0 1 {name=R4
value=1Meg
footprint=1206
device=resistor
m=1}
C {vdd.sym} -10 80 2 0 {name=l5 lab=Vmid}
C {vdd.sym} -470 70 0 0 {name=l6 lab=Vp
}
C {vdd.sym} -80 -70 0 0 {name=l10 lab=Vp
}
C {vdd.sym} -390 -100 0 0 {name=l12 lab=Vref
}
C {vdd.sym} -280 -100 0 0 {name=l13 lab=Vdd
}
C {vdd.sym} -160 -30 0 0 {name=l14 lab=Vdd
}
C {vdd.sym} -120 -50 0 0 {name=l16 lab=Vref
}
C {vdd.sym} -90 290 0 0 {name=l17 lab=Vp
}
C {vdd.sym} -130 310 0 0 {name=l18 lab=Vref
}
C {vdd.sym} -170 330 0 0 {name=l19 lab=Vdd
}
C {gnd.sym} -30 380 0 0 {name=l20 lab=0}
C {lab_wire.sym} -20 270 0 0 {name=p6 sig_type=std_logic lab=Vn_w

}
C {lab_wire.sym} 320 190 0 0 {name=p8 sig_type=std_logic lab=Vout_wizard

}
C {code.sym} -730 -320 0 0 {name="THE CODE" only_toplevel=false value=".option wnflag=1
.option savecurrents
.save all

.control

* ========================================
* GRAPH FORMATTING
* ========================================

set color0=white
set color1=black
set color2=red
set color3=blue
set color4=green

set xbrushwidth=2
set xgridwidth=1

* ========================================
* SVG EXPORT SETTINGS
* ========================================

set hcopydevtype=svg
set svg_intopts = ( 1200 800 20 0 1 2 1 )
setcs svg_stropts = ( white Arial Arial )

* ========================================
* DC OPERATING POINT
* ========================================

op

print v(Vp)
print v(Vref)
print v(Vn) v(Vn_w)
print v(Vout) v(Vout_wizard)

write opamp_compare_op.raw

* ========================================
* OPEN-LOOP AC ANALYSIS
* ========================================

alter L4 1G
alter L3 1G
alter R1 1Meg
alter R3 1Meg

ac dec 100 1 100Meg

let A_sch = v(Vout)/v(Vp)
let A_mag = v(Vout_wizard)/v(Vp)

let gain_schematic = db(A_sch)
let gain_magic = db(A_mag)

let phase_schematic = 180/pi*cph(A_sch)
let phase_magic = 180/pi*cph(A_mag)

* Display magnitude and phase plots

plot gain_xschem  gain_magic title 'Xschem vs Magic Open-Loop Magnitude'

plot phase_xschem  phase_magic title 'Xschem vs Magic Open-Loop Phase'

* Export magnitude and phase plots

hardcopy bode_magnitude.svg gain_xschem gain_magic title 'Xschem vs Magic Open-Loop Magnitude' xlabel 'Frequency (Hz)' ylabel 'Gain (dB)'

hardcopy bode_phase.svg phase_xschem phase_magic title 'Xschem vs Magic Open-Loop Phase' xlabel 'Frequency (Hz)' ylabel 'Phase (Degrees)'

write opamp_compare_ac.raw

* ========================================
* UNITY-GAIN TRANSIENT ANALYSIS
* ========================================

alter L4 1n
alter L3 1n
alter R1 1
alter R3 1

tran 1u 5m 0 1u

* Display input and output comparison

plot v(Vp) v(Vout) v(Vout_wizard) title 'Xschem vs Magic Transient Response'

* Display output comparison

plot v(Vout) v(Vout_wizard) title 'Xschem vs Magic Output Comparison'

* Export output comparison

hardcopy transient_comparison.svg v(Vout) v(Vout_wizard) title 'Xschem vs Magic Transient Response at 1 kHz' ylabel 'Output Voltage (V)'

* ========================================
* TRANSIENT OUTPUT DIFFERENCE
* ========================================

let output_error = v(Vout_wizard)-v(Vout)

plot output_error title 'Post-Layout Output Voltage Difference'

* ========================================
* TRANSIENT MEASUREMENTS
* ========================================

meas tran sch_max MAX v(Vout) FROM=1m TO=5m
meas tran sch_min MIN v(Vout) FROM=1m TO=5m
meas tran sch_pp PP v(Vout) FROM=1m TO=5m

meas tran mag_max MAX v(Vout_wizard) FROM=1m TO=5m
meas tran mag_min MIN v(Vout_wizard) FROM=1m TO=5m
meas tran mag_pp PP v(Vout_wizard) FROM=1m TO=5m

let abs_error = abs(output_error)

meas tran max_error MAX abs_error FROM=1m TO=5m

let max_error_uv = max_error*1e6

print max_error_uv

write opamp_compare_tran.raw

* ========================================
* UNITY-GAIN AC ANALYSIS
* ========================================

ac dec 100 1 100Meg

let A_sch_unity = v(Vout)/v(Vp)
let A_mag_unity = v(Vout_wizard)/v(Vp)

let gain_sch_unity = db(A_sch_unity)
let gain_mag_unity = db(A_mag_unity)

let phase_sch_unity = 180/pi*cph(A_sch_unity)
let phase_mag_unity = 180/pi*cph(A_mag_unity)

plot gain_sch_unity gain_mag_unity title 'Xschem vs Magic Unity-Gain Magnitude'

plot phase_sch_unity phase_mag_unity title 'Xschem vs Magic Unity-Gain Phase'

write opamp_compare_unity.raw

* ========================================
* RESTORE ORIGINAL COMPONENT VALUES
* ========================================

alter L4 1G
alter L3 1G
alter R1 1Meg
alter R3 1Meg

.endc"}
