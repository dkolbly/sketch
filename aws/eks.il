package aws;

import (
   "gitlab.com/donovan4/fufoo/sys/illus/std/path"
   "gitlab.com/donovan4/fufoo/sys/illus/std/font"
   "gitlab.com/donovan4/fufoo/sys/illus/std/text"
)

/// Amazon EKS: nested hexagonal brackets around a K (managed Kubernetes).
/// Drawn in its own frame, rect(0, 0, size, size), with the label centered below it.
/// The tile color is the `color` field (the official art, AWS-Official/.../Elastic-Kubernetes-Service.svg, uses a gradient, here flat).
/// @component
module EKS(size=20mm, label="EKS", color="#c8511b") {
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
      path.SVG(`M46.84,32.2 L40.01,40.12 L47.44,48.78 L44.67,48.78 L38,41 L38,49 L36,49
        L36,32 L38,32 L38,39 L44.18,32.2 L46.84,32.2 Z
      M64,48.23 L56,43.43 L56,32 C56,31.64 55.81,31.32 55.5,31.14 L44,24.43
        L44,14.75 L64,26.57 L64,48.23 Z
      M65.51,25.14 L43.51,12.14 C43.2,11.96 42.82,11.95 42.5,12.13
        C42.19,12.31 42,12.64 42,13 L42,25 C42,25.36 42.19,25.68 42.5,25.86
        L54,32.57 L54,44 C54,44.35 54.19,44.68 54.49,44.86 L64.49,50.86
        C64.64,50.95 64.82,51 65,51 C65.17,51 65.34,50.96 65.49,50.87
        C65.81,50.69 66,50.36 66,50 L66,26 C66,25.65 65.81,25.32 65.51,25.14
        Z
      M40.45,66.86 L17,54.4 L17,26.57 L37,14.75 L37,24.45 L26.46,31.16
        C26.18,31.34 26,31.66 26,32 L26,49 C26,49.37 26.21,49.72 26.54,49.89
        L39.99,56.89 C40.28,57.04 40.62,57.04 40.91,56.89 L53.96,50.14
        L62,54.96 L40.45,66.86 Z
      M64.52,54.14 L54.52,48.14 C54.22,47.96 53.85,47.95 53.54,48.11
        L40.45,54.87 L28,48.39 L28,32.55 L38.54,25.84
        C38.83,25.66 39,25.34 39,25 L39,13 C39,12.64 38.81,12.31 38.5,12.13
        C38.18,11.95 37.8,11.96 37.49,12.14 L15.49,25.14
        C15.19,25.32 15,25.65 15,26 L15,55 C15,55.37 15.2,55.71 15.53,55.88
        L39.98,68.88 C40.13,68.96 40.29,69 40.45,69
        C40.62,69 40.79,68.96 40.94,68.88 L64.48,55.88
        C64.8,55.7 64.99,55.38 65,55.02 C65.01,54.66 64.82,54.33 64.52,54.14
        Z`);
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
