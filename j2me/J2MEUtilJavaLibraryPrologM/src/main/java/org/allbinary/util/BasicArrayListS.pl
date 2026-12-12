% Generated Code Do Not Modify

jclass('JcBasicArrayListS', 'JcBasicArrayList', [], [], [], 'org.allbinary.util', class).

jmethod('JcBasicArrayListS', s, jclinit, [],
    [nop,
        do(scall('JcBasicArrayList', jclinit, []))]).

    
jmethod('JcBasicArrayListS', s, jnew, [l_size],
    [ret(alloc('JcBasicArrayListS', jinit_JcBasicArrayListS, [l_size], false))]).

jmethod('JcBasicArrayListS', i, jinit_JcBasicArrayListS, [l_size],
    [nop,
        do(nv(this, 'JcBasicArrayList', jinit_JcBasicArrayList, [fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT_ARRAY)])),
        if(cmp(lt, l_size, 0), [
            throw(new('JcIllegalArgumentException', [send(send(send(new('JcStringMaker', []), jm_append, ["Init Size Exception: "]), jm_appendint, [l_size]), jm_toString, [])]))], []),
        set(fld(this, f_objectArray), newarr([l_size], null))]).

