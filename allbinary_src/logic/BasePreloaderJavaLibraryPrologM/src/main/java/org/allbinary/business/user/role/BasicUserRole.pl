% Generated Code Do Not Modify

jclass('JcBasicUserRole', 'JObject', ['JcSerializable'], [f_m_int_RoleId = 0, f_role = null, f_displayValue = null, f_sessionTimeout = 0, f_sessionInactivityTimeout = 0], [], 'org.allbinary.business.user.role', class).

jmethod('JcBasicUserRole', s, jclinit, [],
    [nop]).

    
jmethod('JcBasicUserRole', s, jnew, [l_aRole, l_a_int_RoleId, l_aSessionTimeout, l_aSessionInactivityTimeout],
    [ret(alloc('JcBasicUserRole', jinit_JcBasicUserRole, [l_aRole, l_a_int_RoleId, l_aSessionTimeout, l_aSessionInactivityTimeout], false))]).

jmethod('JcBasicUserRole', i, jinit_JcBasicUserRole, [l_aRole, l_a_int_RoleId, l_aSessionTimeout, l_aSessionInactivityTimeout],
    [nop,
        do(nv(this, 'JcBasicUserRole', jinit_JcBasicUserRole, [l_aRole, l_aRole, l_a_int_RoleId, l_aSessionTimeout, l_aSessionInactivityTimeout]))]).

    
jmethod('JcBasicUserRole', s, jnew, [l_aRole, l_aDisplayValue, l_a_int_RoleId, l_aSessionTimeout, l_aSessionInactivityTimeout],
    [ret(alloc('JcBasicUserRole', jinit_JcBasicUserRole, [l_aRole, l_aDisplayValue, l_a_int_RoleId, l_aSessionTimeout, l_aSessionInactivityTimeout], false))]).

jmethod('JcBasicUserRole', i, jinit_JcBasicUserRole, [l_aRole, l_aDisplayValue, l_a_int_RoleId, l_aSessionTimeout, l_aSessionInactivityTimeout],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_m_int_RoleId), l_a_int_RoleId),
        set(fld(this, f_role), l_aRole),
        set(fld(this, f_displayValue), l_aDisplayValue),
        set(fld(this, f_sessionTimeout), l_aSessionTimeout),
        set(fld(this, f_sessionInactivityTimeout), l_aSessionInactivityTimeout),
        do(send(fld(scall('JcBasicUserRoles', jm_getInstance, []), f_roleVector), jm_add, [this]))]).

    
jmethod('JcBasicUserRole', i, jm_getRoleId, [],
    [nop,
        ret(fld(this, f_m_int_RoleId))]).

    
jmethod('JcBasicUserRole', i, jm_getRole, [],
    [nop,
        ret(fld(this, f_role))]).

    
jmethod('JcBasicUserRole', i, jm_getSessionTimeout, [],
    [nop,
        ret(fld(this, f_sessionTimeout))]).

    
jmethod('JcBasicUserRole', i, jm_getSessionInactivityTimeout, [],
    [nop,
        ret(fld(this, f_sessionInactivityTimeout))]).

    
jmethod('JcBasicUserRole', i, jm_equals, [l_basicUserRole],
    [nop,
        if(eq(send(this, jm_getRoleId, []), send(l_basicUserRole, jm_getRoleId, [])), [
            ret(true)], []),
        ret(false)]).

    
jmethod('JcBasicUserRole', i, jm_toString, [],
    [nop,
        ret(send(this, jm_getRole, []))]).

