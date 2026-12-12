% Generated Code Do Not Modify

jclass('JcBouncyCastleProvider', 'JcProvider', [], [], ['info' = null, 'PROVIDER_NAME' = null], 'org.bouncycastle.jce.provider', class).

jmethod('JcBouncyCastleProvider', s, jclinit, [],
    [nop,
        do(scall('JcProvider', jclinit, [])),
        set(sf('JcBouncyCastleProvider', 'info'), "BouncyCastle Security Provider v1.41"),
        set(sf('JcBouncyCastleProvider', 'PROVIDER_NAME'), "BC")]).

    
jmethod('JcBouncyCastleProvider', s, jnew, [],
    [ret(alloc('JcBouncyCastleProvider', jinit_JcBouncyCastleProvider, [], false))]).

jmethod('JcBouncyCastleProvider', i, jinit_JcBouncyCastleProvider, [],
    [nop,
        do(nv(this, 'JcProvider', jinit_JcProvider, [sf('JcBouncyCastleProvider', 'PROVIDER_NAME'), 1.41, sf('JcBouncyCastleProvider', 'info')]))]).

    
jmethod('JcBouncyCastleProvider', i, jm_setParameter, [l_parameterName, l_parameter],
    [nop]).

