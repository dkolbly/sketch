package aws;

import (
   "gitlab.com/donovan4/fufoo/sys/illus/std/path"
   "gitlab.com/donovan4/fufoo/sys/illus/std/font"
   "gitlab.com/donovan4/fufoo/sys/illus/std/text"
)

/// Amazon S3: a bucket (object storage), for storing objects.
/// Drawn in its own frame, rect(0, 0, size, size), with the label centered below it.
/// The tile color is the `color` field (the official art uses a gradient, here flat).
/// @component
module S3(size=20mm, label="S3", color="#1b660f") {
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
      path.SVG(`M60.84,42.89 L61.22,40.19 C64.76,42.31 64.81,43.19 64.81,43.21
        C64.8,43.21 64.2,43.72 60.84,42.89 L60.84,42.89 Z
      M58.89,42.35 C52.77,40.5 44.25,36.59 40.8,34.96
        C40.8,34.95 40.8,34.93 40.8,34.92 C40.8,33.59 39.73,32.52 38.4,32.52
        C37.08,32.52 36,33.59 36,34.92 C36,36.24 37.08,37.32 38.4,37.32
        C38.98,37.32 39.51,37.11 39.93,36.76
        C43.99,38.68 52.44,42.53 58.61,44.35 L56.17,61.56
        C56.16,61.61 56.16,61.65 56.16,61.7 C56.16,63.22 49.45,66 38.49,66
        C27.42,66 20.64,63.22 20.64,61.7 C20.64,61.66 20.64,61.61 20.63,61.57
        L15.54,24.36 C19.95,27.39 29.43,29 38.5,29
        C47.56,29 57.02,27.4 61.44,24.37 L58.89,42.35 Z
      M15,20.48 C15.07,19.16 22.63,14 38.5,14 C54.36,14 61.93,19.16 62,20.48
        L62,20.93 C61.13,23.88 51.33,27 38.5,27
        C25.65,27 15.84,23.87 15,20.91 L15,20.48 Z
      M64,20.5 C64,17.03 54.07,12 38.5,12 C22.93,12 13,17.03 13,20.5
        L13.09,21.25 L18.64,61.78 C18.77,66.31 30.86,68 38.49,68
        C47.97,68 58.03,65.82 58.16,61.78 L60.55,44.88
        C61.89,45.2 62.98,45.37 63.87,45.37
        C65.05,45.37 65.85,45.08 66.33,44.5
        C66.73,44.02 66.88,43.45 66.77,42.84
        C66.51,41.46 64.87,39.96 61.52,38.05 L63.9,21.29 L64,20.5 Z`);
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
