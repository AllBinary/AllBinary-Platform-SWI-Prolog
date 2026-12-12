% Generated Code Do Not Modify

jclass('JcNullEmulatorView', 'JObject', ['JcEmulatorViewInterface'], [], ['NULL_EMULATOR_VIEW' = null], 'org.allbinary.view', class).

jmethod('JcNullEmulatorView', s, jclinit, [],
    [nop,
        set(sf('JcNullEmulatorView', 'NULL_EMULATOR_VIEW'), new('JcNullEmulatorView', []))]).

jmethod('JcNullEmulatorView', s, jnew, [],
    [ret(alloc('JcNullEmulatorView', jinit_JcNullEmulatorView, [], false))]).

jmethod('JcNullEmulatorView', i, jinit_JcNullEmulatorView, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcNullEmulatorView', i, jm_setMidlet, [l_midlet],
    [nop]).

    
jmethod('JcNullEmulatorView', i, jm_onEmulatorInitComplete, [l_midletActivity],
    [nop]).

    
jmethod('JcNullEmulatorView', i, jm_onSetDisplayable, [l_displayable],
    [nop]).

