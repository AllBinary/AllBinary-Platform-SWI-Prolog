% Generated Code Do Not Modify

jclass('JcAllBinarySensor', 'JObject', ['JcAllBinarySensorListener'], [f_logUtil = null, f_commonStrings = null], ['NULL_ALLBINARY_SENSOR' = null, 'max' = 0], 'org.allbinary.input', class).

jmethod('JcAllBinarySensor', s, jclinit, [],
    [nop,
        set(sf('JcAllBinarySensor', 'NULL_ALLBINARY_SENSOR'), new('JcAllBinarySensor', [])),
        set(sf('JcAllBinarySensor', 'max'), 100)]).

    
jmethod('JcAllBinarySensor', s, jnew, [],
    [ret(alloc('JcAllBinarySensor', jinit_JcAllBinarySensor, [], false))]).

jmethod('JcAllBinarySensor', i, jinit_JcAllBinarySensor, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, []))]).

    
jmethod('JcAllBinarySensor', i, jm_init, [],
    [nop]).

    
jmethod('JcAllBinarySensor', i, jm_update, [],
    [nop]).

    
jmethod('JcAllBinarySensor', s, jm_setMax, [l_max],
    [nop,
        set(sf('JcAllBinarySensor', 'max'), l_max)]).

    
jmethod('JcAllBinarySensor', s, jm_getMax, [],
    [nop,
        ret(sf('JcAllBinarySensor', 'max'))]).

    
jmethod('JcAllBinarySensor', i, jm_getId, [],
    [nop,
        ret(scall('JcAllBinarySensor', jm_getMax, []))]).

    
jmethod('JcAllBinarySensor', i, jm_shutdown, [],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, "shutdown"]))]).

    
jmethod('JcAllBinarySensor', i, jm_onSensorChange, [],
    [nop,
        do(scall('JcForcedLogUtil', jm_log, [fld(fld(this, f_commonStrings), f_NOT_IMPLEMENTED), this]))]).

