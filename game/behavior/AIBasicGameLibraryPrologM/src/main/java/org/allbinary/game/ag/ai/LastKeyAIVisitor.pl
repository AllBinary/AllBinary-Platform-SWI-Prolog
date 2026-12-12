% Generated Code Do Not Modify

jclass('JcLastKeyAIVisitor', 'JcVisitor', [], [f_logUtil = null, f_TRUE = null], [], 'org.allbinary.game.ag.ai', class).

jmethod('JcLastKeyAIVisitor', s, jclinit, [],
    [nop,
        do(scall('JcVisitor', jclinit, []))]).

    
jmethod('JcLastKeyAIVisitor', s, jnew, [],
    [ret(alloc('JcLastKeyAIVisitor', jinit_JcLastKeyAIVisitor, [], false))]).

jmethod('JcLastKeyAIVisitor', i, jinit_JcLastKeyAIVisitor, [],
    [nop,
        do(nv(this, 'JcVisitor', jinit_JcVisitor, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_TRUE), fld(scall('JcBooleanFactory', jm_getInstance, []), f_TRUE))]).

    
jmethod('JcLastKeyAIVisitor', i, jm_visit, [l_anyType],
    [nop,
        try([
            local(l_basicAI, l_anyType),
            local(l_key, send(l_basicAI, jm_getLastKey, [])),
            if(ne(l_key, neg(i, 1)), [
                do(send(l_basicAI, jm_processKeyAI, [l_key]))], [])], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_VISIT), l_e]))])], none),
        ret(fld(this, f_TRUE))]).

