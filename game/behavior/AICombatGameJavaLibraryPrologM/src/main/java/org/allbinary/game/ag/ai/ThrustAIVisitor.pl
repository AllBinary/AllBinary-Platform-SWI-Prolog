% Generated Code Do Not Modify

jclass('JcThrustAIVisitor', 'JcVisitor', [], [f_logUtil = null, f_TRUE = null], [], 'org.allbinary.game.ag.ai', class).

jmethod('JcThrustAIVisitor', s, jclinit, [],
    [nop,
        do(scall('JcVisitor', jclinit, []))]).

    
jmethod('JcThrustAIVisitor', s, jnew, [],
    [ret(alloc('JcThrustAIVisitor', jinit_JcThrustAIVisitor, [], false))]).

jmethod('JcThrustAIVisitor', i, jinit_JcThrustAIVisitor, [],
    [nop,
        do(nv(this, 'JcVisitor', jinit_JcVisitor, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_TRUE), fld(scall('JcBooleanFactory', jm_getInstance, []), f_TRUE))]).

    
jmethod('JcThrustAIVisitor', i, jm_visit, [l_anyType],
    [nop,
        try([
            local(l_basicAI, l_anyType),
            do(send(l_basicAI, jm_processKeyAI, [sf('JcCanvas', 'UP')]))], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_VISIT), l_e]))])], none),
        ret(fld(this, f_TRUE))]).

