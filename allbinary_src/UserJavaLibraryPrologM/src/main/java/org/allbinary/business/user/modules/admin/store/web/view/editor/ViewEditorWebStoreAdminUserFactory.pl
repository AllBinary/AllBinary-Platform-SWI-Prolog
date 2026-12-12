% Generated Code Do Not Modify

jclass('JcViewEditorWebStoreAdminUserFactory', 'JObject', ['JcUserFactoryInterface'], [], [], 'org.allbinary.business.user.modules.admin.store.web.view.editor', class).

jmethod('JcViewEditorWebStoreAdminUserFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcViewEditorWebStoreAdminUserFactory', s, jnew, [],
    [ret(alloc('JcViewEditorWebStoreAdminUserFactory', jinit_JcViewEditorWebStoreAdminUserFactory, [], false))]).

jmethod('JcViewEditorWebStoreAdminUserFactory', i, jinit_JcViewEditorWebStoreAdminUserFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcViewEditorWebStoreAdminUserFactory', i, jm_getInstance, [],
    [nop,
        ret(new('JcViewEditorWebStoreAdminUser', []))]).

    
jmethod('JcViewEditorWebStoreAdminUserFactory', i, jm_getInstance, [l_hashMap],
    [nop,
        ret(new('JcViewEditorWebStoreAdminUser', [l_hashMap]))]).

