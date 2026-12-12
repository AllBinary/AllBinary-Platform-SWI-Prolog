% Generated Code Do Not Modify

jclass('JcNoGyroSensor', 'JcAllBinaryOrientationSensor', ['JcAllBinarySensorListener'], [], [], 'org.allbinary.input.gyro', class).

jmethod('JcNoGyroSensor', s, jclinit, [],
    [nop,
        do(scall('JcAllBinaryOrientationSensor', jclinit, []))]).

    
jmethod('JcNoGyroSensor', s, jnew, [],
    [ret(alloc('JcNoGyroSensor', jinit_JcNoGyroSensor, [], false))]).

jmethod('JcNoGyroSensor', i, jinit_JcNoGyroSensor, [],
    [nop,
        do(nv(this, 'JcAllBinaryOrientationSensor', jinit_JcAllBinaryOrientationSensor, [])),
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)]))]).

    
jmethod('JcNoGyroSensor', i, jm_getOrientation, [],
    [nop,
        ret(sf('JcOrientation', 'NONE'))]).

    
jmethod('JcNoGyroSensor', i, jm_onSensorChange, [],
    [nop]).

