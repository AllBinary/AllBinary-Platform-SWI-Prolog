% Generated Code Do Not Modify

jclass('JcUserRole', 'JObject', ['JcSerializable'], [f_basicUserRole = null, f_userFactoryInterface = null], [], 'org.allbinary.business.user.role', class).

jmethod('JcUserRole', s, jclinit, [],
    [nop]).

    
jmethod('JcUserRole', s, jnew, [l_aBasicUserRole, l_aUserFactoryInterface],
    [ret(alloc('JcUserRole', jinit_JcUserRole, [l_aBasicUserRole, l_aUserFactoryInterface], false))]).

jmethod('JcUserRole', i, jinit_JcUserRole, [l_aBasicUserRole, l_aUserFactoryInterface],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_basicUserRole), l_aBasicUserRole),
        set(fld(this, f_userFactoryInterface), l_aUserFactoryInterface)]).

    
jmethod('JcUserRole', i, jm_toString, [],
    [nop,
        ret(send(fld(this, f_basicUserRole), jm_toString, []))]).

    
jmethod('JcUserRole', i, jm_getBasicUserRole, [],
    [nop,
        ret(fld(this, f_basicUserRole))]).

    
jmethod('JcUserRole', i, jm_getUserFactory, [],
    [nop,
        ret(fld(this, f_userFactoryInterface))]).

    
jmethod('JcUserRole', i, jm_getSessionTimeout, [],
    [nop,
        ret(send(fld(this, f_basicUserRole), jm_getSessionTimeout, []))]).

    
jmethod('JcUserRole', i, jm_getSessionInactivityTimeout, [],
    [nop,
        ret(send(fld(this, f_basicUserRole), jm_getSessionInactivityTimeout, []))]).

