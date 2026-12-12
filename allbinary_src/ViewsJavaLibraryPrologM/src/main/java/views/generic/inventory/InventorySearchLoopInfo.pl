% Generated Code Do Not Modify

jclass('JcInventorySearchLoopInfo', 'JObject', [], [f_lastPage = 0, f_currentPage = 0, f_numberOfResultsOnCurrentPage = 0, f_numberOfResults = 0, f_CURRENT = null, f_NUM = null, f_LAST = null], [], 'views.generic.inventory', class).

jmethod('JcInventorySearchLoopInfo', s, jclinit, [],
    [nop]).

jmethod('JcInventorySearchLoopInfo', s, jnew, [],
    [ret(alloc('JcInventorySearchLoopInfo', jinit_JcInventorySearchLoopInfo, [], false))]).

jmethod('JcInventorySearchLoopInfo', i, jinit_JcInventorySearchLoopInfo, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_lastPage), neg(i, 1)),
        set(fld(this, f_currentPage), neg(i, 1)),
        set(fld(this, f_numberOfResultsOnCurrentPage), 0),
        set(fld(this, f_numberOfResults), 0),
        set(fld(this, f_CURRENT), "current: "),
        set(fld(this, f_NUM), " num: "),
        set(fld(this, f_LAST), " last: ")]).

    
jmethod('JcInventorySearchLoopInfo', i, jm_toString, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_CURRENT)])),
        do(send(l_stringBuffer, jm_appendint, [fld(this, f_currentPage)])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_NUM)])),
        do(send(l_stringBuffer, jm_appendint, [fld(this, f_numberOfResults)])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_LAST)])),
        do(send(l_stringBuffer, jm_appendint, [fld(this, f_lastPage)])),
        ret(send(l_stringBuffer, jm_toString, []))]).

