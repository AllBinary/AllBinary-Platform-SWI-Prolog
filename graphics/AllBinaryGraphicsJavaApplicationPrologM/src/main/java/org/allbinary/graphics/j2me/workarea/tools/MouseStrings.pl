% Generated Code Do Not Modify

jclass('JcMouseStrings', 'JObject', [], [f_MOUSE_PRESSED = null, f_MOUSE_RELEASED = null, f_MOUSE_CLICKED = null, f_MOUSE_DRAGGED = null, f_MOUSE_MOVED = null, f_MOUSE_PRESSED_LABEL = null, f_MOUSE_RELEASED_LABEL = null, f_MOUSE_CLICKED_LABEL = null, f_MOUSE_DRAGGED_LABEL = null, f_MOUSE_MOVED_LABEL = null], ['instance' = null], 'org.allbinary.graphics.j2me.workarea.tools', class).

jmethod('JcMouseStrings', s, jclinit, [],
    [nop,
        set(sf('JcMouseStrings', 'instance'), new('JcMouseStrings', []))]).

jmethod('JcMouseStrings', s, jnew, [],
    [ret(alloc('JcMouseStrings', jinit_JcMouseStrings, [], false))]).

jmethod('JcMouseStrings', i, jinit_JcMouseStrings, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_MOUSE_PRESSED), "mousePressed"),
        set(fld(this, f_MOUSE_RELEASED), "mouseReleased"),
        set(fld(this, f_MOUSE_CLICKED), "mouseClicked"),
        set(fld(this, f_MOUSE_DRAGGED), "mouseDragged"),
        set(fld(this, f_MOUSE_MOVED), "mouseMoved"),
        set(fld(this, f_MOUSE_PRESSED_LABEL), cat(str("MousePressed"), str(fld(scall('JcCommonSeps', jm_getInstance, []), f_COLON_SEP)))),
        set(fld(this, f_MOUSE_RELEASED_LABEL), cat(str("MouseReleased"), str(fld(scall('JcCommonSeps', jm_getInstance, []), f_COLON_SEP)))),
        set(fld(this, f_MOUSE_CLICKED_LABEL), cat(str("MouseClicked"), str(fld(scall('JcCommonSeps', jm_getInstance, []), f_COLON_SEP)))),
        set(fld(this, f_MOUSE_DRAGGED_LABEL), cat(str("MouseDragged"), str(fld(scall('JcCommonSeps', jm_getInstance, []), f_COLON_SEP)))),
        set(fld(this, f_MOUSE_MOVED_LABEL), cat(str("MouseMoved"), str(fld(scall('JcCommonSeps', jm_getInstance, []), f_COLON_SEP))))]).

    
jmethod('JcMouseStrings', s, jm_getInstance, [],
    [nop,
        ret(sf('JcMouseStrings', 'instance'))]).

