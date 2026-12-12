% Generated Code Do Not Modify

jclass('JcSmallBasicColorCacheFactory', 'JObject', [], [f_SIZE = 0, f_INDEX_TO_COLOR = null, f_BASIC_COLOR_ARRAY = null, f_colorIndex = 0], ['instance' = null], 'org.allbinary.graphics.color', class).

jmethod('JcSmallBasicColorCacheFactory', s, jclinit, [],
    [nop,
        set(sf('JcSmallBasicColorCacheFactory', 'instance'), new('JcSmallBasicColorCacheFactory', []))]).

    
jmethod('JcSmallBasicColorCacheFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcSmallBasicColorCacheFactory', 'instance'))]).

    
jmethod('JcSmallBasicColorCacheFactory', s, jnew, [],
    [ret(alloc('JcSmallBasicColorCacheFactory', jinit_JcSmallBasicColorCacheFactory, [], false))]).

jmethod('JcSmallBasicColorCacheFactory', i, jinit_JcSmallBasicColorCacheFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_SIZE), 255),
        set(fld(this, f_INDEX_TO_COLOR), newarr([fld(this, f_SIZE)], 0)),
        set(fld(this, f_BASIC_COLOR_ARRAY), newarr([fld(this, f_SIZE)], null)),
        set(fld(this, f_colorIndex), 0)]).

    
jmethod('JcSmallBasicColorCacheFactory', i, jm_add, [l_basicDefaultColor],
    [nop,
        set(idx(fld(this, f_BASIC_COLOR_ARRAY), fld(this, f_colorIndex)), l_basicDefaultColor),
        set(idx(fld(this, f_INDEX_TO_COLOR), fld(this, f_colorIndex)), send(l_basicDefaultColor, jm_intValue, [])),
        do(pre(fld(this, f_colorIndex), i, 1))]).

    
jmethod('JcSmallBasicColorCacheFactory', i, jm_getAndOrCreate, [l_colorAsInt],
    [nop,
        local(l_basicColor, null),
        for([local(l_index, 0)], cmp(lt, l_index, fld(this, f_SIZE)), [do(pre(l_index, i, 1))], [
            if(eq(idx(fld(this, f_INDEX_TO_COLOR), l_index), l_colorAsInt), [
                ret(idx(fld(this, f_BASIC_COLOR_ARRAY), l_index))], [])]),
        local(l_ALPHA_MASK, conv(i, 0xFF000000)),
        set(l_basicColor, send(scall('JcBasicColorFactory', jm_getInstance, []), jm_createInstanceAN, [bin(i, and, l_colorAsInt, l_ALPHA_MASK), bin(i, and, l_colorAsInt, conv(i, 0x00FFFFFF)), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)])),
        do(send(this, jm_add, [l_basicColor])),
        ret(l_basicColor)]).

