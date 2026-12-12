% Generated Code Do Not Modify

jclass('JcWizardWebStoreAdminUser', 'JcUser', [], [], [], 'org.allbinary.business.user.modules.admin.store.web.wizard', class).

jmethod('JcWizardWebStoreAdminUser', s, jclinit, [],
    [nop,
        do(scall('JcUser', jclinit, []))]).

    
jmethod('JcWizardWebStoreAdminUser', s, jnew, [],
    [ret(alloc('JcWizardWebStoreAdminUser', jinit_JcWizardWebStoreAdminUser, [], false))]).

jmethod('JcWizardWebStoreAdminUser', i, jinit_JcWizardWebStoreAdminUser, [],
    [nop,
        do(nv(this, 'JcUser', jinit_JcUser, []))]).

    
jmethod('JcWizardWebStoreAdminUser', s, jnew, [l_userHashMap],
    [ret(alloc('JcWizardWebStoreAdminUser', jinit_JcWizardWebStoreAdminUser, [l_userHashMap], false))]).

jmethod('JcWizardWebStoreAdminUser', i, jinit_JcWizardWebStoreAdminUser, [l_userHashMap],
    [nop,
        do(nv(this, 'JcUser', jinit_JcUser, [l_userHashMap]))]).

    
jmethod('JcWizardWebStoreAdminUser', i, jm_validateSession, [l_weblisketSession],
    [nop,
        do(sup(this, 'JcUser', jm_validateSession, [l_weblisketSession])),
        do(send(this, jm_updateSession, [l_weblisketSession]))]).

    
jmethod('JcWizardWebStoreAdminUser', i, jm_updateSession, [l_weblisketSession],
    [nop,
        do(send(l_weblisketSession, jm_setStoreName, [send(this, jm_getPermissions, [])]))]).

