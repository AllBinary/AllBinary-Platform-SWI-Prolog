% Generated Code Do Not Modify

jclass('JcPlayerStateUtil', 'JObject', [], [f_commonStrings = null, f_UNREALIZED = null, f_REALIZED = null, f_PREFETCHED = null, f_STARTED = null, f_CLOSED = null], ['instance' = null], 'org.allbinary.media.audio', class).

jmethod('JcPlayerStateUtil', s, jclinit, [],
    [nop,
        set(sf('JcPlayerStateUtil', 'instance'), new('JcPlayerStateUtil', []))]).

jmethod('JcPlayerStateUtil', s, jnew, [],
    [ret(alloc('JcPlayerStateUtil', jinit_JcPlayerStateUtil, [], false))]).

jmethod('JcPlayerStateUtil', i, jinit_JcPlayerStateUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_UNREALIZED), "UNREALIZED"),
        set(fld(this, f_REALIZED), "REALIZED"),
        set(fld(this, f_PREFETCHED), "PREFETCHED"),
        set(fld(this, f_STARTED), "STARTED"),
        set(fld(this, f_CLOSED), "CLOSED")]).

    
jmethod('JcPlayerStateUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcPlayerStateUtil', 'instance'))]).

    
jmethod('JcPlayerStateUtil', i, jm_convert, [l_state],
    [nop,
        if(eq(l_state, sf('JcPlayer', 'UNREALIZED')), [
            ret(fld(this, f_UNREALIZED))], [
            if(eq(l_state, sf('JcPlayer', 'REALIZED')), [
            ret(fld(this, f_REALIZED))], [
            if(eq(l_state, sf('JcPlayer', 'PREFETCHED')), [
            ret(fld(this, f_PREFETCHED))], [
            if(eq(l_state, sf('JcPlayer', 'STARTED')), [
            ret(fld(this, f_STARTED))], [
            if(eq(l_state, sf('JcPlayer', 'CLOSED')), [
            ret(fld(this, f_CLOSED))], [])])])])]),
        ret(fld(fld(this, f_commonStrings), f_UNKNOWN))]).

