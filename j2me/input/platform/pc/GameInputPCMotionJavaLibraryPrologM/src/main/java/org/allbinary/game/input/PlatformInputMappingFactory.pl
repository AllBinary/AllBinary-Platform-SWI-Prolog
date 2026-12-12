% Generated Code Do Not Modify

jclass('JcPlatformInputMappingFactory', 'JObject', [], [f_logUtil = null, f_inputToGameKeyMapping = null], ['instance' = null], 'org.allbinary.game.input', class).

jmethod('JcPlatformInputMappingFactory', s, jclinit, [],
    [nop,
        set(sf('JcPlatformInputMappingFactory', 'instance'), new('JcPlatformInputMappingFactory', []))]).

jmethod('JcPlatformInputMappingFactory', s, jnew, [],
    [ret(alloc('JcPlatformInputMappingFactory', jinit_JcPlatformInputMappingFactory, [], false))]).

jmethod('JcPlatformInputMappingFactory', i, jinit_JcPlatformInputMappingFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_inputToGameKeyMapping), scall('JcPersistentInputMapping', jm_getNullInstance, []))]).

    
jmethod('JcPlatformInputMappingFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcPlatformInputMappingFactory', 'instance'))]).

    
jmethod('JcPlatformInputMappingFactory', i, jm_getPersistentInputMappingInstance, [],
    [nop,
        try([
            if(eq(fld(this, f_inputToGameKeyMapping), scall('JcPersistentInputMapping', jm_getNullInstance, [])), [
                set(fld(this, f_inputToGameKeyMapping), new('JcMotionLaptopGameInputMapping', []))], [])], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_GET_INSTANCE), l_e]))])], none),
        ret(fld(this, f_inputToGameKeyMapping))]).

