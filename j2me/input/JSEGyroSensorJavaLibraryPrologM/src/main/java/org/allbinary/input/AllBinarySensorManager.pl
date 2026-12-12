% Generated Code Do Not Modify

jclass('JcAllBinarySensorManager', 'JObject', [], [f_ORIENTATION_SENSOR_INPUT = null, f_ORIENTATION_TYPE = null, f_list = null], ['instance' = null], 'org.allbinary.input', class).

jmethod('JcAllBinarySensorManager', s, jclinit, [],
    [nop,
        set(sf('JcAllBinarySensorManager', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT))]).

    
jmethod('JcAllBinarySensorManager', s, jm_getInstance, [],
    [nop,
        if(eq(sf('JcAllBinarySensorManager', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)), [
            set(sf('JcAllBinarySensorManager', 'instance'), new('JcAllBinarySensorManager', []))], []),
        ret(sf('JcAllBinarySensorManager', 'instance'))]).

    
jmethod('JcAllBinarySensorManager', s, jnew, [],
    [ret(alloc('JcAllBinarySensorManager', jinit_JcAllBinarySensorManager, [], false))]).

jmethod('JcAllBinarySensorManager', i, jinit_JcAllBinarySensorManager, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_ORIENTATION_SENSOR_INPUT), "Orientation Sensor Input"),
        set(fld(this, f_ORIENTATION_TYPE), "Orientation Type"),
        set(fld(this, f_list), new('JcBasicArrayListD', []))]).

    
jmethod('JcAllBinarySensorManager', i, jm_init, [],
    [nop]).

    
jmethod('JcAllBinarySensorManager', i, jm_getSensorNamesList, [],
    [nop,
        ret(fld(this, f_list))]).

    
jmethod('JcAllBinarySensorManager', i, jm_shutdown, [],
    [nop]).

