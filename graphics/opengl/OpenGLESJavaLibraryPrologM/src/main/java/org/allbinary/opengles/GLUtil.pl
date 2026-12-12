% Generated Code Do Not Modify

jclass('JcGLUtil', 'JObject', [], [f_BYTES_PER_FLOAT = 0, f_NULL_FLOAT_BUFFER = null], ['instance' = null], 'org.allbinary.opengles', class).

jmethod('JcGLUtil', s, jclinit, [],
    [nop,
        set(sf('JcGLUtil', 'instance'), new('JcGLUtil', []))]).

jmethod('JcGLUtil', s, jnew, [],
    [ret(alloc('JcGLUtil', jinit_JcGLUtil, [], false))]).

jmethod('JcGLUtil', i, jinit_JcGLUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_BYTES_PER_FLOAT), 4),
        set(fld(this, f_NULL_FLOAT_BUFFER), send(scall('JcByteBuffer', jm_allocateDirect, [0]), jm_asFloatBuffer, []))]).

    
jmethod('JcGLUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcGLUtil', 'instance'))]).

    
jmethod('JcGLUtil', i, jm_makeFloatBuffer3, [l_p_a, l_p_b, l_p_c],
    [nop,
        local(l_b, scall('JcByteBuffer', jm_allocateDirect, [bin(i, mul, 3, fld(this, f_BYTES_PER_FLOAT))])),
        do(send(l_b, jm_order, [scall('JcByteOrder', jm_nativeOrder, [])])),
        local(l_buffer, send(l_b, jm_asFloatBuffer, [])),
        do(send(l_buffer, jm_put, [l_p_a])),
        do(send(l_buffer, jm_put, [l_p_b])),
        do(send(l_buffer, jm_put, [l_p_c])),
        do(send(this, jm_position, [l_buffer, 0])),
        ret(l_buffer)]).

    
jmethod('JcGLUtil', i, jm_makeFloatBuffer4, [l_p_a, l_p_b, l_p_c, l_p_d],
    [nop,
        local(l_b, scall('JcByteBuffer', jm_allocateDirect, [bin(i, mul, 4, fld(this, f_BYTES_PER_FLOAT))])),
        do(send(l_b, jm_order, [scall('JcByteOrder', jm_nativeOrder, [])])),
        local(l_buffer, send(l_b, jm_asFloatBuffer, [])),
        do(send(l_buffer, jm_put, [l_p_a])),
        do(send(l_buffer, jm_put, [l_p_b])),
        do(send(l_buffer, jm_put, [l_p_c])),
        do(send(l_buffer, jm_put, [l_p_d])),
        do(send(this, jm_position, [l_buffer, 0])),
        ret(l_buffer)]).

    
jmethod('JcGLUtil', i, jm_makeFloatBuffer, [l_byteBuffer],
    [nop,
        local(l_b, scall('JcByteBuffer', jm_allocateDirect, [bin(i, mul, send(l_byteBuffer, jm_limit, []), fld(this, f_BYTES_PER_FLOAT))])),
        do(send(l_b, jm_order, [scall('JcByteOrder', jm_nativeOrder, [])])),
        local(l_buffer, send(l_b, jm_asFloatBuffer, [])),
        local(l_unsigned, 0),
        local(l_v, 0.0),
        while(send(l_byteBuffer, jm_hasRemaining, []), [
            set(l_unsigned, bin(i, and, conv(i, send(l_byteBuffer, jm_get, [])), 0xFF)),
            set(l_v, bin(d, div, conv(d, l_unsigned), 255.0)),
            do(send(l_buffer, jm_put, [l_v]))]),
        do(send(this, jm_position, [l_buffer, 0])),
        ret(l_buffer)]).

    
jmethod('JcGLUtil', i, jm_position, [l_buffer, l_newPosition],
    [nop,
        ret(send(l_buffer, jm_position, [l_newPosition]))]).

    
jmethod('JcGLUtil', i, jm_rotateUVs, [l_uvs, l_angleDegrees, l_pivotU, l_pivotV],
    [nop,
        local(l_angleRad, rt(math_toRadians, [conv(d, l_angleDegrees)])),
        local(l_cosA, rt(math_cos, [l_angleRad])),
        local(l_sinA, rt(math_sin, [l_angleRad])),
        for([local(l_i, 0)], cmp(lt, l_i, alen(l_uvs)), [set(l_i, bin(i, add, l_i, 2))], [
            local(l_u, idx(l_uvs, l_i)),
            local(l_v, idx(l_uvs, bin(i, add, l_i, 1))),
            local(l_du, bin(d, sub, l_u, l_pivotU)),
            local(l_dv, bin(d, sub, l_v, l_pivotV)),
            local(l_ru, bin(d, add, conv(d, bin(d, sub, bin(d, mul, conv(d, l_du), l_cosA), bin(d, mul, conv(d, l_dv), l_sinA))), l_pivotU)),
            local(l_rv, bin(d, add, conv(d, bin(d, add, bin(d, mul, conv(d, l_du), l_sinA), bin(d, mul, conv(d, l_dv), l_cosA))), l_pivotV)),
            set(idx(l_uvs, l_i), l_ru),
            set(idx(l_uvs, bin(i, add, l_i, 1)), l_rv)])]).

