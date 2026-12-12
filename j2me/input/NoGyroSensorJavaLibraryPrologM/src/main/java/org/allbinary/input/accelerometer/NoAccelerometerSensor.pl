% Generated Code Do Not Modify

jclass('JcNoAccelerometerSensor', 'JcAllBinaryOrientationSensor', [], [], [], 'org.allbinary.input.accelerometer', class).

jmethod('JcNoAccelerometerSensor', s, jclinit, [],
    [nop,
        do(scall('JcAllBinaryOrientationSensor', jclinit, []))]).

    
jmethod('JcNoAccelerometerSensor', s, jnew, [],
    [ret(alloc('JcNoAccelerometerSensor', jinit_JcNoAccelerometerSensor, [], false))]).

jmethod('JcNoAccelerometerSensor', i, jinit_JcNoAccelerometerSensor, [],
    [nop,
        do(nv(this, 'JcAllBinaryOrientationSensor', jinit_JcAllBinaryOrientationSensor, []))]).

    
jmethod('JcNoAccelerometerSensor', i, jm_getOrientation, [],
    [nop,
        ret(sf('JcOrientation', 'NONE'))]).

    
jmethod('JcNoAccelerometerSensor', i, jm_onSensorChange, [],
    [nop]).

