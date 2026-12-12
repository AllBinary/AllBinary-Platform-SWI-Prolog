% Generated Code Do Not Modify

jclass('JcInputImageType', 'JObject', [], [f_name = null, f_index = 0], ['hashMap' = null, 'TYPE_VECTOR' = null, 'CAPTURE' = null, 'COMPARISON' = null, 'MOTION' = null], 'org.allbinary.input.media.image', class).

jmethod('JcInputImageType', s, jclinit, [],
    [nop,
        set(sf('JcInputImageType', 'hashMap'), send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        set(sf('JcInputImageType', 'TYPE_VECTOR'), new('JcBasicArrayListD', [])),
        set(sf('JcInputImageType', 'CAPTURE'), new('JcInputImageType', ["Capture", 0])),
        set(sf('JcInputImageType', 'COMPARISON'), new('JcInputImageType', ["Comparison", 1])),
        set(sf('JcInputImageType', 'MOTION'), new('JcInputImageType', ["Motion", 2]))]).

    
jmethod('JcInputImageType', s, jnew, [l_name, l_index],
    [ret(alloc('JcInputImageType', jinit_JcInputImageType, [l_name, l_index], false))]).

jmethod('JcInputImageType', i, jinit_JcInputImageType, [l_name, l_index],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_name), l_name),
        set(fld(this, f_index), l_index),
        do(send(sf('JcInputImageType', 'TYPE_VECTOR'), jm_add, [this])),
        do(send(sf('JcInputImageType', 'hashMap'), jm_put, [send(this, jm_getName, []), this]))]).

    
jmethod('JcInputImageType', i, jm_toString, [],
    [nop,
        ret(cat(str("ImageType: "), str(send(this, jm_getName, []))))]).

    
jmethod('JcInputImageType', i, jm_getName, [],
    [nop,
        ret(fld(this, f_name))]).

    
jmethod('JcInputImageType', s, jm_getInstance, [l_imageTypeString],
    [nop,
        ret(send(sf('JcInputImageType', 'hashMap'), jm_get, [l_imageTypeString]))]).

    
jmethod('JcInputImageType', s, jm_getAllAsVector, [],
    [nop,
        ret(sf('JcInputImageType', 'TYPE_VECTOR'))]).

    
jmethod('JcInputImageType', i, jm_getIndex, [],
    [nop,
        ret(fld(this, f_index))]).

