% Generated Code Do Not Modify

jclass('JcGyroSensorUpdateProcessor', 'JcProcessor', [], [], [], 'org.allbinary.input.gyro', class).

jmethod('JcGyroSensorUpdateProcessor', s, jclinit, [],
    [nop,
        do(scall('JcProcessor', jclinit, []))]).

jmethod('JcGyroSensorUpdateProcessor', s, jnew, [],
    [ret(alloc('JcGyroSensorUpdateProcessor', jinit_JcGyroSensorUpdateProcessor, [], false))]).

jmethod('JcGyroSensorUpdateProcessor', i, jinit_JcGyroSensorUpdateProcessor, [],
    [do(nv(this, 'JcProcessor', jinit_JcProcessor, []))]).

    
jmethod('JcGyroSensorUpdateProcessor', i, jm_process, [],
    [nop]).

