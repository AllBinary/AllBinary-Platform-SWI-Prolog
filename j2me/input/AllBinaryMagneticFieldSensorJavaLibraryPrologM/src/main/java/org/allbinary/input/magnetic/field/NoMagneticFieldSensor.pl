% Generated Code Do Not Modify

jclass('JcNoMagneticFieldSensor', 'JcAllBinaryMagneticFieldSensor', ['JcAllBinarySensorListener'], [], [], 'org.allbinary.input.magnetic.field', class).

jmethod('JcNoMagneticFieldSensor', s, jclinit, [],
    [nop,
        do(scall('JcAllBinaryMagneticFieldSensor', jclinit, []))]).

jmethod('JcNoMagneticFieldSensor', s, jnew, [],
    [ret(alloc('JcNoMagneticFieldSensor', jinit_JcNoMagneticFieldSensor, [], false))]).

jmethod('JcNoMagneticFieldSensor', i, jinit_JcNoMagneticFieldSensor, [],
    [do(nv(this, 'JcAllBinaryMagneticFieldSensor', jinit_JcAllBinaryMagneticFieldSensor, []))]).

    
jmethod('JcNoMagneticFieldSensor', i, jm_getOrientation, [],
    [nop,
        ret(sf('JcOrientation', 'NONE'))]).

    
jmethod('JcNoMagneticFieldSensor', i, jm_onSensorChange, [],
    [nop]).

