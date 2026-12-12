% Generated Code Do Not Modify

jclass('JcNextUnremoveableProcessor', 'JcProcessor', [], [f_updateMeasurementProcessor = null], [], 'org.allbinary.game.ag.layer.hud.basic', class).

jmethod('JcNextUnremoveableProcessor', s, jclinit, [],
    [nop,
        do(scall('JcProcessor', jclinit, []))]).

    
jmethod('JcNextUnremoveableProcessor', s, jnew, [l_updateMeasurementProcessor],
    [ret(alloc('JcNextUnremoveableProcessor', jinit_JcNextUnremoveableProcessor, [l_updateMeasurementProcessor], false))]).

jmethod('JcNextUnremoveableProcessor', i, jinit_JcNextUnremoveableProcessor, [l_updateMeasurementProcessor],
    [nop,
        do(nv(this, 'JcProcessor', jinit_JcProcessor, [])),
        set(fld(this, f_updateMeasurementProcessor), l_updateMeasurementProcessor)]).

    
jmethod('JcNextUnremoveableProcessor', i, jm_process, [],
    [nop,
        do(send(fld(this, f_updateMeasurementProcessor), jm_setNextUnremoveableProcess, []))]).

