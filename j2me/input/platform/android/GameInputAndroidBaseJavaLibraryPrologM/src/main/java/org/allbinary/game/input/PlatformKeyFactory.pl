% Generated Code Do Not Modify

jclass('JcPlatformKeyFactory', 'JObject', [], [f_androidKeyFactory = null], ['instance' = null], 'org.allbinary.game.input', class).

jmethod('JcPlatformKeyFactory', s, jclinit, [],
    [nop,
        set(sf('JcPlatformKeyFactory', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT))]).

jmethod('JcPlatformKeyFactory', s, jnew, [],
    [ret(alloc('JcPlatformKeyFactory', jinit_JcPlatformKeyFactory, [], false))]).

jmethod('JcPlatformKeyFactory', i, jinit_JcPlatformKeyFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_androidKeyFactory), scall('JcActivityFractureControllerUtilFactory', jm_getInstance, []))]).

    
jmethod('JcPlatformKeyFactory', s, jm_getInstance, [],
    [nop,
        if(eq(sf('JcPlatformKeyFactory', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)), [
            set(sf('JcPlatformKeyFactory', 'instance'), new('JcPlatformKeyFactory', []))], []),
        ret(sf('JcPlatformKeyFactory', 'instance'))]).

    
jmethod('JcPlatformKeyFactory', i, jm_getString, [l_keyCode],
    [nop,
        ret(scall('JcAndroidGameKey', jm_getString, [l_keyCode]))]).

    
jmethod('JcPlatformKeyFactory', i, jm_isSubmission, [l_input],
    [nop,
        ret(send(fld(this, f_androidKeyFactory), jm_isSubmission, [l_input]))]).

    
jmethod('JcPlatformKeyFactory', i, jm_isDelete, [l_input],
    [nop,
        ret(send(fld(this, f_androidKeyFactory), jm_isDelete, [l_input]))]).

    
jmethod('JcPlatformKeyFactory', i, jm_isBackSpace, [l_input],
    [nop,
        ret(send(fld(this, f_androidKeyFactory), jm_isBackSpace, [l_input]))]).

    
jmethod('JcPlatformKeyFactory', i, jm_isLeft, [l_input],
    [nop,
        ret(send(fld(this, f_androidKeyFactory), jm_isLeft, [l_input]))]).

    
jmethod('JcPlatformKeyFactory', i, jm_isRight, [l_input],
    [nop,
        ret(send(fld(this, f_androidKeyFactory), jm_isRight, [l_input]))]).

    
jmethod('JcPlatformKeyFactory', i, jm_isUp, [l_input],
    [nop,
        ret(send(fld(this, f_androidKeyFactory), jm_isUp, [l_input]))]).

    
jmethod('JcPlatformKeyFactory', i, jm_isDown, [l_input],
    [nop,
        ret(send(fld(this, f_androidKeyFactory), jm_isDown, [l_input]))]).

    
jmethod('JcPlatformKeyFactory', i, jm_isEnter, [l_input],
    [nop,
        ret(send(fld(this, f_androidKeyFactory), jm_isEnter, [l_input]))]).

