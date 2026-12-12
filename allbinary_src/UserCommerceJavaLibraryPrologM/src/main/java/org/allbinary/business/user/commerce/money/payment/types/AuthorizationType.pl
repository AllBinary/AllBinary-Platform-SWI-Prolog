% Generated Code Do Not Modify

jclass('JcAuthorizationType', 'JObject', [], [f_name = null], [], 'org.allbinary.business.user.commerce.money.payment.types', class).

jmethod('JcAuthorizationType', s, jclinit, [],
    [nop]).

    
jmethod('JcAuthorizationType', s, jnew, [l_name],
    [ret(alloc('JcAuthorizationType', jinit_JcAuthorizationType, [l_name], false))]).

jmethod('JcAuthorizationType', i, jinit_JcAuthorizationType, [l_name],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_name), l_name)]).

    
jmethod('JcAuthorizationType', i, jm_toString, [],
    [nop,
        ret(fld(this, f_name))]).

