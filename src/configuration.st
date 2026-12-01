CONFIGURATION PLC_1
    VAR_GLOBAL
        GlobalInt : INT;
        UpCounterInt : INT;
        globalBool : BOOL;
        myBOOL : BOOL;
        myINT : INT;
        myDINT : DINT;
        myLINT : LINT;
        mySINT : SINT;
        myUINT AT %QW3 : UINT;
        myUDINT : UDINT;
        myULINT : ULINT;
        myUSINT : USINT;
        myREAL : REAL;
        myLREAL : LREAL;
        myMotor : Motor;
        myConveyor : MonitorConveyor;
        mySimpleArray : ARRAY [0..2] OF BOOL;
        myArray : ARRAY [0..1, 1..2] OF INT;
        myColor : Colors;
        myStatus : nvt_Status;

        // callpath example
        CounterInt      :      INT :=  10000;
        SecondCounterInt:      INT := -10000;
    END_VAR

    // func, fb, class examples
    TASK Main1(Interval := T#300ms, Priority := 1);
        PROGRAM P1 WITH Main1 : FuncProgram;
        PROGRAM P2 WITH Main1 : ClassProgram;
    TASK Main2(Interval := T#10ms, Priority := 1);
        PROGRAM P3 WITH Main2 : FbProgram;
     
    // callpath example
    TASK Main3(Interval := T#200ms, Priority := 1);
        PROGRAM P4 WITH Main3 : UpCounter;        
    TASK Main4(Interval := T#200ms, Priority := 1);
        PROGRAM P5 WITH Main4 : SomeCounter;

    TASK MonitorTask(Interval := T#3000ms, Priority := 1);
        PROGRAM MonitorExample WITH MonitorTask : MonitorProgram;

END_CONFIGURATION