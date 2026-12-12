% Generated Code Do Not Modify

jclass('JcAdminConfigurationTag', 'JcTableTag', [], [], [], 'admin.tags', class).

jmethod('JcAdminConfigurationTag', s, jclinit, [],
    [nop,
        do(scall('JcTableTag', jclinit, []))]).

    
jmethod('JcAdminConfigurationTag', s, jnew, [],
    [ret(alloc('JcAdminConfigurationTag', jinit_JcAdminConfigurationTag, [], false))]).

jmethod('JcAdminConfigurationTag', i, jinit_JcAdminConfigurationTag, [],
    [nop,
        do(nv(this, 'JcTableTag', jinit_JcTableTag, [])),
        do(send(this, jm_setTagHelperFactory, [new('JcAdminConfigurationHelperFactory', [])])),
        do(send(this, jm_setTagRequestHelperFactory, [new('JcAdminConfigurationRequestHelperFactory', [])]))]).

