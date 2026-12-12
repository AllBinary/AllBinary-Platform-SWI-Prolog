% Generated Code Do Not Modify

jclass('JcGraphicItemFactory', 'JObject', [], [f_graphicItems = null, f_DEFAULT = null], ['instance' = null], 'org.allbinary.graphics.j2me.workarea.tools', class).

jmethod('JcGraphicItemFactory', s, jclinit, [],
    [nop,
        set(sf('JcGraphicItemFactory', 'instance'), new('JcGraphicItemFactory', []))]).

    
jmethod('JcGraphicItemFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcGraphicItemFactory', 'instance'))]).

    
jmethod('JcGraphicItemFactory', s, jnew, [],
    [ret(alloc('JcGraphicItemFactory', jinit_JcGraphicItemFactory, [], false))]).

jmethod('JcGraphicItemFactory', i, jinit_JcGraphicItemFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_DEFAULT), new('JcSelectionToolFactory', [])),
        set(fld(this, f_graphicItems), send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        do(send(fld(this, f_graphicItems), jm_put, [scall('JcLinesGraphicItem', jm_getStaticName, []), new('JcLinesGraphicItemFactory', [])]))]).

    
jmethod('JcGraphicItemFactory', i, jm_getInstance, [l_itemName],
    [ret(overload(this, [jm_getInstance__1, jm_getInstance__2], [['T'], ['L:JcBasicArrayList']], [l_itemName]))]).

jmethod('JcGraphicItemFactory', i, jm_getInstance__1, [l_itemName],
    [nop,
        local(l_graphicsItemInterfaceFactoryInterface, send(fld(this, f_graphicItems), jm_get, [l_itemName])),
        if(eq(l_graphicsItemInterfaceFactoryInterface, null), [
            set(l_graphicsItemInterfaceFactoryInterface, fld(this, f_DEFAULT))], []),
        ret(l_graphicsItemInterfaceFactoryInterface)]).

    
jmethod('JcGraphicItemFactory', i, jm_getInstance__2, [l_graphicItemNodeList],
    [nop,
        local(l_numberOfItems, send(l_graphicItemNodeList, jm_size, [])),
        local(l_graphicItemHashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        if(scall('JcLOGGING', jm_contains, [sf('JcLOGGING', 'MENUEVENT')]), [], []),
        for([local(l_index, 0)], cmp(lt, l_index, l_numberOfItems), [do(pre(l_index, i, 1))], [
            local(l_graphicItem, scall('JcGraphicItemBuilder', jm_getInstance, [send(l_graphicItemNodeList, jm_get, [l_index])])),
            do(send(l_graphicItemHashMap, jm_put, [send(l_graphicItem, jm_getTreeNode, []), l_graphicItem]))]),
        ret(l_graphicItemHashMap)]).

