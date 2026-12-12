% Generated Code Do Not Modify

jclass('JcAccelerometerSensorFactory', 'JObject', [], [], ['allBinaryAccelerometerSensor' = null], 'org.allbinary.input.accelerometer', class).

jmethod('JcAccelerometerSensorFactory', s, jclinit, [],
    [nop,
        set(sf('JcAccelerometerSensorFactory', 'allBinaryAccelerometerSensor'), sf('JcAllBinaryOrientationSensor', 'NULL_ALLBINARY_ORIENTATION_SENSOR'))]).

jmethod('JcAccelerometerSensorFactory', s, jnew, [],
    [ret(alloc('JcAccelerometerSensorFactory', jinit_JcAccelerometerSensorFactory, [], false))]).

jmethod('JcAccelerometerSensorFactory', i, jinit_JcAccelerometerSensorFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcAccelerometerSensorFactory', s, jm_init, [],
    [nop,
        local(l_features, scall('JcFeatures', jm_getInstance, [])),
        local(l_sensorFeatureFactory, scall('JcSensorFeatureFactory', jm_getInstance, [])),
        if(send(l_features, jm_isFeature, [fld(l_sensorFeatureFactory, f_ORIENTATION_SENSORS)]), [
            throw(new('JcException', ["No Orientation Sensors"]))], [
            if(send(l_features, jm_isFeature, [fld(l_sensorFeatureFactory, f_SIMULATED_ORIENTATION_SENSORS)]), [
            throw(new('JcException', ["No Simulation Sensors"]))], [
            if(send(l_features, jm_isFeature, [fld(l_sensorFeatureFactory, f_NO_ORIENTATION)]), [
            set(sf('JcAccelerometerSensorFactory', 'allBinaryAccelerometerSensor'), new('JcNoAccelerometerSensor', []))], [
            throw(new('JcException', ["Not Such SensorFeature"]))])])])]).

    
jmethod('JcAccelerometerSensorFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcAccelerometerSensorFactory', 'allBinaryAccelerometerSensor'))]).

