package flowchart;

import (
   "gitlab.com/donovan4/fufoo/sys/illus/std/path"
   "gitlab.com/donovan4/fufoo/sys/fu/std/types"
   "gitlab.com/donovan4/fufoo/sys/fu/std/math"
   "gitlab.com/donovan4/fufoo/sys/illus/std/style"
   "shapes/v2"
)

// Bracket geometry is in bare millimetres; a is the distance along the
// segment from p0 to p1 and b the distance out from it, towards the side
// the brace is on.
function brDist(p, q) = math.Sqrt((path.X(q) - path.X(p))*(path.X(q) - path.X(p)) + (path.Y(q) - path.Y(p))*(path.Y(q) - path.Y(p)));
function brMin(a, b) = a < b ? a : b;

/// A curly brace drawn alongside the segment between two points, set off from them by a gap,
/// to annotate a span.  gap is how far the two end tips stand off the points, and depth how far
/// the tips reach back from the long straight run (a depth shorter than the radius leaves the
/// end arcs cut short).  radius rounds the ends and tipRadius the middle tip.  The label sits
/// beyond the middle tip and stays horizontal however the bracket is rotated.  Connect to
/// the start and end tips (normal towards the points) and the middle tip (normal away).
/// As a decoration of a group, the editor sets its points along side edge of the group's
/// members, and its ends do not bind.
/// @component
/// @decor span
/// @points 2
/// @choices side left right
/// @choices edge n e s w
/// @choices sloppiness none casual sketch xkcd
/// @basic label
/// @basic gap
/// @basic sloppiness
module Bracket(points=[path.Point(0mm, 0mm), path.Point(60mm, 0mm)],
               label="", gap=3mm, depth=4mm, radius=4mm, tipRadius=3mm,
               side: types.String = "left",
               edge: types.String = "e",
               stroke: style.Stroke = style.Stroke(color="black", width=0.5mm, style="solid"),
               sloppiness: types.String = "none",
               font: style.Font = style.Font(family="CMU Serif", size=3.5mm, weight=400,
                                             style="normal", line_spacing=1.2, letter_spacing=0)) {
  BraceShape(points, label, gap, depth, radius, tipRadius, side, stroke, sloppiness, font,
             style.Paragraph(align="center", valign="middle"));
}

/// The drawing of a Bracket (a helper, not a component).
module BraceShape(pts, label, gap, depth, radius, tipRadius, side, stroke, sloppiness, font, para) {
  p0 = pts[0];
  p1 = pts[1];
  len = brDist(p0, p1);
  // unit direction along the segment, and unit normal towards the brace
  ux = len < 0.000001 ? 1 : (path.X(p1) - path.X(p0)) / len;
  uy = len < 0.000001 ? 0 : (path.Y(p1) - path.Y(p0)) / len;
  nx = side == "left" ? uy : -uy;
  ny = side == "left" ? -ux : ux;
  // a clockwise turn in (a, b) is negative=true on the left side, and reversed on the right
  cw = side == "left";
  g = gap / 1mm;
  d = depth / 1mm;
  // the radii, shrunk together so that a short span still fits its arcs
  r1 = radius / 1mm;
  r2 = tipRadius / 1mm;
  // the middle arcs turn through 60 degrees: inset 0.866 r2, rise 0.5 r2
  need = 2*(r1 + 0.866025*r2);
  f = len < need ? len / need : 1;
  re = r1 * f;
  rt = r2 * f;
  // an end arc turns through 90 degrees when depth reaches the radius, and less if not
  full = d >= re;
  stub = full ? d - re : 0;
  ie = full ? re : math.Sqrt(1 - (1 - d/re)*(1 - d/re)) * re;
  rise = full ? re : d;
  top = g + stub + rise;
  it = 0.866025 * rt;
  // the label clears the middle tip by half the text height
  lift = top + 0.5*rt + 1 + font.size / 2mm;

  ox = path.X(p0);
  oy = path.Y(p0);
  // the point at (a, b) is (ox + a*ux + b*nx, oy + a*uy + b*ny), written out inline below
  mid = len / 2;

  path.Path() {
    style.Pen(stroke, sloppiness);
    BraceOutline(ox, oy, ux, uy, nx, ny, len, g, stub, rise, top, ie, re, rt, it, cw);
  }
  // no path.Skeleton: a connector's skeleton is its own points, which follow each instance
  // (a declared one is fixed at the default points, and clients do not draw it for connectors)

  if (label != "") {
    // no Rotate here: the label stays horizontal
    path.Translate((ox + mid*ux + lift*nx)*1mm, (oy + mid*uy + lift*ny)*1mm) {
      v2.Label(label, 0mm, 0mm, 0mm, 0mm, font, stroke, para);
    }
  }

  // the end tips face the points, the middle tip faces the label
  path.ConnectionPoint((ox + g*nx)*1mm, (oy + g*ny)*1mm, name="start", normal=[-nx, -ny]);
  path.ConnectionPoint((ox + len*ux + g*nx)*1mm, (oy + len*uy + g*ny)*1mm, name="end", normal=[-nx, -ny]);
  path.ConnectionPoint((ox + mid*ux + (top + 0.5*rt)*nx)*1mm, (oy + mid*uy + (top + 0.5*rt)*ny)*1mm,
                       name="mid", normal=[nx, ny]);
}

/// The stroked outline of a Bracket (a helper): from the start tip, up the end arc, along the
/// run, over the middle tip, and down to the end tip.
module BraceOutline(ox, oy, ux, uy, nx, ny, len, g, stub, rise, top, ie, re, rt, it, cw) {
  mid = len / 2;
  path.MoveTo((ox + g*nx)*1mm, (oy + g*ny)*1mm);
  if (stub > 0.000001) {
    path.LineTo((ox + (g + stub)*nx)*1mm, (oy + (g + stub)*ny)*1mm);
  }
  path.ArcTo((ox + ie*ux + (g + stub + rise)*nx)*1mm, (oy + ie*uy + (g + stub + rise)*ny)*1mm,
               radius=re*1mm, negative=cw);
  path.LineTo((ox + (mid - it)*ux + top*nx)*1mm, (oy + (mid - it)*uy + top*ny)*1mm);
  path.ArcTo((ox + mid*ux + (top + 0.5*rt)*nx)*1mm, (oy + mid*uy + (top + 0.5*rt)*ny)*1mm,
               radius=rt*1mm, negative=!cw);
  path.ArcTo((ox + (mid + it)*ux + top*nx)*1mm, (oy + (mid + it)*uy + top*ny)*1mm,
               radius=rt*1mm, negative=!cw);
  path.LineTo((ox + (len - ie)*ux + top*nx)*1mm, (oy + (len - ie)*uy + top*ny)*1mm);
  path.ArcTo((ox + len*ux + (g + stub)*nx)*1mm, (oy + len*uy + (g + stub)*ny)*1mm,
               radius=re*1mm, negative=cw);
  if (stub > 0.000001) {
    path.LineTo((ox + len*ux + g*nx)*1mm, (oy + len*uy + g*ny)*1mm);
  }
}
