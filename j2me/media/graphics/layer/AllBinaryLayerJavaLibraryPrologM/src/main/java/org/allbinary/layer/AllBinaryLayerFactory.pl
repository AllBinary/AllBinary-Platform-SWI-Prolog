% Generated Code Do Not Modify

jclass('JcAllBinaryLayerFactory', 'JObject', ['JcAllBinaryLayerFactoryInterface'], [f_rectangle = null], [], 'org.allbinary.layer', class).

jmethod('JcAllBinaryLayerFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcAllBinaryLayerFactory', s, jnew, [l_rectangle],
    [ret(alloc('JcAllBinaryLayerFactory', jinit_JcAllBinaryLayerFactory, [l_rectangle], false))]).

jmethod('JcAllBinaryLayerFactory', i, jinit_JcAllBinaryLayerFactory, [l_rectangle],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_rectangle), l_rectangle)]).

    
jmethod('JcAllBinaryLayerFactory', i, jm_getInstance, [],
    [nop,
        ret(new('JcAllBinaryLayer', [fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), fld(this, f_rectangle), scall('JcViewPosition', jm_getInstanceD, [])]))]).

