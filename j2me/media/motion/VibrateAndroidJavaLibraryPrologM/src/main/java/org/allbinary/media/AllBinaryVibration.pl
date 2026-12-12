% Generated Code Do Not Modify

jclass('JcAllBinaryVibration', 'JcAllBinaryVibrationME', [], [f_vibrator = null], ['VIBRATION' = null], 'org.allbinary.media', class).

jmethod('JcAllBinaryVibration', s, jclinit, [],
    [nop,
        do(scall('JcAllBinaryVibrationME', jclinit, [])),
        set(sf('JcAllBinaryVibration', 'VIBRATION'), sf('JcAllBinaryNoVibration', 'NO_VIBRATION'))]).

    
jmethod('JcAllBinaryVibration', s, jnew, [],
    [ret(alloc('JcAllBinaryVibration', jinit_JcAllBinaryVibration, [], false))]).

jmethod('JcAllBinaryVibration', i, jinit_JcAllBinaryVibration, [],
    [nop,
        do(nv(this, 'JcAllBinaryVibrationME', jinit_JcAllBinaryVibrationME, [])),
        set(fld(this, f_vibrator), send(send(scall('JcResourceUtil', jm_getInstance, []), jm_getContext, []), jm_getSystemService, [sf('JcContext', 'VIBRATOR_SERVICE')]))]).

    
jmethod('JcAllBinaryVibration', s, jm_getInstance, [],
    [nop,
        ret(sf('JcAllBinaryVibration', 'VIBRATION'))]).

    
jmethod('JcAllBinaryVibration', s, jm_init, [],
    [nop,
        if(eq(send(send(fld(scall('JcGameConfigurationCentral', jm_getInstance, []), f_VIBRATION), jm_getValue, []), jm_intValue, []), 0), [
            set(sf('JcAllBinaryVibration', 'VIBRATION'), sf('JcAllBinaryNoVibration', 'NO_VIBRATION'))], [
            set(sf('JcAllBinaryVibration', 'VIBRATION'), new('JcAllBinaryVibration', []))])]).

    
jmethod('JcAllBinaryVibration', i, jm_vibrate, [l_duration, l_type, l_volume],
    [nop,
        do(send(fld(this, f_vibrator), jm_vibrate, [conv(l, l_duration)]))]).

