% Generated Code Do Not Modify

jclass('JcSVGAsJSONSimpleLoader', 'JObject', [], [f_graphicsStrings = null, f_shapeTypeFactory = null, f_KEY_SVG = null, f_KEY_X1 = null, f_KEY_Y1 = null, f_KEY_X2 = null, f_KEY_Y2 = null, f_KEY_CX = null, f_KEY_CY = null, f_KEY_R = null, f_KEY_X = null, f_KEY_Y = null, f_ERROR_PARSE_SVG_JSON = null, f_ERROR_MISSING_KEY_PREFIX = null, f_ERROR_INVALID_NUMBER_PREFIX = null, f_ERROR_EXPECTED_OBJECT_PREFIX = null, f_EMPTY_POINTS = null, f_SHAPE_SEPARATOR = null, f_CIRCLE_SEGMENTS = 0], ['instance' = null], 'org.allbinary.animation', class).

jmethod('JcSVGAsJSONSimpleLoader', s, jclinit, [],
    [nop,
        set(sf('JcSVGAsJSONSimpleLoader', 'instance'), new('JcSVGAsJSONSimpleLoader', []))]).

jmethod('JcSVGAsJSONSimpleLoader', s, jnew, [],
    [ret(alloc('JcSVGAsJSONSimpleLoader', jinit_JcSVGAsJSONSimpleLoader, [], false))]).

jmethod('JcSVGAsJSONSimpleLoader', i, jinit_JcSVGAsJSONSimpleLoader, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_graphicsStrings), scall('JcGraphicsStrings', jm_getInstance, [])),
        set(fld(this, f_shapeTypeFactory), scall('JcShapeTypeFactory', jm_getInstance, [])),
        set(fld(this, f_KEY_SVG), "svg"),
        set(fld(this, f_KEY_X1), "x1"),
        set(fld(this, f_KEY_Y1), "y1"),
        set(fld(this, f_KEY_X2), "x2"),
        set(fld(this, f_KEY_Y2), "y2"),
        set(fld(this, f_KEY_CX), "cx"),
        set(fld(this, f_KEY_CY), "cy"),
        set(fld(this, f_KEY_R), "r"),
        set(fld(this, f_KEY_X), fld(scall('JcPositionStrings', jm_getInstance, []), f_X)),
        set(fld(this, f_KEY_Y), fld(scall('JcPositionStrings', jm_getInstance, []), f_Y)),
        set(fld(this, f_ERROR_PARSE_SVG_JSON), "Unable to parse SVG JSON"),
        set(fld(this, f_ERROR_MISSING_KEY_PREFIX), "Missing key: "),
        set(fld(this, f_ERROR_INVALID_NUMBER_PREFIX), "Invalid number for key: "),
        set(fld(this, f_ERROR_EXPECTED_OBJECT_PREFIX), "Expected object for: "),
        set(fld(this, f_EMPTY_POINTS), scall('JcPrimitiveIntUtil', jm_getTwoDimensionalArrayInstance, [])),
        set(fld(this, f_SHAPE_SEPARATOR), arr([1000, 1000])),
        set(fld(this, f_CIRCLE_SEGMENTS), 16)]).

    
jmethod('JcSVGAsJSONSimpleLoader', s, jm_getInstance, [],
    [nop,
        ret(sf('JcSVGAsJSONSimpleLoader', 'instance'))]).

    
jmethod('JcSVGAsJSONSimpleLoader', i, jm_load, [l_svgAsJson],
    [nop,
        if(eq(l_svgAsJson, null), [
            ret(fld(this, f_EMPTY_POINTS))], []),
        try([
            local(l_root, new('JcJSONObject', [l_svgAsJson])),
            local(l_svgValue, send(l_root, jm_opt, [fld(this, f_KEY_SVG)])),
            local(l_svg, cond(eq(l_svgValue, null), l_root, send(this, jm_asObject, [l_svgValue, fld(this, f_KEY_SVG)]))),
            local(l_pointVector, new('JcBasicArrayListD', [])),
            local(l_objectArray, send(l_svg, jm_keysAsArray, [])),
            local(l_size, alen(l_objectArray)),
            for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                local(l_key, idx(l_objectArray, l_index)),
                local(l_value, send(l_svg, jm_opt, [l_key])),
                if(send(fld(fld(this, f_shapeTypeFactory), f_KEY_LINE), jm_equals, [l_key]), [
                    do(send(this, jm_addShapes, [l_pointVector, l_value, fld(fld(this, f_shapeTypeFactory), f_LINE)]))], [
                    if(send(fld(this, f_shapeTypeFactory), jm_equals, [l_key]), [
                    do(send(this, jm_addShapes, [l_pointVector, l_value, fld(fld(this, f_shapeTypeFactory), f_CIRCLE)]))], [
                    if(or(send(fld(fld(this, f_shapeTypeFactory), f_KEY_RECT), jm_equals, [l_key]), send(fld(fld(this, f_shapeTypeFactory), f_KEY_RECTANGLE), jm_equals, [l_key])), [
                    do(send(this, jm_addShapes, [l_pointVector, l_value, fld(fld(this, f_shapeTypeFactory), f_RECTANGLE)]))], [])])])]),
            ret(send(this, jm_toPoints, [l_pointVector]))], [c(['JcJSONException'], l_e, [
            throw(new('JcIllegalArgumentException', [fld(this, f_ERROR_PARSE_SVG_JSON), l_e]))])], none)]).

    
jmethod('JcSVGAsJSONSimpleLoader', i, jm_addShapes, [l_pointVector, l_value, l_shapeType],
    [nop,
        if(inst(l_value, 'JcJSONArray'), [
            local(l_array, l_value),
            local(l_size, send(l_array, jm_length, [])),
            for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                do(send(this, jm_addShape, [l_pointVector, send(l_array, jm_opt, [l_index]), l_shapeType]))])], [
            do(send(this, jm_addShape, [l_pointVector, l_value, l_shapeType]))])]).

    
jmethod('JcSVGAsJSONSimpleLoader', i, jm_addShape, [l_pointVector, l_value, l_shapeType],
    [nop,
        local(l_shape, send(this, jm_asObject, [l_value, send(l_shapeType, jm_getName, [])])),
        if(eq(l_shapeType, fld(fld(this, f_shapeTypeFactory), f_LINE)), [
            do(send(this, jm_addLine, [l_pointVector, l_shape]))], [
            if(eq(l_shapeType, fld(fld(this, f_shapeTypeFactory), f_CIRCLE)), [
            do(send(this, jm_addCircle, [l_pointVector, l_shape]))], [
            do(send(this, jm_addRectangle, [l_pointVector, l_shape]))])])]).

    
jmethod('JcSVGAsJSONSimpleLoader', i, jm_addLine, [l_pointVector, l_line],
    [nop,
        do(send(this, jm_addPoint, [l_pointVector, send(this, jm_readInt, [l_line, fld(this, f_KEY_X1)]), send(this, jm_readInt, [l_line, fld(this, f_KEY_Y1)])])),
        do(send(this, jm_addPoint, [l_pointVector, send(this, jm_readInt, [l_line, fld(this, f_KEY_X2)]), send(this, jm_readInt, [l_line, fld(this, f_KEY_Y2)])])),
        do(send(this, jm_addSeparator, [l_pointVector]))]).

    
jmethod('JcSVGAsJSONSimpleLoader', i, jm_addCircle, [l_pointVector, l_circle],
    [nop,
        local(l_cx, send(this, jm_readInt, [l_circle, fld(this, f_KEY_CX)])),
        local(l_cy, send(this, jm_readInt, [l_circle, fld(this, f_KEY_CY)])),
        local(l_radius, send(this, jm_readInt, [l_circle, fld(this, f_KEY_R)])),
        for([local(l_index, 0)], cmp(le, l_index, fld(this, f_CIRCLE_SEGMENTS)), [do(pre(l_index, i, 1))], [
            local(l_angle, bin(d, div, bin(d, mul, bin(d, mul, sf('JcMath', 'PI'), 2.0), conv(d, l_index)), conv(d, fld(this, f_CIRCLE_SEGMENTS)))),
            local(l_x, conv(i, rt(math_round, [bin(d, add, conv(d, l_cx), bin(d, mul, rt(math_cos, [l_angle]), conv(d, l_radius)))]))),
            local(l_y, conv(i, rt(math_round, [bin(d, add, conv(d, l_cy), bin(d, mul, rt(math_sin, [l_angle]), conv(d, l_radius)))]))),
            do(send(this, jm_addPoint, [l_pointVector, l_x, l_y]))]),
        do(send(this, jm_addSeparator, [l_pointVector]))]).

    
jmethod('JcSVGAsJSONSimpleLoader', i, jm_addRectangle, [l_pointVector, l_rectangle],
    [nop,
        local(l_x, send(this, jm_readInt, [l_rectangle, fld(this, f_KEY_X), 0])),
        local(l_y, send(this, jm_readInt, [l_rectangle, fld(this, f_KEY_Y), 0])),
        local(l_width, send(this, jm_readInt, [l_rectangle, fld(fld(this, f_graphicsStrings), f_WIDTH)])),
        local(l_height, send(this, jm_readInt, [l_rectangle, fld(fld(this, f_graphicsStrings), f_HEIGHT)])),
        do(send(this, jm_addPoint, [l_pointVector, l_x, l_y])),
        do(send(this, jm_addPoint, [l_pointVector, bin(i, add, l_x, l_width), l_y])),
        do(send(this, jm_addPoint, [l_pointVector, bin(i, add, l_x, l_width), bin(i, add, l_y, l_height)])),
        do(send(this, jm_addPoint, [l_pointVector, l_x, bin(i, add, l_y, l_height)])),
        do(send(this, jm_addPoint, [l_pointVector, l_x, l_y])),
        do(send(this, jm_addSeparator, [l_pointVector]))]).

    
jmethod('JcSVGAsJSONSimpleLoader', i, jm_addPoint, [l_pointVector, l_x, l_y],
    [nop,
        do(send(l_pointVector, jm_add, [arr([l_x, l_y])]))]).

    
jmethod('JcSVGAsJSONSimpleLoader', i, jm_addSeparator, [l_pointVector],
    [nop,
        do(send(l_pointVector, jm_add, [arr([idx(fld(this, f_SHAPE_SEPARATOR), 0), idx(fld(this, f_SHAPE_SEPARATOR), 1)])]))]).

    
jmethod('JcSVGAsJSONSimpleLoader', i, jm_readInt, [l_anyType, l_key],
    [nop,
        local(l_value, send(l_anyType, jm_get, [l_key])),
        if(eq(l_value, null), [
            throw(new('JcIllegalArgumentException', [cat(str(fld(this, f_ERROR_MISSING_KEY_PREFIX)), str(l_key))]))], []),
        ret(send(this, jm_toInt, [l_value, l_key]))]).

    
jmethod('JcSVGAsJSONSimpleLoader', i, jm_readInt, [l_anyType, l_key, l_defaultValue],
    [nop,
        try([
            if(send(l_anyType, jm_has, [l_key]), [
                local(l_value, send(l_anyType, jm_get, [l_key])),
                ret(send(this, jm_toInt, [l_value, l_key]))], [])], [c(['JcException'], l_e, [
            do(send(l_e, jm_printStackTrace, []))])], none),
        ret(l_defaultValue)]).

    
jmethod('JcSVGAsJSONSimpleLoader', i, jm_toInt, [l_value, l_key],
    [nop,
        if(isnum(l_value), [
            ret(conv(i, rt(math_round, [send(l_value, jm_doubleValue, [])])))], []),
        if(isstr(l_value), [
            ret(conv(i, rt(math_round, [scall('JcDouble', jm_parseDouble, [l_value])])))], []),
        throw(new('JcIllegalArgumentException', [cat(str(fld(this, f_ERROR_INVALID_NUMBER_PREFIX)), str(l_key))]))]).

    
jmethod('JcSVGAsJSONSimpleLoader', i, jm_asObject, [l_value, l_name],
    [nop,
        if(inst(l_value, 'JcJSONObject'), [
            ret(l_value)], []),
        throw(new('JcIllegalArgumentException', [cat(str(fld(this, f_ERROR_EXPECTED_OBJECT_PREFIX)), str(l_name))]))]).

    
jmethod('JcSVGAsJSONSimpleLoader', i, jm_toPoints, [l_pointVector],
    [nop,
        if(eq(send(l_pointVector, jm_size, []), 0), [
            ret(fld(this, f_EMPTY_POINTS))], []),
        local(l_points, newarr([send(l_pointVector, jm_size, []), 2], 0)),
        for([local(l_index, 0)], cmp(lt, l_index, send(l_pointVector, jm_size, [])), [do(pre(l_index, i, 1))], [
            local(l_point, send(l_pointVector, jm_get, [l_index])),
            set(idx(l_points, l_index), l_point)]),
        ret(l_points)]).

    
jmethod('JcSVGAsJSONSimpleLoader', s, jm_main, [l_args],
    [nop,
        local(l_svgAsJson, cat(str(cat(str(cat(str(cat(str(cat(str(cat(str(cat(str(cat(str(cat(str(jesc("{\\\"svg\\\": {\\n")), str(jesc("    \\\"rect\\\": {\\n")))), str(jesc("        \\\"width\\\": 20,\\n")))), str(jesc("        \\\"fill\\\": \\\"#008c00\\\",\\n")))), str(jesc("        \\\"height\\\": 20\\n")))), str(jesc("    },\\n")))), str(jesc("    \\\"xmlns\\\": \\\"http://www.w3.org/2000/svg\\\",\\n")))), str(jesc("    \\\"width\\\": 20,\\n")))), str(jesc("    \\\"height\\\": 20\\n")))), str(jesc("}}\\n")))),
        local(l_points, send(scall('JcSVGAsJSONSimpleLoader', jm_getInstance, []), jm_load, [l_svgAsJson])),
        local(l_stringBuilder, new('JcStringMaker', [])),
        local(l_size, alen(l_points)),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_size2, alen(idx(l_points, l_index))),
            for([local(l_index2, 0)], cmp(lt, l_index2, l_size2), [do(pre(l_index2, i, 1))], [
                do(send(l_stringBuilder, jm_appendint, [conv(i, idx(idx(l_points, l_index), l_index2))])),
                do(send(l_stringBuilder, jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_COMMA)]))])]),
        do(rt(println, [str(send(l_stringBuilder, jm_toString, []))]))]).

