% Generated Code Do Not Modify

jclass('JcBooleanFileVisitor', 'JObject', ['JcVisitorInterface'], [f_commonStrings = null, f_filterStringBasicArrayList = null], [], 'org.allbinary.logic.io.file.visitor', class).

jmethod('JcBooleanFileVisitor', s, jclinit, [],
    [nop]).

    
jmethod('JcBooleanFileVisitor', s, jnew, [l_filterStringBasicArrayList],
    [ret(alloc('JcBooleanFileVisitor', jinit_JcBooleanFileVisitor, [l_filterStringBasicArrayList], false))]).

jmethod('JcBooleanFileVisitor', i, jinit_JcBooleanFileVisitor, [l_filterStringBasicArrayList],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        do(send(this, jm_setFilterStringBasicArrayList, [l_filterStringBasicArrayList])),
        do(scall('JcPreLogUtil', jm_put, [cat(str("Filter BasicArrayList: "), str(send(send(this, jm_getFilterStringBasicArrayList, []), jm_toString, []))), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)]))]).

    
jmethod('JcBooleanFileVisitor', i, jm_visit, [l_anyType],
    [ret(overload(this, [jm_visit__1, jm_visit__2], [['?'], ['L:JcAbFile']], [l_anyType]))]).

jmethod('JcBooleanFileVisitor', i, jm_visit__1, [l_anyType],
    [nop,
        ret(send(this, jm_visit, [l_anyType]))]).

    
jmethod('JcBooleanFileVisitor', i, jm_visit__2, [l_file],
    [nop,
        local(l_list, send(this, jm_getFilterStringBasicArrayList, [])),
        local(l_size, send(l_list, jm_size, [])),
        local(l_nextFileFilterString, null),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(l_nextFileFilterString, send(l_list, jm_get, [l_index])),
            if(send(send(this, jm_visit, [l_file, l_nextFileFilterString]), jm_booleanValue, []), [
                ret(true)], [])]),
        ret(false)]).

    
jmethod('JcBooleanFileVisitor', i, jm_getFilterStringBasicArrayList, [],
    [nop,
        ret(fld(this, f_filterStringBasicArrayList))]).

    
jmethod('JcBooleanFileVisitor', i, jm_setFilterStringBasicArrayList, [l_filterStringBasicArrayList],
    [nop,
        set(fld(this, f_filterStringBasicArrayList), l_filterStringBasicArrayList)]).

    
jmethod('JcBooleanFileVisitor', i, jm_visit, [l_file, l_fileNameString],
    [nop,
        ret(false)]).

