% Generated Code Do Not Modify

jclass('JcStoreRoleFactory', 'JObject', [], [f_roles = null, f_subscriberRoles = null, f_wholesaleRoles = null], ['instance' = null], 'org.allbinary.business.user.role', class).

jmethod('JcStoreRoleFactory', s, jclinit, [],
    [nop,
        set(sf('JcStoreRoleFactory', 'instance'), new('JcStoreRoleFactory', []))]).

    
jmethod('JcStoreRoleFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcStoreRoleFactory', 'instance'))]).

    
jmethod('JcStoreRoleFactory', s, jnew, [],
    [ret(alloc('JcStoreRoleFactory', jinit_JcStoreRoleFactory, [], false))]).

jmethod('JcStoreRoleFactory', i, jinit_JcStoreRoleFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_roles), new('JcBasicArrayListD', [])),
        set(fld(this, f_subscriberRoles), new('JcBasicArrayListD', [])),
        set(fld(this, f_wholesaleRoles), new('JcBasicArrayListD', [])),
        local(l_basicUserRoleFactory, scall('JcBasicUserRoleFactory', jm_getInstance, [])),
        do(send(fld(this, f_roles), jm_add, [fld(l_basicUserRoleFactory, f_CUSTOMER)])),
        do(send(fld(this, f_roles), jm_add, [fld(l_basicUserRoleFactory, f_SUBSCRIBERCUSTOMER)])),
        do(send(fld(this, f_roles), jm_add, [fld(l_basicUserRoleFactory, f_WHOLESALECUSTOMER)])),
        do(send(fld(this, f_subscriberRoles), jm_add, [fld(l_basicUserRoleFactory, f_SUBSCRIBERCUSTOMER)])),
        do(send(fld(this, f_wholesaleRoles), jm_add, [fld(l_basicUserRoleFactory, f_WHOLESALECUSTOMER)]))]).

    
jmethod('JcStoreRoleFactory', i, jm_getRoles, [],
    [nop,
        ret(fld(this, f_roles))]).

    
jmethod('JcStoreRoleFactory', i, jm_getSubscriberRoles, [],
    [nop,
        ret(fld(this, f_subscriberRoles))]).

    
jmethod('JcStoreRoleFactory', i, jm_getWholesaleRoles, [],
    [nop,
        ret(fld(this, f_wholesaleRoles))]).

