% Generated Code Do Not Modify

jclass('JcPlatformFormInputMappingFactory', 'JObject', [], [f_logUtil = null, f_inputToGameKeyMapping = null], ['instance' = null], 'org.allbinary.game.input', class).

jmethod('JcPlatformFormInputMappingFactory', s, jclinit, [],
    [nop,
        set(sf('JcPlatformFormInputMappingFactory', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT))]).

jmethod('JcPlatformFormInputMappingFactory', s, jnew, [],
    [ret(alloc('JcPlatformFormInputMappingFactory', jinit_JcPlatformFormInputMappingFactory, [], false))]).

jmethod('JcPlatformFormInputMappingFactory', i, jinit_JcPlatformFormInputMappingFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_inputToGameKeyMapping), scall('JcInputToGameKeyMapping', jm_getNullInstance, []))]).

    
jmethod('JcPlatformFormInputMappingFactory', s, jm_getInstance, [],
    [nop,
        if(eq(sf('JcPlatformFormInputMappingFactory', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)), [
            set(sf('JcPlatformFormInputMappingFactory', 'instance'), new('JcPlatformFormInputMappingFactory', []))], []),
        ret(sf('JcPlatformFormInputMappingFactory', 'instance'))]).

    
jmethod('JcPlatformFormInputMappingFactory', i, jm_getOrCreate, [],
    [nop,
        try([
            if(eq(fld(this, f_inputToGameKeyMapping), scall('JcInputToGameKeyMapping', jm_getNullInstance, [])), [
                local(l_pcKeyFactory, scall('JcPCKeyFactory', jm_getInstance, [])),
                local(l_inputToGameKeyMapping, new('JcInputToGameKeyMapping', [])),
                local(l_gameKeyFactory, scall('JcGameKeyFactory', jm_getInstance, [])),
                local(l_basicTouchInputFactory, scall('JcBasicTouchInputFactory', jm_getInstance, [])),
                do(send(l_inputToGameKeyMapping, jm_add, [fld(l_gameKeyFactory, f_UP), fld(l_pcKeyFactory, f_DPAD_UP)])),
                do(send(l_inputToGameKeyMapping, jm_add, [fld(l_gameKeyFactory, f_DOWN), fld(l_pcKeyFactory, f_DPAD_DOWN)])),
                do(send(l_inputToGameKeyMapping, jm_add, [fld(l_gameKeyFactory, f_LEFT), fld(l_pcKeyFactory, f_DPAD_LEFT)])),
                do(send(l_inputToGameKeyMapping, jm_add, [fld(l_gameKeyFactory, f_RIGHT), fld(l_pcKeyFactory, f_DPAD_RIGHT)])),
                do(send(l_inputToGameKeyMapping, jm_add, [fld(l_gameKeyFactory, f_KEY_NUM1), fld(l_pcKeyFactory, f_ENTER)])),
                do(send(l_inputToGameKeyMapping, jm_add, [fld(l_gameKeyFactory, f_UP), fld(l_basicTouchInputFactory, f_UP)])),
                do(send(l_inputToGameKeyMapping, jm_add, [fld(l_gameKeyFactory, f_LEFT), fld(l_basicTouchInputFactory, f_LEFT)])),
                do(send(l_inputToGameKeyMapping, jm_add, [fld(l_gameKeyFactory, f_RIGHT), fld(l_basicTouchInputFactory, f_RIGHT)])),
                do(send(l_inputToGameKeyMapping, jm_add, [fld(l_gameKeyFactory, f_DOWN), fld(l_basicTouchInputFactory, f_DOWN)])),
                set(fld(this, f_inputToGameKeyMapping), l_inputToGameKeyMapping)], [])], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_GET_INSTANCE), l_e]))])], none),
        ret(fld(this, f_inputToGameKeyMapping))]).

