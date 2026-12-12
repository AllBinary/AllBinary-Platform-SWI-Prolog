% Generated Code Do Not Modify

jclass('JcWorkflowEditorWebStoreAdminUser', 'JcUser', [], [], [], 'org.allbinary.business.user.modules.admin.store.web.workflow.editor', class).

jmethod('JcWorkflowEditorWebStoreAdminUser', s, jclinit, [],
    [nop,
        do(scall('JcUser', jclinit, []))]).

    
jmethod('JcWorkflowEditorWebStoreAdminUser', s, jnew, [],
    [ret(alloc('JcWorkflowEditorWebStoreAdminUser', jinit_JcWorkflowEditorWebStoreAdminUser, [], false))]).

jmethod('JcWorkflowEditorWebStoreAdminUser', i, jinit_JcWorkflowEditorWebStoreAdminUser, [],
    [nop,
        do(nv(this, 'JcUser', jinit_JcUser, []))]).

    
jmethod('JcWorkflowEditorWebStoreAdminUser', s, jnew, [l_userHashMap],
    [ret(alloc('JcWorkflowEditorWebStoreAdminUser', jinit_JcWorkflowEditorWebStoreAdminUser, [l_userHashMap], false))]).

jmethod('JcWorkflowEditorWebStoreAdminUser', i, jinit_JcWorkflowEditorWebStoreAdminUser, [l_userHashMap],
    [nop,
        do(nv(this, 'JcUser', jinit_JcUser, [l_userHashMap]))]).

    
jmethod('JcWorkflowEditorWebStoreAdminUser', i, jm_validateSession, [l_weblisketSession],
    [nop,
        do(sup(this, 'JcUser', jm_validateSession, [l_weblisketSession])),
        do(send(this, jm_updateSession, [l_weblisketSession]))]).

    
jmethod('JcWorkflowEditorWebStoreAdminUser', i, jm_updateSession, [l_weblisketSession],
    [nop,
        do(send(l_weblisketSession, jm_setStoreName, [send(this, jm_getPermissions, [])]))]).

