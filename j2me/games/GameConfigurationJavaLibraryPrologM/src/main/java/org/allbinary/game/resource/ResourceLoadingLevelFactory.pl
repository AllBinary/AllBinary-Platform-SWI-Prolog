% Generated Code Do Not Modify

jclass('JcResourceLoadingLevelFactory', 'JObject', [], [f_LOAD_EARLY = null, f_LOAD_TOUCH = null, f_LOAD_GAME = null, f_LEVEL = null, f_MAX_LEVEL = null, f_LOAD_ALL = null, f_RESOURCE_LOADING_LEVEL_ARRAY = null], ['instance' = null], 'org.allbinary.game.resource', class).

jmethod('JcResourceLoadingLevelFactory', s, jclinit, [],
    [nop,
        set(sf('JcResourceLoadingLevelFactory', 'instance'), new('JcResourceLoadingLevelFactory', []))]).

jmethod('JcResourceLoadingLevelFactory', s, jnew, [],
    [ret(alloc('JcResourceLoadingLevelFactory', jinit_JcResourceLoadingLevelFactory, [], false))]).

jmethod('JcResourceLoadingLevelFactory', i, jinit_JcResourceLoadingLevelFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_LOAD_EARLY), new('JcResourceLoadingLevel', ["Load Early", sf('JcInteger', 'MAX_VALUE')])),
        set(fld(this, f_LOAD_TOUCH), new('JcResourceLoadingLevel', ["Load Touch", bin(i, sub, sf('JcInteger', 'MAX_VALUE'), 1)])),
        set(fld(this, f_LOAD_GAME), new('JcResourceLoadingLevel', ["Load Game", bin(i, sub, sf('JcInteger', 'MAX_VALUE'), 2)])),
        set(fld(this, f_LEVEL), new('JcResourceLoadingLevel', ["Level", bin(i, sub, sf('JcInteger', 'MAX_VALUE'), 99)])),
        set(fld(this, f_MAX_LEVEL), new('JcResourceLoadingLevel', ["Max Level", bin(i, sub, sf('JcInteger', 'MAX_VALUE'), 100)])),
        set(fld(this, f_LOAD_ALL), new('JcResourceLoadingLevel', ["Load All", neg(i, 1)])),
        set(fld(this, f_RESOURCE_LOADING_LEVEL_ARRAY), arr([fld(this, f_LOAD_ALL), fld(this, f_MAX_LEVEL), fld(this, f_LEVEL), fld(this, f_LOAD_GAME), fld(this, f_LOAD_TOUCH), fld(this, f_LOAD_EARLY)]))]).

    
jmethod('JcResourceLoadingLevelFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcResourceLoadingLevelFactory', 'instance'))]).

    
jmethod('JcResourceLoadingLevelFactory', i, jm_getLevelString, [l_level],
    [nop,
        for([local(l_index, 0)], cmp(lt, l_index, alen(fld(this, f_RESOURCE_LOADING_LEVEL_ARRAY))), [do(pre(l_index, i, 1))], [
            if(eq(l_level, send(idx(fld(this, f_RESOURCE_LOADING_LEVEL_ARRAY), l_index), jm_getLevel, [])), [
                ret(send(idx(fld(this, f_RESOURCE_LOADING_LEVEL_ARRAY), l_index), jm_getName, []))], [])]),
        ret(str(l_level))]).

