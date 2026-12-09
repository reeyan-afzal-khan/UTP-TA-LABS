#import "/.shared/typst/utp.typ": *
#unit("labs", "05-stacks")

#labsection(5, label: <sec:lab05>)[Stack ADT and expression processing]

#labproject[Implement the stack ADT twice][
  #strong[Official Lab Manual --- Lab V.] Array stack, linked stack, and infix-to-postfix conversion.

  #strong[Goal.] Build two LIFO stacks, then use a stack to convert expressions.

  #strong[Read first.] #link(<ch:stacks>)[Stacks].

  #labstep[Build each C++17 program]

  Copy the blocks in line order to reconstruct the complete file, from headers to `main()`.
  Save it in `Lab05` and build it individually with #strong[Ctrl+Shift+B] (#secref(<sec:build-run>)).
  Compare with the supplied file in `all_experiments/Lab05`.

  #include "programs/array_stack.typ"

  #include "programs/linked_stack.typ"

  #include "programs/infix_to_postfix.typ"

  #labnext[Your program builds and matches the reference output.]
]

#labstep[Evaluate what you converted]

+ Write `evaluatePostfix` for single-digit operands using either stack. Push each digit. For an operator, pop the right operand first and the left operand second, then push the result.
+ Convert `2+3*4-5` and `(8-2)/3` with Program 3. Evaluate the postfix expressions and compare with your hand calculations.

`234*+5-` gives `9`. `82-3/` gives `2`. Explain how swapping the pop order affects `-`, `/`, and `+`.
