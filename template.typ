#let conf(class, assignment) = doc => {
  set page(
    margin: (top: 55pt, bottom: 20pt),
    header: [
      #set text(12pt)
      #class
      #h(1fr)
      #assignment
      #h(1fr)
      Vixi Spellman
      #pad(top: -10pt, [ #line(length: 100%, stroke: 0.5pt) ])
    ],
  )
  set math.vec(delim: "[")
  set math.mat(delim: "[")
  set enum(indent: 0em)
  doc
}

#show enum: self => {
  set par(leading: 0em)
  self
}

#let indent(content) = {
  block(
    breakable: true,
    inset: (left: 1em, rest: 0em),
    width: 100%,
    content,
  )
};

#let answer(content) = {
  block(
    breakable: true,
    fill: luma(95%),
    inset: (bottom: 3em, rest: 0em),
    outset: (bottom: -1em),
    width: 100%,
    content,
  )
};

// Symbols

#let st = box(height: .65em, move(dy: -.175em, text(.5cm, "|")));

#let dividesnot = box(height: .65em, move(dy: -.175em, text(
  .5cm,
  $divides.not$,
)));

#let divides = st;

#let eval(content) = $lr(content|)$

#let inverse(..args) = $#args.pos().join(", ")^(-1)$

#let bar(..args) = {
  $overline(#args.pos().join(", "))$
}

#let iso = $tilde.equiv$

#let wedge = $and$

// Formatting

#let vc(..args) = {
  $accent(#args.pos().join(", "), arrow)$
}

#let bc(c) = $bold(cal(#c))$

#let commah() = $, #h(.5cm)$

