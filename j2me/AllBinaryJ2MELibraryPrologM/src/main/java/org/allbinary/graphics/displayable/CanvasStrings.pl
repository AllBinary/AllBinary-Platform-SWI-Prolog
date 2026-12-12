% Generated Code Do Not Modify

jclass('JcCanvasStrings', 'JObject', [], [f_CONSTRUCTOR = null, f_PAUSE = null, f_UN_PAUSE = null, f_SET_FULL_SCREEN_MODE = null, f_SIZE_CHANGED = null, f_SCALED_IMAGES = null, f_PAINT = null, f_ON_DISPLAY_CHANGE_EVENT = null, f_UPDATE_MEASUREMENT = null, f_FD_WIDTH = null, f_FD_HEIGHT = null, f_EMPTY_CHILD_NAME_LIST = null, f_ABOUT = null, f_OPTIONS = null, f_FONT_ATLAS = null, f_OBJ_MODEL = null, f_MD2_MODEL = null, f__PNG = null], ['instance' = null], 'org.allbinary.graphics.displayable', class).

jmethod('JcCanvasStrings', s, jclinit, [],
    [nop,
        set(sf('JcCanvasStrings', 'instance'), new('JcCanvasStrings', []))]).

jmethod('JcCanvasStrings', s, jnew, [],
    [ret(alloc('JcCanvasStrings', jinit_JcCanvasStrings, [], false))]).

jmethod('JcCanvasStrings', i, jinit_JcCanvasStrings, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_CONSTRUCTOR), "MyCanvas::MyCanvas"),
        set(fld(this, f_PAUSE), "MyCanvas::pause"),
        set(fld(this, f_UN_PAUSE), "MyCanvas::unPause"),
        set(fld(this, f_SET_FULL_SCREEN_MODE), "setFullScreenMode"),
        set(fld(this, f_SIZE_CHANGED), "sizeChanged"),
        set(fld(this, f_SCALED_IMAGES), "scaledImages"),
        set(fld(this, f_PAINT), "paint"),
        set(fld(this, f_ON_DISPLAY_CHANGE_EVENT), "onDisplayChangeEvent"),
        set(fld(this, f_UPDATE_MEASUREMENT), "updateMeasurement"),
        set(fld(this, f_FD_WIDTH), " font/display width: "),
        set(fld(this, f_FD_HEIGHT), " font/display height: "),
        set(fld(this, f_EMPTY_CHILD_NAME_LIST), send(scall('JcBasicArrayListUtil', jm_getInstance, []), jm_getImmutableInstance, [])),
        set(fld(this, f_ABOUT), "About"),
        set(fld(this, f_OPTIONS), "Options"),
        set(fld(this, f_FONT_ATLAS), "/font.png"),
        set(fld(this, f_OBJ_MODEL), "_obj"),
        set(fld(this, f_MD2_MODEL), "_md2"),
        set(fld(this, f__PNG), ".png")]).

    
jmethod('JcCanvasStrings', s, jm_getInstance, [],
    [nop,
        ret(sf('JcCanvasStrings', 'instance'))]).

