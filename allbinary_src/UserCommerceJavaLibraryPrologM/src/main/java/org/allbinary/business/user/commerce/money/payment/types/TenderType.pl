% Generated Code Do Not Modify

jclass('JcTenderType', 'JObject', [], [f_name = null], [], 'org.allbinary.business.user.commerce.money.payment.types', class).

jmethod('JcTenderType', s, jclinit, [],
    [nop]).

    
jmethod('JcTenderType', s, jnew, [l_name],
    [ret(alloc('JcTenderType', jinit_JcTenderType, [l_name], false))]).

jmethod('JcTenderType', i, jinit_JcTenderType, [l_name],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_name), l_name)]).

    
jmethod('JcTenderType', i, jm_isEqual, [l_tenderType],
    [nop,
        if(eq(send(send(this, jm_toString, []), jm_compareTo, [send(l_tenderType, jm_toString, [])]), 0), [
            ret(true)], [
            ret(false)])]).

    
jmethod('JcTenderType', i, jm_toString, [],
    [nop,
        ret(fld(this, f_name))]).

