# Gantry

Gantt charts that open and save [GanttProject](https://www.ganttproject.biz/) (`.gan`) files,
in the look and feel of [Quire](https://github.com/Quezka/quire). Made for the students of
I.T.S. "E. Alessandrini", Montesilvano. Since 0.17 the app is written in Rust in
[suite-rs](https://github.com/Quezka/suite-rs) (`crates/gantry`); this repository holds its packaging and releases, and the
Python version (frozen at 0.16) in `gantry/`.

- **Compatible.** Opens and saves `.gan` files. What Gantry doesn't use is kept as it was, so you
  can move a project back and forth between the two. The dates it works out match GanttProject's.
- **Direct.** Drag bars to move or resize them, drag a ring to link tasks, drag a triangle to
  set progress. Everything can be undone.
- **Clear.** Critical path, late tasks, working days and days off, people and an over-booking
  warning, all in a light or dark interface.
- **Shareable.** Export the chart to PNG, SVG or PDF (with the school's name and emblem), or the
  table to CSV.

## Run from source

Gantry is written in Rust. The code lives in [suite-rs](https://github.com/Quezka/suite-rs) (`crates/gantry`), with the
rest of the suite; this repository holds the release builds, which CI makes from the suite-rs commit in
`suite-rs.ref`, and the frozen Python version in `gantry/`, kept only as the reference for file compatibility.

```sh
git clone https://github.com/Quezka/suite-rs && cd suite-rs
cargo run --release -p gantry -- --demo
cargo test -p gantry
```

Releases (Linux `.deb`, Windows setup) are on the [releases page](https://github.com/Quezka/gantry/releases), or
install and update Gantry with Quay.

GPL-3.0-or-later.
