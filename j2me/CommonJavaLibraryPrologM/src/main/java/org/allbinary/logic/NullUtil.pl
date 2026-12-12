% Generated Code Do Not Modify

jclass('JcNullUtil', 'JObject', [], [f_NULL_OBJECT = null, f_NULL_CLASS = null, f_NULL_OBJECT_ARRAY = null, f_NULL_CHAR_ARRAY = null, f_NULL_BYTE_ARRAY = null, f_NULL_SHORT_ARRAY_ARRAY = null, f_NULL_INT_ARRAY = null, f_NULL_INT_ARRAY_ARRAY = null, f_NULL_INT_ARRAY_ARRAY_ARRAY = null, f_NULL_FLOAT_ARRAY = null], ['instance' = null], 'org.allbinary.logic', class).

jmethod('JcNullUtil', s, jclinit, [],
    [nop,
        set(sf('JcNullUtil', 'instance'), new('JcNullUtil', []))]).

jmethod('JcNullUtil', s, jnew, [],
    [ret(alloc('JcNullUtil', jinit_JcNullUtil, [], false))]).

jmethod('JcNullUtil', i, jinit_JcNullUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_NULL_OBJECT), new('JObject', [])),
        set(fld(this, f_NULL_CLASS), send(fld(this, f_NULL_OBJECT), jm_getClass, [])),
        set(fld(this, f_NULL_OBJECT_ARRAY), newarr([0], null)),
        set(fld(this, f_NULL_CHAR_ARRAY), newarr([0], 0)),
        set(fld(this, f_NULL_BYTE_ARRAY), newarr([0], 0)),
        set(fld(this, f_NULL_SHORT_ARRAY_ARRAY), newarr([0, 0], 0)),
        set(fld(this, f_NULL_INT_ARRAY), newarr([0], 0)),
        set(fld(this, f_NULL_INT_ARRAY_ARRAY), newarr([0, 0], 0)),
        set(fld(this, f_NULL_INT_ARRAY_ARRAY_ARRAY), newarr([0, 0, 0], 0)),
        set(fld(this, f_NULL_FLOAT_ARRAY), newarr([0], 0.0))]).

    
jmethod('JcNullUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcNullUtil', 'instance'))]).

