# DCO

### Team name: DAWg

## Summary

An on-chip digitally controlled oscillator (DCO): a clock generator. Speed is set by a digital tuning word, written over the harness's digital inputs. No crystal is needed to make the clock.

The output is a buffered clock with low jitter as a design goal, meant to drive a digital system directly.

### Typical applications

1. **Master clock:** the system clock for a small processor and its peripherals, with no external crystal.
2. **Sampling clock:** the clock for a low-resolution data converter or a signal generator, where the frequency can be set in software. At high input frequencies it is the jitter figure, not the frequency range, that limits this use.
3. **Frequency-shift keying (FSK):** switching between two tuning codes to send data on a clock-derived signal. The tuning word is scan-loaded, so this suits slow signalling; faster switching would need dedicated pins for the tuning bits.

**Main application - master clock for a digital system:** a digital designer needs a system clock for a small processor and its peripherals, and doesn't want an external crystal. They write a tuning code to set the DCO to about 50 MHz for the processor, and use the divider setting to get lower clocks (for example 25 MHz or 12.5 MHz) for peripherals. They can re-tune the code in software to calibrate the frequency.

Because everything on the chip is timed from this clock, **low jitter is an important requirement**. Timing noise on a master clock directly reduces the timing margin of every circuit it drives.

---

### Type of IP block

Digitally controlled oscillator (DCO) with output divider and buffered output.

### Functional description

- **Oscillator core:** produces the raw clock. Its frequency is set by the tuning control.
- **Tuning control:** a digital word that sets the oscillator's frequency. Word is split into **coarse** bits and **fine** bits. Extra bits are included beyond what we expect to need, to leave tolerance after tapeout.
- **Divider:** a chain of divide-by-2 stages with a selectable ratio of /1, /2, /4 and /8 (DIV[1:0]). It gives lower master-clock frequencies from the same oscillator range, and the divided outputs have a 50% duty cycle.
- **Enable (EN):** switches the clock on and off. It is designed so the clock never starts or stops with a partial (cut-off) pulse.
- **Output buffer:** drives the harness output pad, taken as a 10 pF load until the pad documentation confirms it. The bias node is filtered separately, to keep supply noise out of the oscillator.
- **Test access:** selected internal nodes (for example a buffered, divided copy of the oscillator output and a bias node) can be sent to the harness's shared analogue lines, for debugging after tapeout.
- **Reference input (optional):** a reserved input, on a dedicated pin, for an external reference clock, in case we add a mode that locks the output to it.

The block is specified below as an open-loop DCO clock generator, which is the default configuration. The same oscillator core can optionally be wrapped in a digital loop and locked to an external reference, making it an all-digital PLL; that mode is specified separately at the end of this section, so the open-loop specification stands either way.

### List of I/O (including test ports)

| Signal | Type | Harness resource used | Notes |
|---|---|---|---|
| VDD / VSS | Power | Per-slot power switch, plus the 3.3 V rail for the output pad driver | The harness can turn our block on and off. CLK_OUT leaves through a 3.3 V pad, so that pad's driver runs from the harness 3.3 V supply. |
| TUNE_COARSE[3:0] | Digital in | 4 of 24 digital control inputs | Coarse frequency tuning. |
| TUNE_FINE[5:0] | Digital in | 6 of 24 digital control inputs | Fine frequency tuning. |
| DIV[1:0] | Digital in | 2 of 24 digital control inputs | Divider ratio select: /1, /2, /4, /8. |
| EN | Digital in | 1 of 24 digital control inputs | Enable / power-down. |
| REF_IN (optional) | Digital in | 1 dedicated digital input | Reserved reference clock input. It cannot use one of the 24 control bits, because those are static configuration rather than a clock path. |
| SPARE[1:0] | Digital in | 2 of 24 digital control inputs | Reserved for additional tuning bits or test modes, to leave tolerance after tapeout. |
| CLK_OUT | Digital out | 1 dedicated digital output | The buffered output clock, on its own pad so that jitter can be measured without the harness in the path. |
| ANA_OSC | Analogue out | 1 of 4 shared analogue mux lines | Buffered, divided copy of the oscillator output for debugging (not the raw node, so probing does not load the oscillator; the shared analogue lines are not rated for high-frequency signalling). |
| ANA_BIAS | Analogue out | 1 of 4 shared analogue mux lines | Internal bias/control node, for debugging. |
| IBIAS (optional) | Bias in | 1 of up to 2 mirrored bias currents (about 1 µA) | Only if used for temperature compensation. |

**Total (max asked for):** 15 of the 24 digital control inputs, 2 of the 4 analogue lines, 1 bias current, and 2 of the 3 dedicated pins (one digital output for CLK_OUT, one digital input for REF_IN, the second only if the locked mode is built). These are maximum, so we're happy with fewer if resources are tight. Any spare inputs we don't use will just be tied off.

**Dedicated pads:** one digital output for CLK_OUT is required rather than preferred. The 12 digital status bits are multiplexed test signals, scanned between projects, which is not a continuous clock path, and a dedicated pad is also the only way to measure jitter without the harness in the path. If the organizers confirm that a status bit can carry a clock, that bit can be used instead. The second dedicated pin, a digital input for REF_IN, is only needed if the locked mode is built.

**Still to check:** the maximum toggle rate of the pad library, the pad load capacitance (10 pF is assumed in the specification below), the analogue mux bandwidth, and the bias current range. We'll size the divider and output buffer once we know these.

---

### Target specification

These are design targets. Simulated values replace them before the schematic review, and any change from the submitted specification needs organizer approval.

| Parameter | Min | Typ | Max |
|---|---|---|---|
| Supply | 1.60 V | 1.80 V | 1.95 V |
| Oscillator frequency range (over tuning word) | 25 MHz | - | 200 MHz |
| Output frequency after divider (DIV = /1, /2, /4, /8) | 3.1 MHz | 50 MHz | 200 MHz |
| Coarse tuning step | - | 11.7 MHz | 12 MHz |
| Fine tuning step | - | 185 kHz (0.37% at 50 MHz) | 200 kHz (0.4% at 50 MHz) |
| Cycle-to-cycle jitter (rms, at CLK_OUT, 50 MHz) | - | 300 ps | 400 ps |
| Frequency accuracy after calibration at 25 °C | -3% | 0 | +3% |
| Frequency drift over -40 to 110 °C, after calibration | -10% | - | +10% |
| Supply pushing | - | - | 5%/V |
| Duty cycle (divided outputs, DIV not /1) | 45% | 50% | 55% |
| Core supply current (1.8 V, 50 MHz, no output load) | - | 150 µA | 300 µA |
| Output driver current (3.3 V pad, 10 pF at 50 MHz) | - | - | 2.5 mA |
| Start-up time | - | 100 ns | 1 µs |
| Settling time after a tuning change | - | 1 µs | 5 µs |
| Operating temperature | -40 °C | 25 °C | 110 °C |

Absolute limits: supply 1.98 V (1.8 V + 10%, to be confirmed against the PDK absolute-maximum table); 3.3 V on any pad-facing pin, which is the padframe's own limit, with overvoltage protection keeping the 1.8 V core inside 1.98 V as the harness rules require; junction temperature 125 °C, which is above the 110 °C operating maximum and therefore a damage limit rather than a condition we model.

#### Notes on the specification

- **Supply and temperature** follow the Sky130 high-density standard-cell corners (1.60 V, 1.80 V, 1.95 V; -40 °C, 25 °C, 100 °C). 110 °C is the widest hot limit the challenge accepts; it sits just above the 100 °C cell corner and will be covered by transistor-level simulation rather than by the digital liberty corners.
- **Frequency range** is set by PVT coverage rather than by the application. A ring's frequency moves by roughly 30 to 40% across corners, so an 8:1 tuning range is what keeps 50 MHz available at every corner; the low end comes from current starving and load capacitance rather than from stage count. The frequency rows are nominal values at 25 °C and 1.8 V, so which band a given part reaches shifts with process while still covering the application.
- **Tuning:** the 16 coarse codes span 25 to 200 MHz, about 11.7 MHz per step, and the 64 fine codes at 200 kHz cover 12.6 MHz. The fine range therefore covers more than one coarse step, so the characteristic is monotonic with no gaps, with DNL above -1 LSB.
- **Jitter** is rms cycle-to-cycle, measured at CLK_OUT into a 10 pF load over at least 10,000 cycles with a 20 MHz measurement bandwidth. Published simple rings land at 1.3 to 1.6% of the period, so 400 ps at 50 MHz (2%) is set with margin: it is a bound the design should clear rather than a stretch. A percentage of the period does not transfer between frequencies, because the noise depends on the period and on the bias conditions, so the figure is quoted in picoseconds at a stated output frequency.
- **Frequency accuracy** is quoted after a one-point calibration at 25 °C and at 1.8 V, trimming the code against a reference; with a 0.37% fine step the calibration resolution is not what limits it. Untrimmed, an open-loop ring spreads by tens of percent over process, voltage and temperature, so calibration (or the optional locked mode) is needed for an accurate clock.
- **Drift and supply pushing** are bounded at ±10% over the temperature box and 5%/V on the supply, which is roughly 1,200 ppm/°C and 1.75% across 1.60 to 1.95 V. Both are loose enough for an uncompensated ring to meet, and both can be tightened once simulation shows what the design actually does.
- **Output drive:** switching current into the pad scales as C·V·f, and the padframe swings 3.3 V, so 10 pF at 50 MHz is 1.65 mA of dynamic current before short-circuit current, which is where the 2.5 mA limit comes from. At 200 MHz into the same load it would be 6.6 mA, which is why the divider exists: the clock is brought out at a frequency the pad can drive, and the 200 MHz end of the output range assumes a light load.
- **Duty cycle** is specified for the divided outputs only. At DIV = /1 the oscillator passes straight through, so the duty cycle is set by the rise and fall asymmetry of the ring and is not held to 45 to 55%.
- **Start-up and settling:** 100 ns is a few cycles at 50 MHz. Settling is the bias node reaching within 1% of its final frequency after a code change, which is the trade-off between bias filtering and tuning speed.

#### Optional reference-locked mode

The oscillator core can also be wrapped in a digital loop (counter-based phase detector, digital loop filter, lock detector), so that the output becomes an integer multiple of an external reference on REF_IN and the block becomes an all-digital PLL. That is a separate configuration rather than a setting of the tuning word, and it would only be built if a dedicated pin can be spared for REF_IN.

In that configuration the frequency accuracy and long-term drift are set by the reference instead of by calibration, the output frequency is N times the reference with N set digitally, and the specification gains a lock time, a lock-detect output and a closed-loop jitter figure. Those values will be fixed if and when the mode is committed to. Until then the open-loop specification above is the one that applies, and it has been written so that it stays valid either way.

### Test-plan outline

**Simulation checks (before tapeout):**
- Run the design across process, voltage and temperature corners and check every spec in the table above.
- Extract the parasitics from the layout and re-run, to make sure it still meets spec.

**Measurements (after we get the chip back):**
- **Tuning:** set different tuning codes and check the output frequency. Does it keep going up as the code goes up, are the steps small enough, and are there any gaps or backwards steps between adjacent codes?
- **Divider and duty cycle:** try each divider setting. Is the output frequency right and is the clock about 50% high and 50% low?
- **Supply and temperature:** how far does the frequency move with supply (1.60 to 1.95 V) and temperature (-40 to 110 °C)? How much current does it draw with the output driving a 10 pF load?
- **Jitter:** how steady are the clock edges? We measure at full speed and again with extra division, so we can tell the oscillator's jitter apart from the output path's.
- **Start, stop and settling:** toggle EN and check there are no half-pulses. Change the tuning code while it's running, check there are no runt pulses at the output, and see how long the frequency takes to settle.
- **Debugging:** look at the internal nodes (ANA_OSC and ANA_BIAS) through the analogue lines, to find problems before the output stage.
- **Reference input (if we include it):** does the output follow a reference clock on REF_IN?
- **Real use:** can the clock drive a simple digital circuit, like a counter or a microcontroller, without any extra help?

