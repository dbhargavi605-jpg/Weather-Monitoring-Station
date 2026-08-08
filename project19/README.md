# Weather Monitoring Station Using Verilog

## Description

This project implements a simple Weather Monitoring Station using Verilog HDL.

The system monitors:

- Temperature
- Humidity
- Rain
- Wind Speed

It generates individual alerts and an overall weather alert when any parameter exceeds its defined limit.

## Features

- Temperature monitoring
- Humidity monitoring
- Rain detection
- Wind speed monitoring
- Overall weather alert
- Verilog testbench
- Simulation waveform

## Thresholds

| Parameter | Threshold |
|---|---|
| Temperature | Above 40°C |
| Humidity | Above 80% |
| Rain | Detected |
| Wind Speed | Above 60 km/h |

## Project Files

```text
weather-monitoring-station/
│
├── weather_monitor.v
├── weather_monitor_tb.v
├── README.md
├── waveform.vcd
└── simulation.png
```

## Tools Used

- Verilog HDL
- Icarus Verilog
- GTKWave
- Visual Studio Code
- GitHub

## Simulation

The design was verified using a Verilog testbench with different weather conditions.

### Compile

```bash
iverilog -o weather_monitor weather_monitor.v weather_monitor_tb.v
```

### Run

```bash
vvp weather_monitor
```

### View Waveform

```bash
gtkwave waveform.vcd
```

## Output

The system generates alerts for:

- High Temperature
- High Humidity
- Rain Detection
- High Wind Speed
- Overall Weather Alert

## Author

**Dasari Bhargavi**

B.Tech ECE