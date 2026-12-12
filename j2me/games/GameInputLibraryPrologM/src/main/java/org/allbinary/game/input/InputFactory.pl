% Generated Code Do Not Modify

jclass('JcInputFactory', 'JObject', [], [f_logUtil = null, f_commonStrings = null, f_KEY_CODE_LABEL = null, f_DEVICE_ID_LABEL = null, f_MAX = 0, f_inputIntegerArray = null, f_NO_INPUT = null], ['instance' = null], 'org.allbinary.game.input', class).

jmethod('JcInputFactory', s, jclinit, [],
    [nop,
        set(sf('JcInputFactory', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT))]).

    
jmethod('JcInputFactory', s, jm_getInstance, [],
    [nop,
        if(eq(sf('JcInputFactory', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)), [
            set(sf('JcInputFactory', 'instance'), new('JcInputFactory', []))], []),
        ret(sf('JcInputFactory', 'instance'))]).

    
jmethod('JcInputFactory', s, jnew, [],
    [ret(alloc('JcInputFactory', jinit_JcInputFactory, [], false))]).

jmethod('JcInputFactory', i, jinit_JcInputFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_KEY_CODE_LABEL), "KeyCode: "),
        set(fld(this, f_DEVICE_ID_LABEL), "DeviceId: "),
        set(fld(this, f_MAX), send(scall('JcSmallIntegerSingletonFactory', jm_getInstance, []), jm_getMin, [])),
        set(fld(this, f_inputIntegerArray), newarr([fld(this, f_MAX)], null)),
        set(fld(this, f_NO_INPUT), new('JcInput', [0, fld(fld(this, f_commonStrings), f_UNKNOWN)])),
        local(l_size, alen(fld(this, f_inputIntegerArray))),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(idx(fld(this, f_inputIntegerArray), l_index), fld(this, f_NO_INPUT))])]).

    
jmethod('JcInputFactory', i, jm_add, [l_id, l_input],
    [nop,
        set(idx(fld(this, f_inputIntegerArray), l_id), l_input)]).

    
jmethod('JcInputFactory', i, jm_getInstanceById, [l_id],
    [nop,
        if(cmp(lt, l_id, 0), [
            set(l_id, neg(i, l_id))], []),
        if(cmp(gt, l_id, alen(fld(this, f_inputIntegerArray))), [
            do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, ["Warning id: "]), jm_appendint, [l_id]), jm_toString, []), this, fld(fld(this, f_commonStrings), f_GET_INSTANCE)])),
            ret(fld(this, f_NO_INPUT))], []),
        ret(idx(fld(this, f_inputIntegerArray), l_id))]).

