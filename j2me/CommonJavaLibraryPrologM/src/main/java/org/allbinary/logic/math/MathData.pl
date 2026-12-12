% Generated Code Do Not Modify

jclass('JcMathData', 'JObject', [], [f_EQUALS = null, f_PLUS = null, f_GREATER_THAN = null, f_MINUS = null, f_DIVIDE = null, f_MULTIPLY = null], ['instance' = null], 'org.allbinary.logic.math', class).

jmethod('JcMathData', s, jclinit, [],
    [nop,
        set(sf('JcMathData', 'instance'), new('JcMathData', []))]).

    
jmethod('JcMathData', s, jm_getInstance, [],
    [nop,
        ret(sf('JcMathData', 'instance'))]).

    
jmethod('JcMathData', s, jnew, [],
    [ret(alloc('JcMathData', jinit_JcMathData, [], false))]).

jmethod('JcMathData', i, jinit_JcMathData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_PLUS), "+"),
        set(fld(this, f_GREATER_THAN), ">"),
        local(l_commonSeps, scall('JcCommonSeps', jm_getInstance, [])),
        set(fld(this, f_EQUALS), fld(l_commonSeps, f_EQUALS)),
        set(fld(this, f_MINUS), fld(l_commonSeps, f_DASH)),
        set(fld(this, f_DIVIDE), fld(l_commonSeps, f_FORWARD_SLASH)),
        set(fld(this, f_MULTIPLY), fld(scall('JcCommonPhoneStrings', jm_getInstance, []), f_STAR))]).

