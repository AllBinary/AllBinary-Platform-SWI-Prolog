% Generated Code Do Not Modify

jclass('JcCommandTextItemArrayFactory', 'JObject', [], [f_list = null, f_visitorInterface = null], [], 'org.allbinary.graphics.form.item', class).

jmethod('JcCommandTextItemArrayFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcCommandTextItemArrayFactory', s, jnew, [l_visitorInterface],
    [ret(alloc('JcCommandTextItemArrayFactory', jinit_JcCommandTextItemArrayFactory, [l_visitorInterface], false))]).

jmethod('JcCommandTextItemArrayFactory', i, jinit_JcCommandTextItemArrayFactory, [l_visitorInterface],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_list), new('JcBasicArrayListD', [])),
        set(fld(this, f_visitorInterface), l_visitorInterface)]).

    
jmethod('JcCommandTextItemArrayFactory', i, jm_getInstance, [l_vector, l_backgroundBasicColor, l_foregroundBasicColor],
    [nop,
        local(l_vectorUtil, scall('JcVectorUtil', jm_getInstance, [])),
        local(l_size, send(l_vectorUtil, jm_getSize, [l_vector])),
        do(send(fld(this, f_list), jm_clear, [])),
        local(l_textItem, null),
        local(l_priorityLimit, 7),
        local(l_displayInfo, scall('JcDisplayInfoSingleton', jm_getInstance, [])),
        local(l_isLargeEnoughDisplayForBigMenu, or(and(send(l_displayInfo, jm_isPortrait, []), cmp(ge, send(l_displayInfo, jm_getLastHeight, []), fld(scall('JcScreenInfo', jm_getInstance, []), f_MEDIUM_WIDTH))), and(not(send(l_displayInfo, jm_isPortrait, [])), cmp(ge, send(l_displayInfo, jm_getLastWidth, []), fld(scall('JcScreenInfo', jm_getInstance, []), f_MEDIUM_WIDTH))))),
        if(and(not(l_isLargeEnoughDisplayForBigMenu), cmp(gt, l_size, 3)), [
            set(l_priorityLimit, 3)], []),
        local(l_command, null),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(l_command, send(l_vectorUtil, jm_elementAt, [l_vector, l_index])),
            if(cmp(lt, send(l_command, jm_getPriority, []), l_priorityLimit), [
                local(l_aBoolean, send(fld(this, f_visitorInterface), jm_visit, [l_command])),
                if(send(l_aBoolean, jm_booleanValue, []), [
                    set(l_textItem, new('JcCommandTextItem', [l_command, sf('JcLcduiImageItem', 'LAYOUT_DEFAULT'), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), l_backgroundBasicColor, l_foregroundBasicColor])),
                    do(send(fld(this, f_list), jm_add, [l_textItem]))], [])], [])]),
        local(l_textItemArray, newarr([send(fld(this, f_list), jm_size, [])], null)),
        local(l_size2, alen(l_textItemArray)),
        for([local(l_index, 0)], cmp(lt, l_index, l_size2), [do(pre(l_index, i, 1))], [
            set(idx(l_textItemArray, l_index), idx(fld(fld(this, f_list), f_objectArray), l_index))]),
        ret(l_textItemArray)]).

