% Generated Code Do Not Modify

jclass('JcViewEditorWebStoreAdminUser', 'JcUser', [], [], [], 'org.allbinary.business.user.modules.admin.store.web.view.editor', class).

jmethod('JcViewEditorWebStoreAdminUser', s, jclinit, [],
    [nop,
        do(scall('JcUser', jclinit, []))]).

    
jmethod('JcViewEditorWebStoreAdminUser', s, jnew, [],
    [ret(alloc('JcViewEditorWebStoreAdminUser', jinit_JcViewEditorWebStoreAdminUser, [], false))]).

jmethod('JcViewEditorWebStoreAdminUser', i, jinit_JcViewEditorWebStoreAdminUser, [],
    [nop,
        do(nv(this, 'JcUser', jinit_JcUser, []))]).

    
jmethod('JcViewEditorWebStoreAdminUser', s, jnew, [l_userHashMap],
    [ret(alloc('JcViewEditorWebStoreAdminUser', jinit_JcViewEditorWebStoreAdminUser, [l_userHashMap], false))]).

jmethod('JcViewEditorWebStoreAdminUser', i, jinit_JcViewEditorWebStoreAdminUser, [l_userHashMap],
    [nop,
        do(nv(this, 'JcUser', jinit_JcUser, [l_userHashMap]))]).

    
jmethod('JcViewEditorWebStoreAdminUser', i, jm_validateSession, [l_weblisketSession],
    [nop,
        do(sup(this, 'JcUser', jm_validateSession, [l_weblisketSession])),
        do(send(this, jm_updateSession, [l_weblisketSession]))]).

    
jmethod('JcViewEditorWebStoreAdminUser', i, jm_updateSession, [l_weblisketSession],
    [nop,
        do(send(l_weblisketSession, jm_setStoreName, [send(this, jm_getPermissions, [])]))]).

