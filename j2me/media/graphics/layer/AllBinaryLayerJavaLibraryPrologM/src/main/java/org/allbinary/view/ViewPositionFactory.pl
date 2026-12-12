% Generated Code Do Not Modify

jclass('JcViewPositionFactory', 'JObject', ['JcViewPositionFactoryInterface'], [], [], 'org.allbinary.view', class).

jmethod('JcViewPositionFactory', s, jclinit, [],
    [nop]).

jmethod('JcViewPositionFactory', s, jnew, [],
    [ret(alloc('JcViewPositionFactory', jinit_JcViewPositionFactory, [], false))]).

jmethod('JcViewPositionFactory', i, jinit_JcViewPositionFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcViewPositionFactory', i, jm_getInstance, [],
    [nop,
        ret(scall('JcViewPosition', jm_getInstanceD, []))]).

