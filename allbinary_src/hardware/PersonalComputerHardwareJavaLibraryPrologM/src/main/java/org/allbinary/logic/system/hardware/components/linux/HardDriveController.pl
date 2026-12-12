% Generated Code Do Not Modify

jclass('JcHardDriveController', 'JObject', ['JcHardwareComponentInterface', 'JcHardDriveControllerInterface'], [f_data = null], [], 'org.allbinary.logic.system.hardware.components.linux', class).

jmethod('JcHardDriveController', s, jclinit, [],
    [nop]).

    
jmethod('JcHardDriveController', s, jnew, [l_data],
    [ret(alloc('JcHardDriveController', jinit_JcHardDriveController, [l_data], false))]).

jmethod('JcHardDriveController', i, jinit_JcHardDriveController, [l_data],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_data), l_data)]).

    
jmethod('JcHardDriveController', i, jm_compareTo, [l_componentInterface],
    [nop,
        ret(true)]).

    
jmethod('JcHardDriveController', i, jm_toString, [],
    [nop,
        ret(fld(this, f_data))]).

