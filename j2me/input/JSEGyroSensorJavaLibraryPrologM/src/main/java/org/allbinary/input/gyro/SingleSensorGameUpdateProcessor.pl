% Generated Code Do Not Modify

jclass('JcSingleSensorGameUpdateProcessor', 'JcSensorGameUpdateProcessor', [], [f_accelerometerSensorUpdateProcessor = null, f_gyroSensorUpdateProcessor = null], [], 'org.allbinary.input.gyro', class).

jmethod('JcSingleSensorGameUpdateProcessor', s, jclinit, [],
    [nop,
        do(scall('JcSensorGameUpdateProcessor', jclinit, []))]).

jmethod('JcSingleSensorGameUpdateProcessor', s, jnew, [],
    [ret(alloc('JcSingleSensorGameUpdateProcessor', jinit_JcSingleSensorGameUpdateProcessor, [], false))]).

jmethod('JcSingleSensorGameUpdateProcessor', i, jinit_JcSingleSensorGameUpdateProcessor, [],
    [do(nv(this, 'JcSensorGameUpdateProcessor', jinit_JcSensorGameUpdateProcessor, [])),
        set(fld(this, f_accelerometerSensorUpdateProcessor), new('JcAccelerometerSensorUpdateProcessor', [])),
        set(fld(this, f_gyroSensorUpdateProcessor), new('JcGyroSensorUpdateProcessor', []))]).

    
jmethod('JcSingleSensorGameUpdateProcessor', i, jm_process, [l_anyType],
    [nop,
        do(send(this, jm_setNoSensors, []))]).

    
jmethod('JcSingleSensorGameUpdateProcessor', i, jm_sendNotifications, [l_anyType],
    [nop]).

