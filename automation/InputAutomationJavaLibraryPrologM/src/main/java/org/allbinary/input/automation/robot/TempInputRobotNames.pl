% Generated Code Do Not Modify

jclass('JcTempInputRobotNames', 'JObject', [], [], ['LOW_NAME' = null, 'SYS_NAME' = null, 'DX_NAME' = null], 'org.allbinary.input.automation.robot', class).

jmethod('JcTempInputRobotNames', s, jclinit, [],
    [nop,
        set(sf('JcTempInputRobotNames', 'LOW_NAME'), "Low Level"),
        set(sf('JcTempInputRobotNames', 'SYS_NAME'), "System Drivers"),
        set(sf('JcTempInputRobotNames', 'DX_NAME'), "DirectX")]).

    
jmethod('JcTempInputRobotNames', s, jnew, [],
    [ret(alloc('JcTempInputRobotNames', jinit_JcTempInputRobotNames, [], false))]).

jmethod('JcTempInputRobotNames', i, jinit_JcTempInputRobotNames, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

