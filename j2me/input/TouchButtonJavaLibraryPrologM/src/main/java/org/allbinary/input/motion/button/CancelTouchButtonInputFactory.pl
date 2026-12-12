% Generated Code Do Not Modify

jclass('JcCancelTouchButtonInputFactory', 'JObject', [], [f_cancelInputArray = null], ['instance' = null], 'org.allbinary.input.motion.button', class).

jmethod('JcCancelTouchButtonInputFactory', s, jclinit, [],
    [nop,
        set(sf('JcCancelTouchButtonInputFactory', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT))]).

    
jmethod('JcCancelTouchButtonInputFactory', s, jm_getInstance, [],
    [nop,
        if(eq(sf('JcCancelTouchButtonInputFactory', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)), [
            set(sf('JcCancelTouchButtonInputFactory', 'instance'), new('JcCancelTouchButtonInputFactory', []))], []),
        ret(sf('JcCancelTouchButtonInputFactory', 'instance'))]).

    
jmethod('JcCancelTouchButtonInputFactory', s, jnew, [],
    [ret(alloc('JcCancelTouchButtonInputFactory', jinit_JcCancelTouchButtonInputFactory, [], false))]).

jmethod('JcCancelTouchButtonInputFactory', i, jinit_JcCancelTouchButtonInputFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_cancelInputArray), newarr([fld(scall('JcInputFactory', jm_getInstance, []), f_MAX)], null)),
        local(l_basicTouchInputFactory, scall('JcBasicTouchInputFactory', jm_getInstance, [])),
        for([local(l_index, bin(i, sub, alen(fld(this, f_cancelInputArray)), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            set(idx(fld(this, f_cancelInputArray), l_index), fld(l_basicTouchInputFactory, f_NONE))]),
        set(idx(fld(this, f_cancelInputArray), send(fld(l_basicTouchInputFactory, f_UP), jm_getSourceId, [])), fld(l_basicTouchInputFactory, f_DOWN)),
        set(idx(fld(this, f_cancelInputArray), send(fld(l_basicTouchInputFactory, f_DOWN), jm_getSourceId, [])), fld(l_basicTouchInputFactory, f_UP)),
        set(idx(fld(this, f_cancelInputArray), send(fld(l_basicTouchInputFactory, f_LEFT), jm_getSourceId, [])), fld(l_basicTouchInputFactory, f_RIGHT)),
        set(idx(fld(this, f_cancelInputArray), send(fld(l_basicTouchInputFactory, f_RIGHT), jm_getSourceId, [])), fld(l_basicTouchInputFactory, f_LEFT))]).

    
jmethod('JcCancelTouchButtonInputFactory', i, jm_getCancel, [l_touchButtonInput],
    [nop,
        ret(idx(fld(this, f_cancelInputArray), send(l_touchButtonInput, jm_getSourceId, [])))]).

