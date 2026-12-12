% Generated Code Do Not Modify

jclass('JcDomData', 'JObject', [], [], ['ID' = null, 'CHILD' = null, 'NAME' = null, 'VALUE' = null, 'INDEX' = null], 'org.allbinary.data.tree.dom', class).

jmethod('JcDomData', s, jclinit, [],
    [nop,
        set(sf('JcDomData', 'ID'), "id"),
        set(sf('JcDomData', 'CHILD'), "child"),
        set(sf('JcDomData', 'NAME'), "name"),
        set(sf('JcDomData', 'VALUE'), "value"),
        set(sf('JcDomData', 'INDEX'), "index")]).

    
jmethod('JcDomData', s, jnew, [],
    [ret(alloc('JcDomData', jinit_JcDomData, [], false))]).

jmethod('JcDomData', i, jinit_JcDomData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

