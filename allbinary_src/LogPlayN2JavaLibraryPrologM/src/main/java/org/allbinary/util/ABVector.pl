% Generated Code Do Not Modify

jclass('JcABVector', 'JcVector', [], [], [], 'org.allbinary.util', class).

jmethod('JcABVector', s, jclinit, [],
    [nop,
        do(scall('JcVector', jclinit, []))]).

jmethod('JcABVector', s, jnew, [],
    [ret(alloc('JcABVector', jinit_JcABVector, [], false))]).

jmethod('JcABVector', i, jinit_JcABVector, [],
    [do(nv(this, 'JcVector', jinit_JcVector, []))]).

    
jmethod('JcABVector', i, jm_ensureCapacity, [l_minCapacity],
    [nop,
        do(sup(this, 'JcVector', jm_ensureCapacity, [l_minCapacity]))]).

    
jmethod('JcABVector', i, jm_capacity, [],
    [nop,
        ret(sup(this, 'JcVector', jm_capacity, []))]).

    
jmethod('JcABVector', i, jm_size, [],
    [nop,
        ret(sup(this, 'JcVector', jm_size, []))]).

    
jmethod('JcABVector', i, jm_isEmpty, [],
    [nop,
        ret(sup(this, 'JcVector', jm_isEmpty, []))]).

    
jmethod('JcABVector', i, jm_contains, [l_obj],
    [nop,
        ret(sup(this, 'JcVector', jm_contains, [l_obj]))]).

    
jmethod('JcABVector', i, jm_indexOf, [l_obj],
    [nop,
        ret(sup(this, 'JcVector', jm_indexOf, [l_obj]))]).

    
jmethod('JcABVector', i, jm_lastIndexOf, [l_obj],
    [nop,
        ret(sup(this, 'JcVector', jm_lastIndexOf, [l_obj]))]).

    
jmethod('JcABVector', i, jm_elementAt, [l_index],
    [nop,
        ret(sup(this, 'JcVector', jm_elementAt, [l_index]))]).

    
jmethod('JcABVector', i, jm_firstElement, [],
    [nop,
        ret(sup(this, 'JcVector', jm_firstElement, []))]).

    
jmethod('JcABVector', i, jm_lastElement, [],
    [nop,
        ret(sup(this, 'JcVector', jm_lastElement, []))]).

    
jmethod('JcABVector', i, jm_setElementAt, [l_obj, l_index],
    [nop,
        if(any([and(ne(l_obj, null), not(inst(l_obj, 'JcE')))]), [ret(sup(this, 'JcVector', jm_setElementAt, [l_obj, l_index]))], []),
        do(sup(this, 'JcVector', jm_setElementAt, [l_obj, l_index]))]).

    
jmethod('JcABVector', i, jm_removeElementAt, [l_index],
    [nop,
        do(sup(this, 'JcVector', jm_removeElementAt, [l_index]))]).

    
jmethod('JcABVector', i, jm_addElement, [l_obj],
    [nop,
        if(any([and(ne(l_obj, null), not(inst(l_obj, 'JcE')))]), [ret(sup(this, 'JcVector', jm_addElement, [l_obj]))], []),
        do(sup(this, 'JcVector', jm_addElement, [l_obj]))]).

    
jmethod('JcABVector', i, jm_insertElementAt, [l_obj, l_index],
    [nop,
        if(any([and(ne(l_obj, null), not(inst(l_obj, 'JcE')))]), [ret(sup(this, 'JcVector', jm_insertElementAt, [l_obj, l_index]))], []),
        do(sup(this, 'JcVector', jm_insertElementAt, [l_obj, l_index]))]).

    
jmethod('JcABVector', i, jm_removeElement, [l_obj],
    [nop,
        ret(sup(this, 'JcVector', jm_removeElement, [l_obj]))]).

    
jmethod('JcABVector', i, jm_removeAllElements, [],
    [nop,
        do(sup(this, 'JcVector', jm_removeAllElements, []))]).

    
jmethod('JcABVector', i, jm_clone, [],
    [nop,
        ret(sup(this, 'JcVector', jm_clone, []))]).

    
jmethod('JcABVector', i, jm_toArray, [],
    [nop,
        ret(sup(this, 'JcVector', jm_toArray, []))]).

    
jmethod('JcABVector', i, jm_set, [l_index, l_element],
    [nop,
        ret(sup(this, 'JcVector', jm_set, [l_index, l_element]))]).

    
jmethod('JcABVector', i, jm_add, [l_element],
    [nop,
        ret(sup(this, 'JcVector', jm_add, [l_element]))]).

    
jmethod('JcABVector', i, jm_remove, [l_obj],
    [ret(overload(this, [jm_remove__1, jm_remove__2], [['?'], ['I']], [l_obj]))]).

jmethod('JcABVector', i, jm_remove__1, [l_obj],
    [nop,
        ret(sup(this, 'JcVector', jm_remove, [l_obj]))]).

    
jmethod('JcABVector', i, jm_add, [l_index, l_element],
    [nop,
        do(sup(this, 'JcVector', jm_add, [l_index, l_element]))]).

    
jmethod('JcABVector', i, jm_remove__2, [l_index],
    [nop,
        ret(sup(this, 'JcVector', jm_remove, [l_index]))]).

    
jmethod('JcABVector', i, jm_clear, [],
    [nop,
        do(sup(this, 'JcVector', jm_clear, []))]).

    
jmethod('JcABVector', i, jm_equals, [l_obj],
    [nop,
        ret(sup(this, 'JcVector', jm_equals, [l_obj]))]).

    
jmethod('JcABVector', i, jm_hashCode, [],
    [nop,
        ret(sup(this, 'JcVector', jm_hashCode, []))]).

    
jmethod('JcABVector', i, jm_toString, [],
    [nop,
        ret(sup(this, 'JcVector', jm_toString, []))]).

    
jmethod('JcABVector', i, jm_removeRange, [l_fromIndex, l_toIndex],
    [nop,
        do(sup(this, 'JcVector', jm_removeRange, [l_fromIndex, l_toIndex]))]).

