% Generated Code Do Not Modify

jclass('JcBasicHud', 'JObject', ['JcUpdateMyFontInterface'], [f_logUtil = null, f_commonStrings = null, f_canvasStrings = null, f_basicSetColorUtil = null, f_displayInfo = null, f_updateMyFontProcessor = null, f_myFontProcessor = null, f_location = 0, f_direction = 0, f_bufferZone = 0, f_bufferZoneY = 0, f_hudGraphicsPosition = null, f_x = 0, f_y = 0, f_basicColor = null, f_color = 0, f_updateMaxWidth = 0, f_updateMaxHeight = 0, f_offsetY = 0], [], 'org.allbinary.game.graphics.hud', class).

jmethod('JcBasicHud', s, jclinit, [],
    [nop]).

    
jmethod('JcBasicHud', s, jnew, [l_location, l_direction, l_bufferZone, l_basicColor],
    [ret(alloc('JcBasicHud', jinit_JcBasicHud, [l_location, l_direction, l_bufferZone, l_basicColor], false))]).

jmethod('JcBasicHud', i, jinit_JcBasicHud, [l_location, l_direction, l_bufferZone, l_basicColor],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_canvasStrings), scall('JcCanvasStrings', jm_getInstance, [])),
        set(fld(this, f_basicSetColorUtil), scall('JcBasicColorSetUtil', jm_getInstance, [])),
        set(fld(this, f_displayInfo), scall('JcDisplayInfoSingleton', jm_getInstance, [])),
        set(fld(this, f_updateMyFontProcessor), new('JcUpdateMyFontProcessor', [this])),
        set(fld(this, f_myFontProcessor), fld(this, f_updateMyFontProcessor)),
        set(fld(this, f_hudGraphicsPosition), sf('JcHudGraphicsPosition', 'NULL_HUD_GRAPHICS_POSITION')),
        set(fld(this, f_basicColor), fld(scall('JcBasicColorFactory', jm_getInstance, []), f_BLACK)),
        do(send(this, jm_setLocation, [l_location])),
        do(send(this, jm_setDirection, [l_direction])),
        do(send(this, jm_setBufferZone, [l_bufferZone])),
        do(send(this, jm_onDisplayChangeEvent, [fld(scall('JcDisplayInfoSingleton', jm_getInstance, []), f_displayChangeEvent)])),
        do(send(this, jm_setBasicColorP, [l_basicColor])),
        set(fld(this, f_color), send(l_basicColor, jm_intValue, []))]).

    
jmethod('JcBasicHud', i, jm_updateMeasurement, [l_graphics],
    [nop,
        try([
            set(fld(this, f_hudGraphicsPosition), send(this, jm_getHudGraphicsPositionWH, [send(fld(this, f_displayInfo), jm_getLastWidth, []), send(fld(this, f_displayInfo), jm_getLastHeight, []), fld(this, f_updateMaxWidth), fld(this, f_updateMaxHeight)])),
            set(fld(this, f_x), send(send(fld(this, f_hudGraphicsPosition), jm_getPoint, []), jm_getX, [])),
            do(send(this, jm_setY, [send(send(fld(this, f_hudGraphicsPosition), jm_getPoint, []), jm_getY, [])]))], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(fld(this, f_canvasStrings), f_ON_DISPLAY_CHANGE_EVENT), l_e]))])], none),
        set(fld(this, f_myFontProcessor), scall('JcMyFontProcessor', jm_getInstance, []))]).

    
jmethod('JcBasicHud', i, jm_getLocation, [],
    [nop,
        ret(fld(this, f_location))]).

    
jmethod('JcBasicHud', i, jm_getDirection, [],
    [nop,
        ret(fld(this, f_direction))]).

    
jmethod('JcBasicHud', i, jm_getHudGraphicsPositionWH, [l_width, l_height, l_maxWidth, l_maxHeight],
    [nop,
        local(l_x, 0),
        local(l_y, 0),
        local(l_anchor, 0),
        local(l_basicHudFactory, scall('JcBasicHudFactory', jm_getInstance, [])),
        if(eq(fld(l_basicHudFactory, f_BOTTOMLEFT), send(this, jm_getLocation, [])), [
            set(l_x, bin(i, add, fld(this, f_bufferZone), 2)),
            set(l_y, bin(i, sub, bin(i, sub, l_height, l_maxHeight), fld(this, f_bufferZone))),
            set(l_anchor, bin(i, and, sf('JcGraphics', 'BOTTOM'), sf('JcGraphics', 'LEFT')))], [
            if(eq(fld(l_basicHudFactory, f_BOTTOMRIGHT), send(this, jm_getLocation, [])), [
            set(l_x, bin(i, sub, l_width, l_maxWidth)),
            set(l_y, bin(i, sub, bin(i, sub, l_height, l_maxHeight), fld(this, f_bufferZone))),
            set(l_anchor, bin(i, and, sf('JcGraphics', 'BOTTOM'), sf('JcGraphics', 'RIGHT')))], [
            if(eq(fld(l_basicHudFactory, f_TOPLEFT), send(this, jm_getLocation, [])), [
            set(l_x, bin(i, add, fld(this, f_bufferZone), 2)),
            set(l_y, fld(this, f_bufferZoneY)),
            set(l_anchor, sf('JcAnchor', 'TOP_LEFT'))], [
            if(eq(fld(l_basicHudFactory, f_TOPRIGHT), send(this, jm_getLocation, [])), [
            set(l_x, bin(i, sub, l_width, l_maxWidth)),
            set(l_y, fld(this, f_bufferZoneY)),
            set(l_anchor, bin(i, and, sf('JcGraphics', 'TOP'), sf('JcGraphics', 'RIGHT')))], [
            if(eq(fld(l_basicHudFactory, f_TOPCENTER), send(this, jm_getLocation, [])), [
            set(l_x, bin(i, div, bin(i, sub, l_width, l_maxWidth), 2)),
            set(l_y, fld(this, f_bufferZoneY)),
            set(l_anchor, bin(i, and, sf('JcGraphics', 'TOP'), sf('JcGraphics', 'HCENTER')))], [
            if(eq(fld(l_basicHudFactory, f_BOTTOMCENTER), send(this, jm_getLocation, [])), [
            set(l_x, bin(i, div, bin(i, sub, l_width, l_maxWidth), 2)),
            set(l_y, bin(i, sub, bin(i, sub, l_height, l_maxHeight), fld(this, f_bufferZone))),
            set(l_anchor, bin(i, and, sf('JcGraphics', 'BOTTOM'), sf('JcGraphics', 'HCENTER')))], [
            if(eq(fld(l_basicHudFactory, f_ABSOLUTE), send(this, jm_getLocation, [])), [
            set(l_x, l_maxHeight),
            set(l_y, l_maxWidth),
            set(l_anchor, 0)], [])])])])])])]),
        ret(new('JcHudGraphicsPosition', [send(this, jm_getPoint, [l_x, l_y]), l_anchor]))]).

    
jmethod('JcBasicHud', i, jm_onEvent, [l_eventObject],
    [nop,
        do(scall('JcForcedLogUtil', jm_log, [fld(scall('JcEventStrings', jm_getInstance, []), f_PERFORMANCE_MESSAGE), this]))]).

    
jmethod('JcBasicHud', i, jm_onDisplayChangeEvent, [l_displayChangeEvent],
    [nop,
        set(fld(this, f_myFontProcessor), fld(this, f_updateMyFontProcessor))]).

    
jmethod('JcBasicHud', i, jm_getPoint, [l_x, l_y],
    [nop,
        ret(send(scall('JcPointFactory', jm_getInstance, []), jm_createXY, [l_x, l_y]))]).

    
jmethod('JcBasicHud', i, jm_getBufferZone, [],
    [nop,
        ret(fld(this, f_bufferZone))]).

    
jmethod('JcBasicHud', i, jm_setBufferZone, [l_bufferZone],
    [nop,
        set(fld(this, f_bufferZone), l_bufferZone),
        if(scall('JcJ2MEUtil', jm_isHTML, []), [
            set(fld(this, f_bufferZoneY), fld(this, f_bufferZone))], [
            set(fld(this, f_bufferZoneY), bin(i, add, fld(this, f_bufferZone), 5))])]).

    
jmethod('JcBasicHud', i, jm_setLocation, [l_location],
    [nop,
        set(fld(this, f_location), l_location)]).

    
jmethod('JcBasicHud', i, jm_setDirection, [l_direction],
    [nop,
        set(fld(this, f_direction), l_direction)]).

    
jmethod('JcBasicHud', i, jm_getHudGraphicsPosition, [],
    [nop,
        ret(fld(this, f_hudGraphicsPosition))]).

    
jmethod('JcBasicHud', i, jm_getColor, [],
    [nop,
        ret(fld(this, f_color))]).

    
jmethod('JcBasicHud', i, jm_getX, [],
    [nop,
        ret(fld(this, f_x))]).

    
jmethod('JcBasicHud', i, jm_setX, [l_x],
    [nop,
        set(fld(this, f_x), l_x)]).

    
jmethod('JcBasicHud', i, jm_setBasicColorP, [l_basicColor],
    [nop,
        set(fld(this, f_basicColor), l_basicColor)]).

    
jmethod('JcBasicHud', i, jm_getBasicColorP, [],
    [nop,
        ret(fld(this, f_basicColor))]).

    
jmethod('JcBasicHud', i, jm_setY, [l_y],
    [nop,
        set(fld(this, f_y), l_y)]).

    
jmethod('JcBasicHud', i, jm_getY, [],
    [nop,
        ret(fld(this, f_y))]).

    
jmethod('JcBasicHud', i, jm_paintSSO, [l_graphics, l_string, l_string2, l_offset],
    [nop,
        do(send(fld(this, f_myFontProcessor), jm_process, [l_graphics])),
        do(send(fld(this, f_basicSetColorUtil), jm_setBasicColorP, [l_graphics, send(this, jm_getBasicColorP, [])])),
        do(send(l_graphics, jm_drawString, [l_string, fld(this, f_x), send(this, jm_getY, []), send(fld(this, f_hudGraphicsPosition), jm_getAnchor, [])])),
        do(send(l_graphics, jm_drawString, [l_string2, bin(i, add, fld(this, f_x), l_offset), send(this, jm_getY, []), send(fld(this, f_hudGraphicsPosition), jm_getAnchor, [])]))]).

    
jmethod('JcBasicHud', i, jm_paintSSOO, [l_graphics, l_string, l_string2, l_offset, l_offset2],
    [nop,
        do(send(fld(this, f_myFontProcessor), jm_process, [l_graphics])),
        do(send(l_graphics, jm_setColor, [send(this, jm_getColor, [])])),
        do(send(l_graphics, jm_drawString, [l_string, bin(i, add, fld(this, f_x), l_offset), send(this, jm_getY, []), send(fld(this, f_hudGraphicsPosition), jm_getAnchor, [])])),
        do(send(l_graphics, jm_drawString, [l_string2, bin(i, add, fld(this, f_x), l_offset2), send(this, jm_getY, []), send(fld(this, f_hudGraphicsPosition), jm_getAnchor, [])]))]).

    
jmethod('JcBasicHud', i, jm_paintDXY, [l_graphics, l_charArray, l_offset, l_len, l_charArray2, l_offset2, l_len2, l_xOffset, l_xOffset2],
    [nop,
        do(send(fld(this, f_myFontProcessor), jm_process, [l_graphics])),
        do(send(fld(this, f_basicSetColorUtil), jm_setBasicColorP, [l_graphics, send(this, jm_getBasicColorP, [])])),
        local(l_y, send(this, jm_getY, [])),
        do(send(l_graphics, jm_drawChars, [l_charArray, l_offset, l_len, bin(i, add, fld(this, f_x), l_xOffset), l_y, send(fld(this, f_hudGraphicsPosition), jm_getAnchor, [])])),
        do(send(l_graphics, jm_drawChars, [l_charArray2, l_offset2, l_len2, bin(i, add, fld(this, f_x), l_xOffset2), l_y, send(fld(this, f_hudGraphicsPosition), jm_getAnchor, [])]))]).

    
jmethod('JcBasicHud', i, jm_paintDX, [l_graphics, l_charArray, l_offset, l_len, l_charArray2, l_offset2, l_len2, l_xOffset],
    [nop,
        do(send(fld(this, f_myFontProcessor), jm_process, [l_graphics])),
        do(send(fld(this, f_basicSetColorUtil), jm_setBasicColorP, [l_graphics, send(this, jm_getBasicColorP, [])])),
        local(l_y, send(this, jm_getY, [])),
        do(send(l_graphics, jm_drawChars, [l_charArray, l_offset, l_len, fld(this, f_x), l_y, send(fld(this, f_hudGraphicsPosition), jm_getAnchor, [])])),
        do(send(l_graphics, jm_drawChars, [l_charArray2, l_offset2, l_len2, bin(i, add, fld(this, f_x), l_xOffset), l_y, send(fld(this, f_hudGraphicsPosition), jm_getAnchor, [])]))]).

    
jmethod('JcBasicHud', i, jm_paintOffsetAndLength, [l_graphics, l_charArray, l_offset, l_len],
    [nop,
        do(send(fld(this, f_myFontProcessor), jm_process, [l_graphics])),
        do(send(fld(this, f_basicSetColorUtil), jm_setBasicColorP, [l_graphics, send(this, jm_getBasicColorP, [])])),
        local(l_y, send(this, jm_getY, [])),
        do(send(l_graphics, jm_drawChars, [l_charArray, l_offset, l_len, fld(this, f_x), l_y, send(fld(this, f_hudGraphicsPosition), jm_getAnchor, [])]))]).

    
jmethod('JcBasicHud', i, jm_paintString, [l_graphics, l_string],
    [nop,
        do(send(fld(this, f_myFontProcessor), jm_process, [l_graphics])),
        do(send(fld(this, f_basicSetColorUtil), jm_setBasicColorP, [l_graphics, send(this, jm_getBasicColorP, [])])),
        local(l_y, bin(i, add, send(this, jm_getY, []), fld(this, f_offsetY))),
        do(send(l_graphics, jm_drawString, [l_string, fld(this, f_x), l_y, send(fld(this, f_hudGraphicsPosition), jm_getAnchor, [])]))]).

