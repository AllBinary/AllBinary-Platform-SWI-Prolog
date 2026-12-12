% Generated Code Do Not Modify

jclass('JcLinesGraphicItemFactory', 'JObject', ['JcGraphicsItemInterfaceFactoryInterface'], [], [], 'org.allbinary.graphics.j2me.workarea.tools', class).

jmethod('JcLinesGraphicItemFactory', s, jclinit, [],
    [nop]).

jmethod('JcLinesGraphicItemFactory', s, jnew, [],
    [ret(alloc('JcLinesGraphicItemFactory', jinit_JcLinesGraphicItemFactory, [], false))]).

jmethod('JcLinesGraphicItemFactory', i, jinit_JcLinesGraphicItemFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcLinesGraphicItemFactory', i, jm_getInstance, [l_canvasJPanel],
    [nop,
        ret(new('JcLinesGraphicItem', []))]).

