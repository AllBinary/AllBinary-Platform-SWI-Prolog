% Generated Code Do Not Modify

jclass('JcDemoCanvasProgressUtil', 'JObject', [], [], [], 'org.allbinary.game.displayable.canvas', class).

jmethod('JcDemoCanvasProgressUtil', s, jclinit, [],
    [nop]).

jmethod('JcDemoCanvasProgressUtil', s, jnew, [],
    [ret(alloc('JcDemoCanvasProgressUtil', jinit_JcDemoCanvasProgressUtil, [], false))]).

jmethod('JcDemoCanvasProgressUtil', i, jinit_JcDemoCanvasProgressUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcDemoCanvasProgressUtil', s, jm_showProgress, [l_demoCanvas],
    [nop,
        do(scall('JcDemoCanvasProgressUtil', jm_showProgressOptionallyInTheBackground, [l_demoCanvas, false]))]).

    
jmethod('JcDemoCanvasProgressUtil', s, jm_showProgressOptionallyInTheBackground, [l_demoCanvas, l_background],
    [nop,
        local(l_progressCanvas, scall('JcProgressCanvasFactory', jm_getInstance, [])),
        do(send(l_progressCanvas, jm_startBackground, [l_background])),
        local(l_paintableArray, newarr([2], null)),
        set(idx(l_paintableArray, 0), l_progressCanvas),
        set(idx(l_paintableArray, 1), send(l_demoCanvas, jm_getDefaultPaintableInterface, [])),
        do(send(l_demoCanvas, jm_setDefaultPaintableInterface, [new('JcPaintableComposite', [l_paintableArray])])),
        do(send(l_demoCanvas, jm_setPaintableInterface, [send(l_demoCanvas, jm_getDefaultPaintableInterface, [])]))]).

