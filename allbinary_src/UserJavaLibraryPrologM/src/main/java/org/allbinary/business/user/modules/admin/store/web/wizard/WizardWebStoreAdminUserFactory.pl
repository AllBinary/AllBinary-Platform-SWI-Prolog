% Generated Code Do Not Modify

jclass('JcWizardWebStoreAdminUserFactory', 'JObject', ['JcUserFactoryInterface'], [], [], 'org.allbinary.business.user.modules.admin.store.web.wizard', class).

jmethod('JcWizardWebStoreAdminUserFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcWizardWebStoreAdminUserFactory', s, jnew, [],
    [ret(alloc('JcWizardWebStoreAdminUserFactory', jinit_JcWizardWebStoreAdminUserFactory, [], false))]).

jmethod('JcWizardWebStoreAdminUserFactory', i, jinit_JcWizardWebStoreAdminUserFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcWizardWebStoreAdminUserFactory', i, jm_getInstance, [],
    [nop,
        ret(new('JcWizardWebStoreAdminUser', []))]).

    
jmethod('JcWizardWebStoreAdminUserFactory', i, jm_getInstance, [l_hashMap],
    [nop,
        ret(new('JcWizardWebStoreAdminUser', [l_hashMap]))]).

