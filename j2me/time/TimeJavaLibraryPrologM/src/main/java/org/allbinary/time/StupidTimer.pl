% Generated Code Do Not Modify

jclass('JcStupidTimer', 'JObject', [], [f_logUtil = null, f_commonStrings = null, f_nullUtil = null, f_threadObjectUtil = null], [], 'org.allbinary.time', class).

jmethod('JcStupidTimer', s, jclinit, [],
    [nop]).

jmethod('JcStupidTimer', s, jnew, [],
    [ret(alloc('JcStupidTimer', jinit_JcStupidTimer, [], false))]).

jmethod('JcStupidTimer', i, jinit_JcStupidTimer, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_nullUtil), scall('JcNullUtil', jm_getInstance, [])),
        set(fld(this, f_threadObjectUtil), scall('JcThreadObjectUtil', jm_getInstance, []))]).

    
jmethod('JcStupidTimer', i, jm_visitBool, [l_visitorInterface],
    [nop,
        local(l_result, send(l_visitorInterface, jm_visit, [fld(fld(this, f_nullUtil), f_NULL_OBJECT)])),
        local(l_result2, send(l_result, jm_booleanValue, [])),
        ret(l_result2)]).

    
jmethod('JcStupidTimer', i, jm_visit, [l_visitorInterface, l_timeDelayHelper],
    [nop,
        local(l_tookTooLong, false),
        local(l_WAITING_FOR, "Waiting for: "),
        do(scall('JcPreLogUtil', jm_put, [send(send(send(new('JcStringMaker', []), jm_append, [l_WAITING_FOR]), jm_append, [send(scall('JcStringUtil', jm_getInstance, []), jm_toString, [l_visitorInterface])]), jm_toString, []), this, fld(fld(this, f_commonStrings), f_VISIT)])),
        local(l_index, 0),
        while(send(this, jm_visitBool, [l_visitorInterface]), [
            if(eq(bin(i, rem, l_index, 10), 0), [
                do(scall('JcPreLogUtil', jm_put, [send(send(send(new('JcStringMaker', []), jm_append, [l_WAITING_FOR]), jm_appendint, [l_index]), jm_toString, []), this, fld(fld(this, f_commonStrings), f_VISIT)]))], []),
            do(pre(l_index, i, 1)),
            block([do(this), 
                do(send(fld(this, f_threadObjectUtil), jm_waitObjectFor, [this, 1800]))]),
            if(send(l_timeDelayHelper, jm_isTimeTNT, []), [
                set(l_tookTooLong, true),
                break], [])]),
        if(l_tookTooLong, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_VISIT), new('JcException', [send(send(send(new('JcStringMaker', []), jm_append, ["Took Too Long: "]), jm_append, [send(scall('JcStringUtil', jm_getInstance, []), jm_toString, [l_visitorInterface])]), jm_toString, [])])]))], [
            do(scall('JcPreLogUtil', jm_put, [send(l_timeDelayHelper, jm_toString, []), this, fld(fld(this, f_commonStrings), f_VISIT)]))])]).

    
jmethod('JcStupidTimer', i, jm_stopWaiting, [],
    [nop,
        block([do(this), 
            do(send(fld(this, f_threadObjectUtil), jm_notifyObject, [this]))])]).

