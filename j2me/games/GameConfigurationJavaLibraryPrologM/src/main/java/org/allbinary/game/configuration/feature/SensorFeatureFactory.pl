% Generated Code Do Not Modify

jclass('JcSensorFeatureFactory', 'JObject', [], [f_NO_ORIENTATION = null, f_ORIENTATION_SENSORS = null, f_SIMULATED_ORIENTATION_SENSORS = null, f_YAW = null, f_YAW_MINUS_RIGHT_PLUS_LEFT = null, f_YAW_MINUS_LEFT_PLUS_RIGHT = null, f_PITCH = null, f_ROLL = null], ['instance' = null], 'org.allbinary.game.configuration.feature', class).

jmethod('JcSensorFeatureFactory', s, jclinit, [],
    [nop,
        set(sf('JcSensorFeatureFactory', 'instance'), new('JcSensorFeatureFactory', []))]).

    
jmethod('JcSensorFeatureFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcSensorFeatureFactory', 'instance'))]).

    
jmethod('JcSensorFeatureFactory', s, jnew, [],
    [ret(alloc('JcSensorFeatureFactory', jinit_JcSensorFeatureFactory, [], false))]).

jmethod('JcSensorFeatureFactory', i, jinit_JcSensorFeatureFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_NO_ORIENTATION), new('JcSensorFeature', ["No Orientation"])),
        set(fld(this, f_ORIENTATION_SENSORS), new('JcSensorFeature', ["Orientation Sensors"])),
        set(fld(this, f_SIMULATED_ORIENTATION_SENSORS), new('JcSensorFeature', ["Simulated Orientation Sensors"])),
        set(fld(this, f_YAW), new('JcSensorFeature', ["Yaw"])),
        set(fld(this, f_YAW_MINUS_RIGHT_PLUS_LEFT), new('JcSensorFeature', ["Yaw -Right +Left"])),
        set(fld(this, f_YAW_MINUS_LEFT_PLUS_RIGHT), new('JcSensorFeature', ["Yaw -Left +Right "])),
        set(fld(this, f_PITCH), new('JcSensorFeature', ["Pitch"])),
        set(fld(this, f_ROLL), new('JcSensorFeature', ["Roll"]))]).

