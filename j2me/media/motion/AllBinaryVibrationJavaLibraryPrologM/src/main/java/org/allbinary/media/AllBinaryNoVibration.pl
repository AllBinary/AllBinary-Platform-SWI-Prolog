% Generated Code Do Not Modify

jclass('JcAllBinaryNoVibration', 'JcAllBinaryVibrationME', [], [], ['NO_VIBRATION' = null], 'org.allbinary.media', class).

jmethod('JcAllBinaryNoVibration', s, jclinit, [],
    [nop,
        do(scall('JcAllBinaryVibrationME', jclinit, [])),
        set(sf('JcAllBinaryNoVibration', 'NO_VIBRATION'), new('JcAllBinaryNoVibration', []))]).

jmethod('JcAllBinaryNoVibration', s, jnew, [],
    [ret(alloc('JcAllBinaryNoVibration', jinit_JcAllBinaryNoVibration, [], false))]).

jmethod('JcAllBinaryNoVibration', i, jinit_JcAllBinaryNoVibration, [],
    [do(nv(this, 'JcAllBinaryVibrationME', jinit_JcAllBinaryVibrationME, []))]).

    
jmethod('JcAllBinaryNoVibration', i, jm_vibrate, [l_duration, l_type, l_volume],
    [nop]).

