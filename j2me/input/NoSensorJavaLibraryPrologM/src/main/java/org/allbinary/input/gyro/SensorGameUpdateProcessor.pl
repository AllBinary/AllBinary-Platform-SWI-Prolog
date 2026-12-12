% Generated Code Do Not Modify

jclass('JcSensorGameUpdateProcessor', 'JObject', [], [f_inputSensor = null], [], 'org.allbinary.input.gyro', class).

jmethod('JcSensorGameUpdateProcessor', s, jclinit, [],
    [nop]).

jmethod('JcSensorGameUpdateProcessor', s, jnew, [],
    [ret(alloc('JcSensorGameUpdateProcessor', jinit_JcSensorGameUpdateProcessor, [], false))]).

jmethod('JcSensorGameUpdateProcessor', i, jinit_JcSensorGameUpdateProcessor, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_inputSensor), scall('JcNoAllBinarySensor', jm_getInstance, []))]).

    
jmethod('JcSensorGameUpdateProcessor', i, jm_setInputSensor, [l_inputSensor],
    [nop,
        set(fld(this, f_inputSensor), l_inputSensor)]).

    
jmethod('JcSensorGameUpdateProcessor', i, jm_getInputSensor, [],
    [nop,
        ret(fld(this, f_inputSensor))]).

    
jmethod('JcSensorGameUpdateProcessor', i, jm_process, [l_anyType],
    [nop]).

    
jmethod('JcSensorGameUpdateProcessor', i, jm_sendNotifications, [l_anyType],
    [nop]).

    
jmethod('JcSensorGameUpdateProcessor', i, jm_isAnySensor, [],
    [nop,
        if(eq(fld(this, f_inputSensor), scall('JcNoAllBinarySensor', jm_getInstance, [])), [
            ret(false)], [
            ret(true)])]).

    
jmethod('JcSensorGameUpdateProcessor', i, jm_setNoSensors, [],
    [nop,
        do(send(this, jm_setInputSensor, [scall('JcNoAllBinarySensor', jm_getInstance, [])]))]).

