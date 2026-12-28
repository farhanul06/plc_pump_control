PROGRAM pump_control
  VAR
    Start_PB : BOOL;
    Stop_OK : BOOL;
    EStop_OK : BOOL;
    OL_OK : BOOL;
    Auto_Mode : BOOL;
    Low_Level : BOOL;
    High_Level : BOOL;
    Flow_SW : BOOL;
    Reset_PB : BOOL;
    Motor : BOOL;
    Run_Lamp : BOOL;
    Fault_Lamp : BOOL;
    Flt_Flow : BOOL;
    Flt_OL : BOOL;
    Flt_Sensor : BOOL;
    Any_Fault : BOOL;
    Permit : BOOL;
    Man_Run : BOOL;
    Auto_Run : BOOL;
    Flow_Timer : TON;
  END_VAR

  (* Fault detection and latching *)
  Flow_Timer(IN := Motor AND NOT Flow_SW, PT := T#10s);
  IF Flow_Timer.Q THEN Flt_Flow := TRUE; END_IF;
  IF NOT OL_OK THEN Flt_OL := TRUE; END_IF;
  IF Low_Level AND High_Level THEN Flt_Sensor := TRUE; END_IF;

  (* Fault reset *)
  IF Reset_PB THEN Flt_Flow := FALSE; END_IF;
  IF Reset_PB AND OL_OK THEN Flt_OL := FALSE; END_IF;
  IF Reset_PB AND NOT (Low_Level AND High_Level) THEN Flt_Sensor := FALSE; END_IF;

  Any_Fault := Flt_Flow OR Flt_OL OR Flt_Sensor;

  (* Interlock *)
  Permit := EStop_OK AND NOT Any_Fault AND NOT High_Level;

  (* Manual and automatic control *)
  Man_Run := NOT Auto_Mode AND Stop_OK AND (Start_PB OR Man_Run) AND Permit;
  Auto_Run := Auto_Mode AND (Low_Level OR Auto_Run) AND Permit;

  (* Outputs *)
  Motor := Man_Run OR Auto_Run;
  Run_Lamp := Motor;
  Fault_Lamp := Any_Fault;
END_PROGRAM

CONFIGURATION Config0
  RESOURCE Res0 ON PLC
    TASK task0(INTERVAL := T#20ms, PRIORITY := 0);
    PROGRAM instance0 WITH task0 : pump_control;
  END_RESOURCE
END_CONFIGURATION
