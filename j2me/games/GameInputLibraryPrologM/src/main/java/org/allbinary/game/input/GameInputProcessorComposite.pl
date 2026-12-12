% Generated Code Do Not Modify

jclass('JcGameInputProcessorComposite', 'JcPlayerGameInput', [], [f_name = null, f_gameInputProcessorInterface = null, f_NAME_LABEL = null], [], 'org.allbinary.game.input', class).

jmethod('JcGameInputProcessorComposite', s, jclinit, [],
    [nop,
        do(scall('JcPlayerGameInput', jclinit, []))]).

    
jmethod('JcGameInputProcessorComposite', s, jnew, [l_name, l_gameInputProcessorInterface],
    [ret(alloc('JcGameInputProcessorComposite', jinit_JcGameInputProcessorComposite, [l_name, l_gameInputProcessorInterface], false))]).

jmethod('JcGameInputProcessorComposite', i, jinit_JcGameInputProcessorComposite, [l_name, l_gameInputProcessorInterface],
    [nop,
        do(nv(this, 'JcPlayerGameInput', jinit_JcPlayerGameInput, [new('JcBasicArrayListD', []), new('JcBasicArrayListD', []), neg(i, 1)])),
        set(fld(this, f_NAME_LABEL), " GameInputProcessorInterface: "),
        set(fld(this, f_name), l_name),
        set(fld(this, f_gameInputProcessorInterface), l_gameInputProcessorInterface)]).

    
jmethod('JcGameInputProcessorComposite', i, jm_update, [],
    [nop,
        try([
            local(l_list, send(this, jm_getGameKeyEventList, [])),
            do(send(fld(this, f_gameInputProcessorInterface), jm_onInput, [l_list]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_UPDATE), l_e]))])], none)]).

    
jmethod('JcGameInputProcessorComposite', i, jm_toString, [],
    [nop,
        ret(send(send(send(send(new('JcStringMaker', []), jm_append, [sup(this, 'JcPlayerGameInput', jm_toString, [])]), jm_append, [fld(this, f_NAME_LABEL)]), jm_append, [fld(this, f_name)]), jm_toString, []))]).

