% Generated Code Do Not Modify

jclass('JcGyroSensorFactory', 'JObject', [], [], ['allBinaryGyroSensor' = null], 'org.allbinary.input.gyro', class).

jmethod('JcGyroSensorFactory', s, jclinit, [],
    [nop,
        set(sf('JcGyroSensorFactory', 'allBinaryGyroSensor'), sf('JcAllBinaryOrientationSensor', 'NULL_ALLBINARY_ORIENTATION_SENSOR'))]).

jmethod('JcGyroSensorFactory', s, jnew, [],
    [ret(alloc('JcGyroSensorFactory', jinit_JcGyroSensorFactory, [], false))]).

jmethod('JcGyroSensorFactory', i, jinit_JcGyroSensorFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcGyroSensorFactory', s, jm_init, [],
    [nop,
        set(sf('JcGyroSensorFactory', 'allBinaryGyroSensor'), new('JcNoGyroSensor', []))]).

    
jmethod('JcGyroSensorFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcGyroSensorFactory', 'allBinaryGyroSensor'))]).

