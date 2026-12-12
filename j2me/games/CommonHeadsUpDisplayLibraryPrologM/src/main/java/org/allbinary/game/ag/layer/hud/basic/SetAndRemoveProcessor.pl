% Generated Code Do Not Modify

jclass('JcSetAndRemoveProcessor', 'JcProcessor', [], [f_updateMeasurementProcessor = null], [], 'org.allbinary.game.ag.layer.hud.basic', class).

jmethod('JcSetAndRemoveProcessor', s, jclinit, [],
    [nop,
        do(scall('JcProcessor', jclinit, []))]).

    
jmethod('JcSetAndRemoveProcessor', s, jnew, [l_updateMeasurementProcessor],
    [ret(alloc('JcSetAndRemoveProcessor', jinit_JcSetAndRemoveProcessor, [l_updateMeasurementProcessor], false))]).

jmethod('JcSetAndRemoveProcessor', i, jinit_JcSetAndRemoveProcessor, [l_updateMeasurementProcessor],
    [nop,
        do(nv(this, 'JcProcessor', jinit_JcProcessor, [])),
        set(fld(this, f_updateMeasurementProcessor), l_updateMeasurementProcessor)]).

    
jmethod('JcSetAndRemoveProcessor', i, jm_process, [],
    [nop,
        do(send(fld(this, f_updateMeasurementProcessor), jm_setAndRemoveProcess, []))]).

