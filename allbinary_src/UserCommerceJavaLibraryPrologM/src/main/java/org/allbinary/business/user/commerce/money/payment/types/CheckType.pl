% Generated Code Do Not Modify

jclass('JcCheckType', 'JObject', [], [f_types = null], [], 'org.allbinary.business.user.commerce.money.payment.types', class).

jmethod('JcCheckType', s, jclinit, [],
    [nop]).

    
jmethod('JcCheckType', s, jnew, [],
    [ret(alloc('JcCheckType', jinit_JcCheckType, [], false))]).

jmethod('JcCheckType', i, jinit_JcCheckType, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_types), arr(["Check", "Money Order", "Cashiers Check"]))]).

