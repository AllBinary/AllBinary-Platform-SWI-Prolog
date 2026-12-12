% Generated Code Do Not Modify

jclass('JcPlatformAssetManager', 'JObject', [], [], ['instance' = null], 'org.allbinary.logic.system', class).

jmethod('JcPlatformAssetManager', s, jclinit, [],
    [nop,
        set(sf('JcPlatformAssetManager', 'instance'), new('JcPlatformAssetManager', []))]).

jmethod('JcPlatformAssetManager', s, jnew, [],
    [ret(alloc('JcPlatformAssetManager', jinit_JcPlatformAssetManager, [], false))]).

jmethod('JcPlatformAssetManager', i, jinit_JcPlatformAssetManager, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcPlatformAssetManager', s, jm_getInstance, [],
    [nop,
        ret(sf('JcPlatformAssetManager', 'instance'))]).

    
jmethod('JcPlatformAssetManager', i, jm_getResourceAsStream, [l_resource],
    [nop,
        local(l_resourceUtil, scall('JcResourceUtil', jm_getInstance, [])),
        local(l_inputStream, send(l_resourceUtil, jm_getResourceAsStream, [l_resource])),
        ret(l_inputStream)]).

