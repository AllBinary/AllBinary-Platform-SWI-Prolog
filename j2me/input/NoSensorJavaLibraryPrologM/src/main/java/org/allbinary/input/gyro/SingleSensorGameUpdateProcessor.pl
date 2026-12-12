% Generated Code Do Not Modify

jclass('JcSingleSensorGameUpdateProcessor', 'JcSensorGameUpdateProcessor', [], [], [], 'org.allbinary.input.gyro', class).

jmethod('JcSingleSensorGameUpdateProcessor', s, jclinit, [],
    [nop,
        do(scall('JcSensorGameUpdateProcessor', jclinit, []))]).

jmethod('JcSingleSensorGameUpdateProcessor', s, jnew, [],
    [ret(alloc('JcSingleSensorGameUpdateProcessor', jinit_JcSingleSensorGameUpdateProcessor, [], false))]).

jmethod('JcSingleSensorGameUpdateProcessor', i, jinit_JcSingleSensorGameUpdateProcessor, [],
    [do(nv(this, 'JcSensorGameUpdateProcessor', jinit_JcSensorGameUpdateProcessor, []))]).

    
jmethod('JcSingleSensorGameUpdateProcessor', i, jm_process, [l_anyType],
    [nop]).

    
jmethod('JcSingleSensorGameUpdateProcessor', i, jm_sendNotifications, [l_anyType],
    [nop]).

