% Generated Code Do Not Modify

jclass('JcAccelerometerSensorUpdateProcessor', 'JcProcessor', [], [], [], 'org.allbinary.input.gyro', class).

jmethod('JcAccelerometerSensorUpdateProcessor', s, jclinit, [],
    [nop,
        do(scall('JcProcessor', jclinit, []))]).

jmethod('JcAccelerometerSensorUpdateProcessor', s, jnew, [],
    [ret(alloc('JcAccelerometerSensorUpdateProcessor', jinit_JcAccelerometerSensorUpdateProcessor, [], false))]).

jmethod('JcAccelerometerSensorUpdateProcessor', i, jinit_JcAccelerometerSensorUpdateProcessor, [],
    [do(nv(this, 'JcProcessor', jinit_JcProcessor, []))]).

    
jmethod('JcAccelerometerSensorUpdateProcessor', i, jm_process, [],
    [nop,
        local(l_sensorFeatureFactory, scall('JcSensorFeatureFactory', jm_getInstance, [])),
        if(send(scall('JcFeatures', jm_getInstance, []), jm_isFeature, [fld(l_sensorFeatureFactory, f_ORIENTATION_SENSORS)]), [
            do(send(scall('JcAccelerometerSensorFactory', jm_getInstance, []), jm_setCompleteMotionGestureInputEventListener, [new('JcSingleKeyPressGameKeyFromMotionGestureEventListener', [])]))], [
            if(send(scall('JcFeatures', jm_getInstance, []), jm_isFeature, [fld(l_sensorFeatureFactory, f_SIMULATED_ORIENTATION_SENSORS)]), [
            do(send(scall('JcAccelerometerSensorFactory', jm_getInstance, []), jm_setCompleteMotionGestureInputEventListener, [new('JcSingleKeyPressGameKeyFromMotionGestureEventListener', [])]))], [
            if(send(scall('JcFeatures', jm_getInstance, []), jm_isFeature, [fld(l_sensorFeatureFactory, f_NO_ORIENTATION)]), [
            do(send(scall('JcAccelerometerSensorFactory', jm_getInstance, []), jm_setCompleteMotionGestureInputEventListener, [scall('JcNoCompleteMotionGestureInputEventListener', jm_getInstance, [])]))], [
            throw(new('JcException', ["Sensor Feature Not Set"]))])])])]).

