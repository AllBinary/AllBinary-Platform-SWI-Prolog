% Generated Code Do Not Modify

jclass('JcAllBinaryMagneticFieldSensor', 'JcAllBinarySensor', [], [], [], 'org.allbinary.input.magnetic.field', class).

jmethod('JcAllBinaryMagneticFieldSensor', s, jclinit, [],
    [nop,
        do(scall('JcAllBinarySensor', jclinit, []))]).

    
jmethod('JcAllBinaryMagneticFieldSensor', s, jnew, [],
    [ret(alloc('JcAllBinaryMagneticFieldSensor', jinit_JcAllBinaryMagneticFieldSensor, [], false))]).

jmethod('JcAllBinaryMagneticFieldSensor', i, jinit_JcAllBinaryMagneticFieldSensor, [],
    [nop,
        do(nv(this, 'JcAllBinarySensor', jinit_JcAllBinarySensor, []))]).

