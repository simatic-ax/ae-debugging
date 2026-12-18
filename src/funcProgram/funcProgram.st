PROGRAM FuncProgram
    VAR_EXTERNAL
        GlobalInt : INT;
    END_VAR

    VAR
        localInt : INT;
        myFBWithStatic : FBWithStaticVariable;
    END_VAR

    GlobalInt := OuterNamespace.MyFunction(GlobalInt, localInt);
    myFBWithStatic();
END_PROGRAM
