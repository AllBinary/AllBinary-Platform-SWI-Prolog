% Generated Code Do Not Modify

jclass('JcAffiliateUser', 'JcUser', [], [f_affiliateSales = null], [], 'org.allbinary.business.user.modules.customer.affiliate', class).

jmethod('JcAffiliateUser', s, jclinit, [],
    [nop,
        do(scall('JcUser', jclinit, []))]).

    
jmethod('JcAffiliateUser', s, jnew, [],
    [ret(alloc('JcAffiliateUser', jinit_JcAffiliateUser, [], false))]).

jmethod('JcAffiliateUser', i, jinit_JcAffiliateUser, [],
    [nop,
        do(nv(this, 'JcUser', jinit_JcUser, [])),
        set(fld(this, f_affiliateSales), new('JcAffiliateSales', []))]).

    
jmethod('JcAffiliateUser', s, jnew, [l_userHashMap],
    [ret(alloc('JcAffiliateUser', jinit_JcAffiliateUser, [l_userHashMap], false))]).

jmethod('JcAffiliateUser', i, jinit_JcAffiliateUser, [l_userHashMap],
    [nop,
        do(nv(this, 'JcUser', jinit_JcUser, [l_userHashMap])),
        set(fld(this, f_affiliateSales), new('JcAffiliateSales', []))]).

    
jmethod('JcAffiliateUser', i, jm_validateSession, [l_weblisketSession],
    [nop,
        do(sup(this, 'JcUser', jm_validateSession, [l_weblisketSession])),
        do(send(this, jm_updateSession, [l_weblisketSession]))]).

    
jmethod('JcAffiliateUser', i, jm_updateSession, [l_weblisketSession],
    [nop,
        do(send(l_weblisketSession, jm_setStoreName, [send(this, jm_getPermissions, [])]))]).

    
jmethod('JcAffiliateUser', i, jm_isSessionValid, [],
    [nop,
        ret(send(fld(this, f_affiliateSales), jm_isValid, []))]).

