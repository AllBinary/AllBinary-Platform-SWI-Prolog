% Generated Code Do Not Modify

jclass('JcSelectionToolFactory', 'JObject', ['JcGraphicsItemInterfaceFactoryInterface'], [], [], 'org.allbinary.graphics.j2me.workarea.tools', class).

jmethod('JcSelectionToolFactory', s, jclinit, [],
    [nop]).

jmethod('JcSelectionToolFactory', s, jnew, [],
    [ret(alloc('JcSelectionToolFactory', jinit_JcSelectionToolFactory, [], false))]).

jmethod('JcSelectionToolFactory', i, jinit_JcSelectionToolFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcSelectionToolFactory', i, jm_getInstance, [l_canvasJPanel],
    [nop,
        ret(new('JcSelectionTool', [l_canvasJPanel]))]).

