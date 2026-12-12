% Generated Code Do Not Modify

jclass('JcAnalogControllerConfigurationEvent', 'JcAllBinaryEventObject', [], [], [], 'org.allbinary.android.input.motion.event', class).

jmethod('JcAnalogControllerConfigurationEvent', s, jclinit, [],
    [nop,
        do(scall('JcAllBinaryEventObject', jclinit, []))]).

    
jmethod('JcAnalogControllerConfigurationEvent', s, jnew, [l_anyType],
    [ret(alloc('JcAnalogControllerConfigurationEvent', jinit_JcAnalogControllerConfigurationEvent, [l_anyType], false))]).

jmethod('JcAnalogControllerConfigurationEvent', i, jinit_JcAnalogControllerConfigurationEvent, [l_anyType],
    [nop,
        do(nv(this, 'JcAllBinaryEventObject', jinit_JcAllBinaryEventObject, [l_anyType]))]).

