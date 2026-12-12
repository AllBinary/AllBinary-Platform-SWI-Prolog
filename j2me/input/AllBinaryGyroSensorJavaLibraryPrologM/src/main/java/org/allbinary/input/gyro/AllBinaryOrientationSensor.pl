% Generated Code Do Not Modify

jclass('JcAllBinaryOrientationSensor', 'JcAllBinarySensor', [], [f_sensorDataFloatArray = null, f_listener = null], ['NULL_ALLBINARY_ORIENTATION_SENSOR' = null], 'org.allbinary.input.gyro', class).

jmethod('JcAllBinaryOrientationSensor', s, jclinit, [],
    [nop,
        do(scall('JcAllBinarySensor', jclinit, [])),
        set(sf('JcAllBinaryOrientationSensor', 'NULL_ALLBINARY_ORIENTATION_SENSOR'), new('JcAllBinaryOrientationSensor', []))]).

    
jmethod('JcAllBinaryOrientationSensor', i, jm_setCompleteMotionGestureInputEventListener, [l_completeMotionGestureInputEventListenerInterface],
    [nop,
        set(fld(this, f_listener), l_completeMotionGestureInputEventListenerInterface)]).

    
jmethod('JcAllBinaryOrientationSensor', s, jnew, [],
    [ret(alloc('JcAllBinaryOrientationSensor', jinit_JcAllBinaryOrientationSensor, [], false))]).

jmethod('JcAllBinaryOrientationSensor', i, jinit_JcAllBinaryOrientationSensor, [],
    [nop,
        do(nv(this, 'JcAllBinarySensor', jinit_JcAllBinarySensor, [])),
        set(fld(this, f_sensorDataFloatArray), scall('JcPrimitiveFloatUtil', jm_getArrayInstance, [])),
        set(fld(this, f_listener), scall('JcNoCompleteMotionGestureInputEventListener', jm_getInstance, []))]).

    
jmethod('JcAllBinaryOrientationSensor', i, jm_getOrientation, [],
    [nop,
        throw(new('JcException', [fld(fld(this, f_commonStrings), f_NOT_IMPLEMENTED)]))]).

