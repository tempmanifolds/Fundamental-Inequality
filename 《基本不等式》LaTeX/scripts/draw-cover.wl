(* Rebuild the vector art used on the cover, with the construction of problem 5. *)
Module[{root, target, radius = 5, footX = -3, left, right, centre, foot, vertex,
  top, arcAngle, indigo, madder, ochre, guide, label, dimension, art},
  root = DirectoryName[DirectoryName[$InputFileName]];
  target = FileNameJoin[{root, "figures", "cover-amgm.pdf"}];

  left = {-radius, 0}; right = {radius, 0}; centre = {0, 0};
  foot = {footX, 0}; vertex = {footX, Sqrt[radius^2 - footX^2]};
  top = {0, radius}; arcAngle = ArcTan @@ vertex;
  If[!(Norm[vertex - centre] == radius &&
        Norm[vertex - foot]^2 == Norm[left - foot] Norm[right - foot] &&
        (vertex - left).(vertex - right) == 0), Return[$Failed]];

  indigo = RGBColor["#27406B"]; madder = RGBColor["#9C2B2E"];
  ochre = RGBColor["#86612B"]; guide = RGBColor["#8F8273"];
  label[value_, at_, size_, color_] := Text[
    Style[value, FontFamily -> "Times New Roman", FontSize -> size,
      FontColor -> color], at];
  dimension[x1_, x2_, symbol_] := With[{mid = (x1 + x2)/2, y = -0.75},
    {ochre, AbsoluteThickness[0.65],
     Line[{{x1, y}, {mid - 0.24, y}}], Line[{{mid + 0.24, y}, {x2, y}}],
     Line[{{x1, y - 0.07}, {x1, y + 0.07}}],
     Line[{{x2, y - 0.07}, {x2, y + 0.07}}],
     label[Style[symbol, Italic], {mid, y}, 15, ochre]}];

  art = Graphics[{
    (* Colour separates the inscribed triangle from the two circular segments. *)
    {RGBColor["#DDE5EA"], Disk[centre, radius, {0, Pi}]},
    {RGBColor["#EBDAB7"], Disk[centre, radius, {arcAngle, Pi}]},
    {RGBColor["#F6F0E4"], Polygon[{left, vertex, right}]},
    {RGBColor["#EBCDBF"], Polygon[{foot, vertex, centre}]},
    {guide, AbsoluteThickness[0.9], Line[{left, vertex, right}]},
    (* At equality the foot reaches O and the half-chord reaches the crown. *)
    {RGBColor["#959FA8"], AbsoluteThickness[0.7], AbsoluteDashing[{2, 3}],
      Line[{centre, top}]},
    {indigo, AbsoluteThickness[1.4], Circle[centre, radius, {0, Pi}],
      Line[{left, right}]},
    {madder, AbsoluteThickness[2.8], Line[{foot, vertex}]},
    {indigo, AbsoluteThickness[2.5], Line[{centre, vertex}]},
    {madder, AbsoluteThickness[0.75],
      Line[{foot + {0, .24}, foot + {.24, .24}, foot + {.24, 0}}]},
    {indigo, Disk[centre, .081], Disk[left, .047], Disk[right, .047],
      Disk[vertex, .093]},
    {madder, Disk[foot, .065]},
    {FaceForm[White], EdgeForm[Directive[indigo, AbsoluteThickness[.9]]],
      Disk[top, .074]},

    label[Style["D", Italic], vertex + {-0.16, .33}, 11, indigo],
    label[Style["A", Italic], left + {0, -.25}, 11, guide],
    label[Style["E", Italic], foot + {0, -.25}, 11, madder],
    label[Style["O", Italic], centre + {0, -.25}, 11, indigo],
    label[Style["B", Italic], right + {0, -.25}, 11, guide],
    dimension[left[[1]], footX, "a"], dimension[footX, right[[1]], "b"]
    }, PlotRange -> {{-5.28, 5.28}, {-1.05, 5.38}},
    PlotRangePadding -> None, ImagePadding -> 0, AspectRatio -> Automatic,
    Background -> White, ImageSize -> 360];
  Export[target, art, "PDF"]
]
