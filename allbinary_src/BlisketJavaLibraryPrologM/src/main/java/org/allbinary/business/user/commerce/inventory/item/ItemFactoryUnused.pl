% Generated Code Do Not Modify

jclass('JcItemFactoryUnused', 'JObject', [], [], [], 'org.allbinary.business.user.commerce.inventory.item', class).

jmethod('JcItemFactoryUnused', s, jclinit, [],
    [nop]).

    
jmethod('JcItemFactoryUnused', s, jnew, [],
    [ret(alloc('JcItemFactoryUnused', jinit_JcItemFactoryUnused, [], false))]).

jmethod('JcItemFactoryUnused', i, jinit_JcItemFactoryUnused, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcItemFactoryUnused', s, jm_getInstance, [l_hashMap],
    [ret(overload(static('JcItemFactoryUnused'), [jm_getInstance__1, jm_getInstance__2], [['L:JcHashMap'], ['L:JcHttpServletRequest']], [l_hashMap]))]).

jmethod('JcItemFactoryUnused', s, jm_getInstance__1, [l_hashMap],
    [nop,
        ret(new('JcItem', [l_hashMap]))]).

    
jmethod('JcItemFactoryUnused', s, jm_getInstance__2, [l_request],
    [nop,
        ret(new('JcItem', [send(new('JcRequestParams', [l_request]), jm_toHashMap, [])]))]).

