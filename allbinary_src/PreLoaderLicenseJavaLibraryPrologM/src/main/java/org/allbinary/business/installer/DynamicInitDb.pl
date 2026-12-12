% Generated Code Do Not Modify

jclass('JcDynamicInitDb', 'JcInitDb', [], [], [], 'org.allbinary.business.installer', class).

jmethod('JcDynamicInitDb', s, jclinit, [],
    [nop,
        do(scall('JcInitDb', jclinit, []))]).

    
jmethod('JcDynamicInitDb', s, jnew, [l_abeClientInformation],
    [ret(alloc('JcDynamicInitDb', jinit_JcDynamicInitDb, [l_abeClientInformation], false))]).

jmethod('JcDynamicInitDb', i, jinit_JcDynamicInitDb, [l_abeClientInformation],
    [nop,
        do(nv(this, 'JcInitDb', jinit_JcInitDb, [])),
        do(send(this, jm_setHelper, [scall('JcInitDbHelperFactory', jm_getInstance, [l_abeClientInformation])]))]).

    
jmethod('JcDynamicInitDb', s, jnew, [l_abeClientInformation, l_databaseConnectionInfoInterface],
    [ret(alloc('JcDynamicInitDb', jinit_JcDynamicInitDb, [l_abeClientInformation, l_databaseConnectionInfoInterface], false))]).

jmethod('JcDynamicInitDb', i, jinit_JcDynamicInitDb, [l_abeClientInformation, l_databaseConnectionInfoInterface],
    [nop,
        do(nv(this, 'JcInitDb', jinit_JcInitDb, [])),
        do(send(this, jm_setHelper, [scall('JcInitDbHelperFactory', jm_getInstance, [l_abeClientInformation, l_databaseConnectionInfoInterface])]))]).

