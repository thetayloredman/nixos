{
  lib,
  fetchpatch,
  fetchurl,
  fetchNpmDeps,

  gomuks-web,
  gomuks-src,
}:

let
  twemoji-ttf = fetchurl {
    url = "https://github.com/thetayloredman/twemoji-ttf/releases/download/v17.0.3/twemoji-colrv0.ttf";
    hash = "sha256-Mre2EXxwAaBDWYVU54qZM1oidmYF14CixTqS7Fw4atM=";
  };
in
gomuks-web.overrideAttrs (old: {
  src = old.src // gomuks-src;
  vendorHash = "sha256-r1h6hEFF4AM7iXU0AyA8TvaoESm26swg8TecCt4MKeA=";
  env = old.env // {
    npmDeps = fetchNpmDeps {
      src = "${gomuks-src}/web";
      hash = "sha256-5Es2Eq0xfzoB9RzGqn3xdlX2xeo+OjpGl3wDeXqrBlc=";
    };
  };

  patches = (old.patches or [ ]) ++ [
    (fetchpatch {
      # add support for MSC4441 profile notes
      url = "https://github.com/gomuks/gomuks/pull/744.patch";
      hash = "sha256-Mhvn+GqO9U7YVpU7B1oNPh+HV/i+TN/hFy99wTrWumc=";
    })
    (fetchpatch {
      # archivemuks: skip rooms without metadata in sync
      # fixes https://github.com/gomuks/gomuks/issues/777
      url = "https://github.com/gomuks/gomuks/pull/789.patch";
      hash = "sha256-TRezlOo5zb8pqfG/DhPrMJBKSe46tQTbCkB6ECbJNrs=";
    })
    (fetchpatch {
      # banners idk
      url = "https://git.squarebowl.club/plate/gomuks/commit/7ab5263153a55f25bb288b126964b1fcbee8e550.patch";
      hash = "sha256-Sc13mAyaqgrzOvGqvQ3FJ1scHy4+RFg6xaOE7kP/tuo=";
    })
    (fetchpatch {
      # banner fix
      url = "https://git.squarebowl.club/plate/gomuks/commit/ea55d607bc17efb4e90eb4dd4a154e6a70570d8c.patch";
      hash = "sha256-t3tFRvSsbUwE3rKVZWzsZgx0ZRzRVzoXJJXciOVLIVA=";
    })
    (fetchpatch {
      # more banner
      url = "https://git.squarebowl.club/plate/gomuks/commit/03a8161512d4bbd620f6aa7c91baa63818fe0ff1.patch";
      hash = "sha256-xSbJQib9f6On7MxDZ4FP83IrM436+GpyMtOjCwxeqKI=";
    })
    ./0001-web-timeline-add-links-to-referenced-events-in-react.patch
    ./0002-feat-don-t-select-matrix.org-as-the-populated-via.patch
    ./0003-feat-add-room-alias-to-settings-view.patch
    ./0004-add-buttons-to-jump-to-internal-dashboards.patch
    ./0005-composer-always-hide-the-more-obvious-fingerprints.patch
    ./0006-web-add-reportban-option-to-context-menu.patch
    ./0007-web-rightpanel-add-button-to-mass-unredact-messages.patch
  ];

  postPatch = (old.postPatch or "") + ''
    mkdir -p web/public/fonts
    cp ${twemoji-ttf} web/public/fonts/
  '';
})
