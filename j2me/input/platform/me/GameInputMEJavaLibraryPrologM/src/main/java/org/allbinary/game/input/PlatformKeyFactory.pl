% Generated Code Do Not Modify

jclass('JcPlatformKeyFactory', 'JObject', [], [], ['instance' = null], 'org.allbinary.game.input', class).

jmethod('JcPlatformKeyFactory', s, jclinit, [],
    [nop,
        set(sf('JcPlatformKeyFactory', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT))]).

jmethod('JcPlatformKeyFactory', s, jnew, [],
    [ret(alloc('JcPlatformKeyFactory', jinit_JcPlatformKeyFactory, [], false))]).

jmethod('JcPlatformKeyFactory', i, jinit_JcPlatformKeyFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcPlatformKeyFactory', s, jm_getInstance, [],
    [nop,
        if(eq(sf('JcPlatformKeyFactory', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)), [
            set(sf('JcPlatformKeyFactory', 'instance'), new('JcPlatformKeyFactory', []))], []),
        ret(sf('JcPlatformKeyFactory', 'instance'))]).

    
jmethod('JcPlatformKeyFactory', i, jm_getString, [l_keyCode],
    [nop,
        ret(scall('JcJ2MEGameKey', jm_getString, [l_keyCode]))]).

    
jmethod('JcPlatformKeyFactory', i, jm_isSubmission, [l_input],
    [nop,
        ret(send(scall('JcJ2MEKeyFactory', jm_getInstance, []), jm_isSubmission, [l_input]))]).

    
jmethod('JcPlatformKeyFactory', i, jm_isDelete, [l_input],
    [nop,
        ret(send(scall('JcJ2MEKeyFactory', jm_getInstance, []), jm_isDelete, [l_input]))]).

    
jmethod('JcPlatformKeyFactory', i, jm_isBackSpace, [l_input],
    [nop,
        ret(send(scall('JcJ2MEKeyFactory', jm_getInstance, []), jm_isBackSpace, [l_input]))]).

    
jmethod('JcPlatformKeyFactory', i, jm_isLeft, [l_input],
    [nop,
        ret(send(scall('JcJ2MEKeyFactory', jm_getInstance, []), jm_isLeft, [l_input]))]).

    
jmethod('JcPlatformKeyFactory', i, jm_isRight, [l_input],
    [nop,
        ret(send(scall('JcJ2MEKeyFactory', jm_getInstance, []), jm_isRight, [l_input]))]).

    
jmethod('JcPlatformKeyFactory', i, jm_isUp, [l_input],
    [nop,
        ret(send(scall('JcJ2MEKeyFactory', jm_getInstance, []), jm_isUp, [l_input]))]).

    
jmethod('JcPlatformKeyFactory', i, jm_isDown, [l_input],
    [nop,
        ret(send(scall('JcJ2MEKeyFactory', jm_getInstance, []), jm_isDown, [l_input]))]).

    
jmethod('JcPlatformKeyFactory', i, jm_isEnter, [l_input],
    [nop,
        ret(send(scall('JcJ2MEKeyFactory', jm_getInstance, []), jm_isEnter, [l_input]))]).

