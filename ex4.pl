/*
 * **********************************************
 * Printing result depth
 *
 * You can enlarge it, if needed.
 * **********************************************
 */
maximum_printing_depth(100).

:- current_prolog_flag(toplevel_print_options, A),
   (select(max_depth(_), A, B), ! ; A = B),
   maximum_printing_depth(MPD),
   set_prolog_flag(toplevel_print_options, [max_depth(MPD)|B]).

% Helper procedure since built-ins are forbidden
my_append([], L, L).
my_append([H|T], L, [H|R]) :- my_append(T, L, R).


% Signature: sub_list(Sublist, List)/2
% Purpose: All elements in Sublist appear in List in the same order.
% Precondition: List is fully instantiated (queries do not include variables in their second argument).
sub_list(Sublist, List) :-
    my_append(_, Suffix, List),
    my_append(Sublist, _, Suffix).


% Signature: swap_list(List, InversedList)/2
% Purpose: InversedList is the ‘mirror’ representation of List, i.e, each item in the list is recursively replaced with the item at the position, with refers to the beginning and the end of the list.        
swap_list([], []).
swap_list([[H|T]|Rest], Res) :- !,
    swap_list([H|T], SwappedH),
    swap_list(Rest, SwappedRest),
    my_append(SwappedRest, [SwappedH], Res).
swap_list([[]|Rest], Res) :- !,
    swap_list(Rest, SwappedRest),
    my_append(SwappedRest, [[]], Res).
swap_list([H|T], Res) :-
    swap_list(T, SwappedT),
    my_append(SwappedT, [H], Res).


% Signature: sub_tree(Subtree, Tree)/2
% Purpose: Tree contains Subtree.
sub_tree(Subtree, Subtree).
sub_tree(Subtree, tree(_, Left, _)) :- sub_tree(Subtree, Left).
sub_tree(Subtree, tree(_, _, Right)) :- sub_tree(Subtree, Right).


% Signature: swap_tree(Tree, InversedTree)/2
% Purpose: InversedTree is the mirror representation of Tree.
swap_tree(void, void).
swap_tree(tree(Root, Left, Right), tree(Root, SwappedRight, SwappedLeft)) :-
    swap_tree(Left, SwappedLeft),
    swap_tree(Right, SwappedRight).