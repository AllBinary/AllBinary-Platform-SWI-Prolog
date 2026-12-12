% Generated Code Do Not Modify

jclass('JcNullParcelable', 'JObject', ['JcParcelable'], [], ['NULL_PARCELABLE' = null], 'org.allbinary.android', class).

jmethod('JcNullParcelable', s, jclinit, [],
    [nop,
        set(sf('JcNullParcelable', 'NULL_PARCELABLE'), new('JcNullParcelable', []))]).

jmethod('JcNullParcelable', s, jnew, [],
    [ret(alloc('JcNullParcelable', jinit_JcNullParcelable, [], false))]).

jmethod('JcNullParcelable', i, jinit_JcNullParcelable, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcNullParcelable', i, jm_describeContents, [],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcNullParcelable', i, jm_writeToParcel, [l_dest, l_flags],
    [nop]).

