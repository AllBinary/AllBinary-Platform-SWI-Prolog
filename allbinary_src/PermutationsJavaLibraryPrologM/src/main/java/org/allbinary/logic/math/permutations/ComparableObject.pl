% Generated Code Do Not Modify

jclass('JcComparableObject', 'JObject', ['JcComparable'], [], [], 'org.allbinary.logic.math.permutations', class).

jmethod('JcComparableObject', s, jclinit, [],
    [nop]).

jmethod('JcComparableObject', s, jnew, [],
    [ret(alloc('JcComparableObject', jinit_JcComparableObject, [], false))]).

jmethod('JcComparableObject', i, jinit_JcComparableObject, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcComparableObject', i, jm_compareTo, [l_anyType],
    [nop,
        if(cmp(lt, send(scall('JcTsUtil', jm_getInstance, []), jm_hashCode, [this]), send(scall('JcTsUtil', jm_getInstance, []), jm_hashCode, [l_anyType])), [
            ret(neg(i, 1))], [
            if(cmp(gt, send(scall('JcTsUtil', jm_getInstance, []), jm_hashCode, [this]), send(scall('JcTsUtil', jm_getInstance, []), jm_hashCode, [l_anyType])), [
            ret(1)], [])]),
        ret(0)]).

