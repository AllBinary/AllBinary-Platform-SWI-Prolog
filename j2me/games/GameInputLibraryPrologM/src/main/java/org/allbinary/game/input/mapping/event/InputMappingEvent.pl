% Generated Code Do Not Modify

jclass('JcInputMappingEvent', 'JcAllBinaryEventObject', [], [f_inputToGameKeyMapping = null], [], 'org.allbinary.game.input.mapping.event', class).

jmethod('JcInputMappingEvent', s, jclinit, [],
    [nop,
        do(scall('JcAllBinaryEventObject', jclinit, []))]).

    
jmethod('JcInputMappingEvent', s, jnew, [l_anyType],
    [ret(alloc('JcInputMappingEvent', jinit_JcInputMappingEvent, [l_anyType], false))]).

jmethod('JcInputMappingEvent', i, jinit_JcInputMappingEvent, [l_anyType],
    [nop,
        do(nv(this, 'JcAllBinaryEventObject', jinit_JcAllBinaryEventObject, [l_anyType])),
        set(fld(this, f_inputToGameKeyMapping), scall('JcInputToGameKeyMapping', jm_getNullInstance, []))]).

    
jmethod('JcInputMappingEvent', i, jm_setInputToGameKeyMapping, [l_inputToGameKeyMapping],
    [nop,
        set(fld(this, f_inputToGameKeyMapping), l_inputToGameKeyMapping)]).

    
jmethod('JcInputMappingEvent', i, jm_getInputToGameKeyMapping, [],
    [nop,
        ret(fld(this, f_inputToGameKeyMapping))]).

