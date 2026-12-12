% Generated Code Do Not Modify

jclass('JcOrientationToGameKeyEvent', 'JObject', [], [f_allBinaryGyroSensor = null, f_MIN = 0], [], 'org.allbinary.input.gyro', class).

jmethod('JcOrientationToGameKeyEvent', s, jclinit, [],
    [nop]).

    
jmethod('JcOrientationToGameKeyEvent', s, jnew, [],
    [ret(alloc('JcOrientationToGameKeyEvent', jinit_JcOrientationToGameKeyEvent, [], false))]).

jmethod('JcOrientationToGameKeyEvent', i, jinit_JcOrientationToGameKeyEvent, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_MIN), 15),
        if(send(scall('JcFeatures', jm_getInstance, []), jm_isFeature, [fld(scall('JcSensorFeatureFactory', jm_getInstance, []), f_NO_ORIENTATION)]), [
            set(fld(this, f_allBinaryGyroSensor), new('JcNoGyroSensor', []))], [
            throw(new('JcException', ["Not Such Feature"]))])]).

    
jmethod('JcOrientationToGameKeyEvent', i, jm_setAllBinaryGyroSensor, [l_allBinaryGyroSensor],
    [nop,
        set(fld(this, f_allBinaryGyroSensor), l_allBinaryGyroSensor)]).

    
jmethod('JcOrientationToGameKeyEvent', i, jm_getAllBinaryGyroSensor, [],
    [nop,
        ret(fld(this, f_allBinaryGyroSensor))]).

    
jmethod('JcOrientationToGameKeyEvent', i, jm_process, [],
    [nop]).

    
jmethod('JcOrientationToGameKeyEvent', i, jm_updateGameKeyEvents, [l_orientation, l_yaw, l_pitch, l_roll],
    [nop]).

