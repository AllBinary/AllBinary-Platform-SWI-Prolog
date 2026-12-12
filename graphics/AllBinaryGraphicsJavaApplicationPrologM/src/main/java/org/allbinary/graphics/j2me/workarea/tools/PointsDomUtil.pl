% Generated Code Do Not Modify

jclass('JcPointsDomUtil', 'JObject', [], [f_LINES = null, f_POINTONE = null, f_POINTTWO = null, f_ROTATEDPOINTONE = null, f_ROTATEDPOINTTWO = null, f_LINE = null], ['instance' = null], 'org.allbinary.graphics.j2me.workarea.tools', class).

jmethod('JcPointsDomUtil', s, jclinit, [],
    [nop,
        set(sf('JcPointsDomUtil', 'instance'), new('JcPointsDomUtil', []))]).

jmethod('JcPointsDomUtil', s, jnew, [],
    [ret(alloc('JcPointsDomUtil', jinit_JcPointsDomUtil, [], false))]).

jmethod('JcPointsDomUtil', i, jinit_JcPointsDomUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_LINES), "lines"),
        set(fld(this, f_POINTONE), "pointOne"),
        set(fld(this, f_POINTTWO), "pointTwo"),
        set(fld(this, f_ROTATEDPOINTONE), "rotatedPointOne"),
        set(fld(this, f_ROTATEDPOINTTWO), "rotatedPointTwo"),
        set(fld(this, f_LINE), "line")]).

    
jmethod('JcPointsDomUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcPointsDomUtil', 'instance'))]).

    
jmethod('JcPointsDomUtil', i, jm_toDom, [l_canvasDom, l_pointVector],
    [nop,
        local(l_tempPointVector, send(scall('JcPointsUtil', jm_getInstance, []), jm_doTransforms, [l_pointVector, send(l_canvasDom, jm_getAngle, []), send(scall('JcPointFactory', jm_getInstance, []), jm_createXY, [send(send(l_canvasDom, jm_getDimension, []), jm_getWidth, []), send(send(l_canvasDom, jm_getDimension, []), jm_getHeight, [])])])),
        local(l_document, scall('JcWorkAreaJPanel', jm_getDocument, [])),
        local(l_linesNode, send(l_document, jm_createElement, [fld(this, f_LINES)])),
        local(l_size2, send(l_tempPointVector, jm_size, [])),
        local(l_size, send(l_pointVector, jm_size, [])),
        local(l_firstPoint, null),
        local(l_rotatedFirstPoint, null),
        local(l_index, 0),
        if(and(cmp(lt, l_index, l_size), cmp(lt, l_index, l_size2)), [
            set(l_rotatedFirstPoint, send(l_tempPointVector, jm_get, [l_index])),
            set(l_firstPoint, send(l_pointVector, jm_get, [l_index])),
            do(pre(l_index, i, 1))], []),
        while(and(cmp(lt, l_index, l_size), cmp(lt, l_index, l_size2)), [
            local(l_lineNode, send(l_document, jm_createElement, [fld(this, f_LINE)])),
            local(l_rotatedSecondPoint, send(l_tempPointVector, jm_get, [l_index])),
            local(l_secondPoint, send(l_pointVector, jm_get, [l_index])),
            local(l_pointOneNode, send(this, jm_getPointNode, [l_firstPoint, fld(this, f_POINTONE)])),
            local(l_pointTwoNode, send(this, jm_getPointNode, [l_secondPoint, fld(this, f_POINTTWO)])),
            local(l_rotatedPointOneNode, send(this, jm_getPointNode, [l_rotatedFirstPoint, fld(this, f_ROTATEDPOINTONE)])),
            local(l_rotatedPointTwoNode, send(this, jm_getPointNode, [l_rotatedSecondPoint, fld(this, f_ROTATEDPOINTTWO)])),
            do(send(l_lineNode, jm_appendChild, [l_pointOneNode])),
            do(send(l_lineNode, jm_appendChild, [l_pointTwoNode])),
            do(send(l_lineNode, jm_appendChild, [l_rotatedPointOneNode])),
            do(send(l_lineNode, jm_appendChild, [l_rotatedPointTwoNode])),
            set(l_firstPoint, l_secondPoint),
            set(l_rotatedFirstPoint, l_rotatedSecondPoint),
            do(send(l_linesNode, jm_appendChild, [l_lineNode])),
            do(pre(l_index, i, 1))]),
        ret(l_linesNode)]).

    
jmethod('JcPointsDomUtil', i, jm_getPointNode, [l_point, l_pointName],
    [nop,
        local(l_document, scall('JcWorkAreaJPanel', jm_getDocument, [])),
        local(l_pointNode, send(l_document, jm_createElement, [l_pointName])),
        local(l_xNode, send(l_document, jm_createElement, [fld(scall('JcPositionStrings', jm_getInstance, []), f_X)])),
        local(l_xTextNode, send(l_document, jm_createTextNode, [str(send(l_point, jm_getX, []))])),
        do(send(l_xNode, jm_appendChild, [l_xTextNode])),
        local(l_yNode, send(l_document, jm_createElement, [fld(scall('JcPositionStrings', jm_getInstance, []), f_Y)])),
        local(l_yTextNode, send(l_document, jm_createTextNode, [str(send(l_point, jm_getY, []))])),
        do(send(l_yNode, jm_appendChild, [l_yTextNode])),
        do(send(l_pointNode, jm_appendChild, [l_xNode])),
        do(send(l_pointNode, jm_appendChild, [l_yNode])),
        ret(l_pointNode)]).

