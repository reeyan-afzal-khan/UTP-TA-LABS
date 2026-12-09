// Course title: the book. Settings first, then the chapters and labs in teaching order.
#import "/.shared/typst/utp.typ": *
#show: book.with(
  title: [Course title],
  running-head: [Course title Notes],
  outline: [Describe the learning outcomes and practical work.],
  lab-total: 1,
)
#cover()
#contents()
#show: mainmatter

#part[Foundations]
// Once the labeled setup chapter and first lab exist, replace the line above with:
// #part([Foundations], body: lab-start([Introduce the first practical task.], <sec:lab01>))
// Create these files before enabling the includes. Each starts with
//   #import "/.shared/typst/utp.typ": *
//   #unit("chapters", "01-introduction")     (or "labs")
// Use <ch:toolkit> on the setup chapter and <sec:lab01> on the first lab.
// #include "chapters/00-toolkit.typ"
// #include "chapters/01-introduction.typ"
// #include "labs/01-introduction.typ"
