# PLC Based Pump Control and Interlock Simulation

A pump fills a tank in manual or automatic mode. It stops at the high level mark and trips on faults.

## Signals

| Name | Type | TRUE means |
|---|---|---|
| Start_PB | Input | Start pressed |
| Stop_OK | Input | Stop not pressed |
| EStop_OK | Input | Emergency stop healthy |
| OL_OK | Input | Motor overload healthy |
| Auto_Mode | Input | Automatic (FALSE is manual) |
| Low_Level | Input | Water below low mark |
| High_Level | Input | Water at high mark |
| Flow_SW | Input | Water flowing |
| Reset_PB | Input | Fault reset pressed |
| Motor | Output | Pump running |
| Run_Lamp | Output | Run indicator |
| Fault_Lamp | Output | Fault indicator |

## Protection

1. No flow for 10 s while running: latched fault
2. Motor overload: latched fault
3. Low and high sensors both on: latched sensor fault
4. Emergency stop or high level: pump blocked

## Design note

In automatic mode the pump can restart by itself once the emergency stop is released, if it was filling before and the water is still low. A real installation should require a manual reset first. This is a planned improvement.

## Testing

| Test | Expected | My result in OpenPLC |
|---|---|---|
| Manual start | Runs with flow | Pass |
| Stop | Motor off | Pass |
| Automatic fill | Starts on low level | Pass |
| Tank full | Motor off | Pass |
| No flow | Fault after 10 s | Pass |
| Overload | Fault latched | Pass |
| Reset | Clears, no manual restart | Pass |
| Bad sensors | Sensor fault | Pass |
| Emergency stop | Motor off | Pass |

To test, first set Stop_OK, EStop_OK and OL_OK to TRUE, then pulse Reset_PB.

## Screenshots

### Manual start

![Manual start](01_manual_start.png)

### Stop

![Stop](02_stop.png)

### No flow fault

![No flow fault](03_no_flow_fault.png)

### Overload fault

![Overload fault](04_overload_fault.png)

### After emergency stop

![After emergency stop](05_after_emergency_stop.png)

### Automatic fill

![Automatic fill](06_automatic_fill.png)

### Tank full

![Tank full](07_tank_full.png)

### Bad sensors

![Bad sensors](08_bad_sensors.png)
