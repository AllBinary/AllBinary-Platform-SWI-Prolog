% Generated Code Do Not Modify

jclass('JcSensorFeature', 'JcFeature', [], [], [], 'org.allbinary.game.configuration.feature', class).

jmethod('JcSensorFeature', s, jclinit, [],
    [nop,
        do(scall('JcFeature', jclinit, []))]).

    
jmethod('JcSensorFeature', s, jnew, [l_name],
    [ret(alloc('JcSensorFeature', jinit_JcSensorFeature, [l_name], false))]).

jmethod('JcSensorFeature', i, jinit_JcSensorFeature, [l_name],
    [nop,
        do(nv(this, 'JcFeature', jinit_JcFeature, [l_name]))]).

