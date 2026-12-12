% Generated Code Do Not Modify

jclass('JcWorkflowEditorWebStoreAdminUserFactory', 'JObject', ['JcUserFactoryInterface'], [], [], 'org.allbinary.business.user.modules.admin.store.web.workflow.editor', class).

jmethod('JcWorkflowEditorWebStoreAdminUserFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcWorkflowEditorWebStoreAdminUserFactory', s, jnew, [],
    [ret(alloc('JcWorkflowEditorWebStoreAdminUserFactory', jinit_JcWorkflowEditorWebStoreAdminUserFactory, [], false))]).

jmethod('JcWorkflowEditorWebStoreAdminUserFactory', i, jinit_JcWorkflowEditorWebStoreAdminUserFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcWorkflowEditorWebStoreAdminUserFactory', i, jm_getInstance, [],
    [nop,
        ret(new('JcWorkflowEditorWebStoreAdminUser', []))]).

    
jmethod('JcWorkflowEditorWebStoreAdminUserFactory', i, jm_getInstance, [l_hashMap],
    [nop,
        ret(new('JcWorkflowEditorWebStoreAdminUser', [l_hashMap]))]).

