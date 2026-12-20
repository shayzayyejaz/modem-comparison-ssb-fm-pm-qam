# Comparing Modems: SSB vs FM vs PM vs QAM

Four recorded voice messages are **multiplexed, modulated, sent over a real cable between two computers, then demodulated and demultiplexed**, to compare four modulation schemes on spectral efficiency, bandwidth, SNR and distortion. Includes MATLAB App Designer GUIs for the transmitter and receiver.

> Complex Engineering Problem for *Communication Systems (EE361)* at GIKI, Spring 2023. Team project.

## What was done

1. **Record** four voice messages in MATLAB.
2. **Multiplex** them into one signal (the four clips are combined back-to-back).
3. **Modulate** with SSB, FM, PM and 256-QAM.
4. **Transmit** the modulated audio out of one laptop's sound card and over an AUX cable into another.
5. **Receive**, bring the signal down, **demodulate** and **demultiplex** it, then play each message back.
6. **Analyse** the time and frequency plots, bandwidth and SNR for each scheme.

**Result:** SSB came out best for this voice link. Suppressing the carrier and one sideband roughly halves the bandwidth, and it kept a high SNR over the cable. QAM suits higher data rates but needs more bandwidth and was more sensitive to distortion; FM gave moderate-to-good SNR at the cost of wide bandwidth; PM sat in between.

## Repository layout

| Path | What it is |
|---|---|
| `steps/` | The pipeline as ten numbered MATLAB scripts, from recording to analysis |
| `matlab/fmmod.m`, `pmmod.m`, `qammod.m` | Modulator scripts for each scheme |
| `matlab/trans.m`, `receive.m` | Sending and capturing audio through the sound card |
| `matlab/multiplexGUI.m`, `*_exported.m` | Code exported from the App Designer GUIs |
| `apps/*.mlapp.zip` | The App Designer apps (unzip to get the `.mlapp` files) |
| `images/` | Spectrum plots |
| `docs/report.pdf` | Full report with results and recommendation |

## Run

Open MATLAB (R2022b or later, with the Signal Processing and Communications toolboxes) and run the scripts in `steps/` in order, or unzip the apps and run `transmitter.mlapp` and `receiver.mlapp` on two machines connected by an audio cable.

The original voice recordings aren't included because they contain people's names and IDs. Record your own clips with `steps/01_recording_message_signals.m`.

**Tools:** MATLAB, App Designer, Communications Toolbox, Audacity
