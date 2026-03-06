#import "@local/vixi-template:1.0.0": *

*Magnetic Fields*

#indent[
  Recall how the electric field $vc(E)$ is defined using the force acting on a test charge
  $
    vc(E) = vc(F)_E / q.
  $
  The magnitude of the *magnetic field* $vc(B)$ is defined the same way
  $
    B = F_B / (q v).
  $

  The force of $vc(B)$ on a _moving charged particle_ is given by
  $
    vc(F)_B = vc(q v) times vc(B)
  $

  #indent[
    (It's useful to remember that $norm(vc(v) times vc(w)) = v w sin(phi.alt)$ where $phi.alt$ is the angle between $vc(v)$ and $vc(w)$)
  ]

  \

  _Strange derivation (an aside)_ \
  #indent[
    The derivation below is beyond what you are required to understand. Feel free to skip over this sectino since it is just something I did to see if it was possible.
    $
      vc(F)_B &= vc(q v) times vc(B) \
      vc(q v) / (q v)^2 times vc(F)_B &= vc(q v) / (q v)^2 times (vc(q v) times vc(B)) #h(1cm) && ("left cross product both sides with" vc(q v) / (q v)^2) \
      vc(q v) / (q v)^2 times vc(F)_B &= vc(q v) / (q v) times (vc(q v) / (q v) times vc(B)) \
      vc(q v) / (q v)^2 times vc(F)_B &= -vc(B) #h(1cm) && ("this could be show using the hodge star")\
      vc(B) &= vc(F)_B times vc(q v) / (q v)^2\
    $
    (See #link("https://www.desmos.com/3d/xh3lnjjxbd")) \
    Point of confusion: The textbook seemed claimed that we could not define $vc(B)$ in the same way that we define $vc(E)$ because magnetic monopoles don't seem to exist. But seemingly in contradiction with the text, the vector definition I derived for $vc(B)$ seems to work out.
  ]

  \

  The *SI unit* for magnetic fields, the tesla
  $
    1 T = 1 N / (C / s m) = 1 N / (A m)
  $

  _Flow direction_: Magnetic fields flow from North to South pole
]

#pagebreak()

#image("j-j-thomsons-apparatus.png", width: 100%)

*Cross Fields*

A charge $q$ with mass $m$ and velocity $v$ traveling through crossed fields ($vc(B) dot vc(E) = 0$ i.e. perpendicular everywhere) between two plates of length $L$ when at the far end of the plates will be deflected by
$
  y = (abs(q) E L^2) / (2 m v^2).
$
There is also a $1$ dimensional space of solutions in $vc(E)$ and $vc(B)$ for when $F_E + F_B = 0$, i.e. $y = 0$.
$
  abs(q) E = abs(q) v B sin(pi / 2) = abs(q) v B => v = E / B
$
Notice that crossed fields allow us to measure the speed of charged particles furthermore
$
           y & = (abs(q) E L^2) / (2 m v^2) \
           y & = (abs(q) E L^2) / (2 m (E / B)^2) #h(1cm) (v = E / B) \
           y & = (abs(q) B^2 L^2) / (2 m E) \
             & arrow.double.b \
  m / abs(q) & = (B^2 L^2) / (2 y E)
$
and since all of the quantities on the right can be measured, the crossed fields allow us to measure the ratio of mass to charge.

#pagebreak()

#align(image("hall-effect.png", width: 50%), center)

*Hall Effect*

The Hall effect is the production of a potential difference $V$ across a strip of conducting material due to the influence of a magnetic field. This is commonly depicted as an infinitely long strip of width $d$ vertically on the page with $vc(i)$ pointing from top to bottom and $vc(B)$ going into the page. In equilibrium the *Hall potential difference* $V$ is
$
  V = E d.
$
The direction of the resulting electric field $E$ with respect to the direction of the magnetic field tells us the sign of the carriers.
$
  (vc(B) times vc(E)) dot vc(i) #h(.5cm) cases(
    > 0 & => "positive charge carries",
    < 0 & => "negative charge carries"
  )
$
Where the above value is always negative ($vc(B) times vc(E)$ opposes $vc(i)$) since electrons, the charge carriers in our universe are negatively charged.

The Hall effect also allows us to measure the number of charge carriers per unit volume of the conductor. If $vc(F)_E + vc(F)_B = 0$ then
$
  F_E & = F_B \
  q E & = F_B #h(1cm)     && (E = F_E / q) \
  q E & = e v_d B #h(1cm) && (F_B = abs(q) v B sin phi.alt) \
$
Now recall that the drift speed is
$
  vc(J) = (n e) vc(v)_d => vc(v)_d = vc(J) / (n e) = i / (n e A)
$
where $J = i / A$ is the current density of a cross section in the conductor. Then,
$
                  q E & = e v_d B \
              q V / d & = e v_d B #h(1cm)         && (V = E d => E = V/d) \
              q V / d & = e i / (n e A) B #h(1cm) && (vc(v)_d = i / (n e A)) \
              q V / d & = e i / (n e A) B \
                      & arrow.double.b \
  n = (B i) / (V l e)
$
where $l = A / d$ is the thickness of the strip (into the page) and $n$ is the number of charge carriers per unit volume.

#indent[
  _Drift Speed_: We can directly measure the drift speed $v_d$ by moving the metal strip through $vc(B)$ and adjusting its speed such that the Hall potential is $0$. That perfect speed is $v_d$ where the charge carries are not moving with respect to $vc(B)$.

  // _Moving Conductor_: TODO
  // Magnetohydrodynamic Drive: TODO
]

*A Circulating Charged Particle*

Applying Newton's $2^"nd"$ law to the circular motion of a charge partical with mass $m$, charge $q$, and velocity $vc(v)$ in a uniform $vc(B)$ yields
$
  abs(q) v B = (m v^2) / r => r = (m v) / (abs(q) B).
$
// Add relation btwn period, v, and r
The frequence of revolution $f$, angular frequency $omega$, and period $T$ are
$
  f = omega / (2 pi) = 1 / T = (abs(q) B) / (2 pi m).
$
If $vc(c)$ has a component parallel to $vc(B)$ (i.e. $vc(v) dot vc(B) > 0$) then the particle moves in a helical path about $vc(B)$.

#pagebreak()

#align(image("magnetic-force-on-current-carrying-wire.png", width: 45%), center)

*Magnetic Force on a Current Carrying Wire*

// TODO note field direction, where t = L / v_d came from
For a wire of length $L$ the conduction electrons in it will drift past a plane perpendicular to the wire in a time $t = L / v_d$. In that time a charge
$
  q & = i t \
    & = i L / v_d #h(1cm) (t = L / v_d)
$
will pass through that plane. The magnetic force that acts on the length $L$ of straight wire is given by
$
  F_B & = q v_d B sin phi.alt \
      & = (i L) / v_d B sin pi / 2 #h(1cm) (q = i L / v_d) \
      & = i L B
$

More generally, if $vc(B)$ is not perpendicular to the wire then
$
  vc(F)_B = vc(i L) times vc(B)
$
where $vc(L)$ is a length vector directed along the wire, parallel to the current.

Most generally, if the wire is not straight or $vc(B)$ is not uniform then
$
  dif vc(F)_b & = i dif vc(L) times vc(B) \
  vc(F)_b & = i integral.cont dif vc(L) times vc(B) #h(1cm) ("integrate both sides")
$





























