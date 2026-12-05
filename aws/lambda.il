package aws;

import (
   "gitlab.com/donovan4/fufoo/sys/illus/std/path"
   "gitlab.com/donovan4/fufoo/sys/illus/std/font"
   "gitlab.com/donovan4/fufoo/sys/illus/std/text"
)

/// AWS Lambda, drawn in its own frame, rect(0, 0, size, size), with the label centered below it.
/// @component
module Lambda(size=20mm, label="Lambda", color="#c8511b") {
  k = size/80;

  // tile
  path.Path() {
    path.Fill(color);
    path.MoveTo(0, 0); path.LineTo(size, 0); path.LineTo(size, size); path.LineTo(0, size); path.Close();
  }

  // the glyph, in the art's own 80x80 units
  path.Scale(k, k) {
    path.Path() {
      path.Fill("#ffffff");
      path.SVG(`M28.01,66 L15.59,66 L29.32,37.3 L35.55,50.11 L28.01,66 Z
      M30.22,34.55 C30.05,34.21 29.7,33.99 29.32,33.99 L29.31,33.99
        C28.93,33.99 28.58,34.21 28.41,34.56 L13.1,66.57
        C12.95,66.88 12.97,67.24 13.16,67.53 C13.34,67.82 13.66,68 14,68
        L28.64,68 C29.03,68 29.38,67.78 29.55,67.43 L37.56,50.53
        C37.69,50.25 37.69,49.94 37.56,49.66 L30.22,34.55 Z
      M65,66 L52.66,66 L32.87,24.57 C32.7,24.22 32.35,24 31.96,24 L23.89,24
        L23.9,14 L39.72,14 L59.42,55.43 C59.59,55.78 59.94,56 60.33,56 L65,56
        L65,66 Z
      M66,54 L60.96,54 L41.26,12.57 C41.09,12.22 40.74,12 40.35,12 L22.9,12
        C22.35,12 21.9,12.45 21.9,13 L21.88,25
        C21.88,25.27 21.99,25.52 22.18,25.71 C22.37,25.89 22.62,26 22.89,26
        L31.33,26 L51.12,67.43 C51.29,67.78 51.64,68 52.03,68 L66,68
        C66.55,68 67,67.55 67,67 L67,55 C67,54.45 66.55,54 66,54 L66,54 Z`);
    }
  }

  path.Translate(size/2, size*1.06) {
    text.Typeset(label, align="center") {
      font.Family("Go");
      font.Size(size/5);
      path.Fill("black");
    }
  }

  // anchors for connectors: the frame outline, and the middle of each side
  path.ConnectionSurface() {
    path.MoveTo(0, 0);
    path.LineTo(size, 0);
    path.LineTo(size, size);
    path.LineTo(0, size);
    path.Close();
  }
  path.ConnectionPoint(size/2, 0, name="n");
  path.ConnectionPoint(size, size/2, name="e");
  path.ConnectionPoint(size/2, size, name="s");
  path.ConnectionPoint(0, size/2, name="w");
}
