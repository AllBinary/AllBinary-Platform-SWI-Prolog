% Generated Code Do Not Modify

jclass('JcDynamicObjectData', 'JObject', [], [], ['NAME' = null], 'org.allbinary.business', class).

jmethod('JcDynamicObjectData', s, jclinit, [],
    [nop,
        set(sf('JcDynamicObjectData', 'NAME'), "DYNAMICCOMPONENT_NAME")]).

    
jmethod('JcDynamicObjectData', s, jnew, [],
    [ret(alloc('JcDynamicObjectData', jinit_JcDynamicObjectData, [], false))]).

jmethod('JcDynamicObjectData', i, jinit_JcDynamicObjectData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

