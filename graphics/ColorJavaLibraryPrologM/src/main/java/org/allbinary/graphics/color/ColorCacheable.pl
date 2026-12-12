% Generated Code Do Not Modify

jclass('JcColorCacheable', 'JObject', ['JcCacheableInterface'], [f_key = null, f_color = null], [], 'org.allbinary.graphics.color', class).

jmethod('JcColorCacheable', s, jclinit, [],
    [nop]).

    
jmethod('JcColorCacheable', s, jnew, [l_key],
    [ret(alloc('JcColorCacheable', jinit_JcColorCacheable, [l_key], false))]).

jmethod('JcColorCacheable', i, jinit_JcColorCacheable, [l_key],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_key), l_key),
        set(fld(this, f_color), new('JcColor', [send(l_key, jm_intValue, [])]))]).

    
jmethod('JcColorCacheable', i, jm_getKey, [],
    [nop,
        ret(fld(this, f_key))]).

    
jmethod('JcColorCacheable', i, jm_getColor, [],
    [nop,
        ret(fld(this, f_color))]).

    
jmethod('JcColorCacheable', i, jm_setColor, [l_color],
    [nop,
        set(fld(this, f_color), l_color)]).

