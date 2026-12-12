% Generated Code Do Not Modify

jclass('JcAndroidResources', 'JObject', [], [f_drawable = null, f_id = null, f_layout = null, f_raw = null, f_string = null], ['instance' = null], 'org.allbinary', class).

jmethod('JcAndroidResources', s, jclinit, [],
    [nop,
        set(sf('JcAndroidResources', 'instance'), new('JcAndroidResources', []))]).

jmethod('JcAndroidResources', s, jnew, [],
    [ret(alloc('JcAndroidResources', jinit_JcAndroidResources, [], false))]).

jmethod('JcAndroidResources', i, jinit_JcAndroidResources, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_drawable), newouter(this, 'JcR_drawable', [])),
        set(fld(this, f_id), newouter(this, 'JcR_id', [])),
        set(fld(this, f_layout), newouter(this, 'JcR_layout', [])),
        set(fld(this, f_raw), newouter(this, 'JcR_raw', [])),
        set(fld(this, f_string), newouter(this, 'JcR_string', []))]).

    
jmethod('JcAndroidResources', s, jm_getInstance, [],
    [nop,
        ret(sf('JcAndroidResources', 'instance'))]).

