% Generated Code Do Not Modify

jclass('JcOrientationData', 'JObject', [], [f_ORIENTATION_SENSOR_INPUT = null, f_ORIENTATION_TYPE = null], ['SINGLETON' = null], 'org.allbinary.input.gyro', class).

jmethod('JcOrientationData', s, jclinit, [],
    [nop,
        set(sf('JcOrientationData', 'SINGLETON'), new('JcOrientationData', []))]).

    
jmethod('JcOrientationData', s, jnew, [],
    [ret(alloc('JcOrientationData', jinit_JcOrientationData, [], false))]).

jmethod('JcOrientationData', i, jinit_JcOrientationData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_ORIENTATION_SENSOR_INPUT), "Orientation Sensor Input"),
        set(fld(this, f_ORIENTATION_TYPE), "Orientation Type")]).

    
jmethod('JcOrientationData', s, jm_getInstance, [],
    [nop,
        ret(sf('JcOrientationData', 'SINGLETON'))]).

