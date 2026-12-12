% Generated Code Do Not Modify

jclass('JcGraphicItemBuilder', 'JObject', [], [], [], 'org.allbinary.graphics.j2me.workarea.tools', class).

jmethod('JcGraphicItemBuilder', s, jclinit, [],
    [nop]).

    
jmethod('JcGraphicItemBuilder', s, jnew, [],
    [ret(alloc('JcGraphicItemBuilder', jinit_JcGraphicItemBuilder, [], false))]).

jmethod('JcGraphicItemBuilder', i, jinit_JcGraphicItemBuilder, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcGraphicItemBuilder', s, jm_getInstance, [l_node],
    [nop,
        local(l_graphicItemName, send(l_node, jm_getNodeName, [])),
        if(eq(send(l_graphicItemName, jm_compareTo, [fld(scall('JcPointsDomUtil', jm_getInstance, []), f_LINES)]), 0), [
            ret(new('JcLinesGraphicItem', [l_node]))], [
            throw(new('JcException', [cat(str("Graphic Item Does Not Exist: "), str(l_graphicItemName))]))])]).

