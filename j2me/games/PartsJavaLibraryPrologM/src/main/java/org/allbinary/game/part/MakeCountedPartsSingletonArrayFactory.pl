% Generated Code Do Not Modify

jclass('JcMakeCountedPartsSingletonArrayFactory', 'JObject', [], [f_logUtil = null, f_list = null], ['instance' = null], 'org.allbinary.game.part', class).

jmethod('JcMakeCountedPartsSingletonArrayFactory', s, jclinit, [],
    [nop,
        set(sf('JcMakeCountedPartsSingletonArrayFactory', 'instance'), new('JcMakeCountedPartsSingletonArrayFactory', []))]).

jmethod('JcMakeCountedPartsSingletonArrayFactory', s, jnew, [],
    [ret(alloc('JcMakeCountedPartsSingletonArrayFactory', jinit_JcMakeCountedPartsSingletonArrayFactory, [], false))]).

jmethod('JcMakeCountedPartsSingletonArrayFactory', i, jinit_JcMakeCountedPartsSingletonArrayFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_list), send(scall('JcBasicArrayListUtil', jm_getInstance, []), jm_getImmutableInstance, []))]).

    
jmethod('JcMakeCountedPartsSingletonArrayFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcMakeCountedPartsSingletonArrayFactory', 'instance'))]).

    
jmethod('JcMakeCountedPartsSingletonArrayFactory', i, jm_getUpdated, [l_partInterfaceArray],
    [nop,
        set(fld(this, f_list), new('JcBasicArrayListD', [])),
        for([local(l_index, 0)], cmp(lt, l_index, alen(l_partInterfaceArray)), [do(pre(l_index, i, 1))], [
            do(send(fld(this, f_list), jm_add, [idx(l_partInterfaceArray, l_index)]))]),
        local(l_countedBasicArrayList, send(scall('JcCountedPickedUpLayerInterfaceFactoryPool', jm_getInstance, []), jm_getList, [])),
        local(l_layerInterfaceFactoryInterface, null),
        local(l_size, send(l_countedBasicArrayList, jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(l_layerInterfaceFactoryInterface, idx(fld(l_countedBasicArrayList, f_objectArray), l_index)),
            do(send(fld(this, f_list), jm_add, [new('JcCountedLayerInterfaceFactoryPart', [0, l_layerInterfaceFactoryInterface])]))]),
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, ["Total Parts: "])),
        do(send(l_stringBuffer, jm_appendint, [send(fld(this, f_list), jm_size, [])])),
        do(send(l_stringBuffer, jm_append, [" Counted: "])),
        do(send(l_stringBuffer, jm_appendint, [send(l_countedBasicArrayList, jm_size, [])])),
        local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
        do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, fld(l_commonStrings, f_GET_INSTANCE)])),
        local(l_newPartInterfaceArray, newarr([send(fld(this, f_list), jm_size, [])], null)),
        local(l_newSize, alen(l_newPartInterfaceArray)),
        for([local(l_index, 0)], cmp(lt, l_index, l_newSize), [do(pre(l_index, i, 1))], [
            set(idx(l_newPartInterfaceArray, l_index), send(fld(this, f_list), jm_get, [l_index]))]),
        ret(l_newPartInterfaceArray)]).

