% Generated Code Do Not Modify

jclass('JcProgressCanvasFactory', 'JObject', [], [], ['PROGRESS_FORM_SCREEN' = null], 'org.allbinary.graphics.canvas.transition.progress', class).

jmethod('JcProgressCanvasFactory', s, jclinit, [],
    [nop,
        set(sf('JcProgressCanvasFactory', 'PROGRESS_FORM_SCREEN'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT))]).

jmethod('JcProgressCanvasFactory', s, jnew, [],
    [ret(alloc('JcProgressCanvasFactory', jinit_JcProgressCanvasFactory, [], false))]).

jmethod('JcProgressCanvasFactory', i, jinit_JcProgressCanvasFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcProgressCanvasFactory', s, jm_getInstance, [],
    [nop,
        if(eq(sf('JcProgressCanvasFactory', 'PROGRESS_FORM_SCREEN'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)), [
            set(sf('JcProgressCanvasFactory', 'PROGRESS_FORM_SCREEN'), new('JcAndroidBasicTitleProgressBar', [fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), fld(scall('JcBasicColorFactory', jm_getInstance, []), f_BLACK), fld(scall('JcBasicColorFactory', jm_getInstance, []), f_WHITE)]))], []),
        ret(sf('JcProgressCanvasFactory', 'PROGRESS_FORM_SCREEN'))]).

    
jmethod('JcProgressCanvasFactory', s, jm_getLazyInstance, [],
    [nop,
        ret(scall('JcNullPaintable', jm_getInstance, []))]).

