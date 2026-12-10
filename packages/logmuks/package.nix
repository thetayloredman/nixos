{
  lib,
  fetchpatch,
  callPackage,
  fetchNpmDeps,

  gomuks-web,
  gomuks-src,
  twemoji-src,
}:

let
  twemoji-fonts = callPackage ./twemoji-fonts.nix { inherit twemoji-src; };
in
gomuks-web.overrideAttrs (old: {
  src = old.src // gomuks-src;
  vendorHash = "sha256-V8NEW7NWNVIjNUWcbJ9Zl8cnQlu/LO1TUu8pdhDq3hI=";
  env = old.env // {
    npmDeps = fetchNpmDeps {
      src = "${gomuks-src}/web";
      hash = "sha256-JbrY5NuX5418264KpnAw1as4KRrdpak6AGFEI4rjFcc=";
    };
  };

  patches = (old.patches or [ ]) ++ [
    (fetchpatch {
      # add support for MSC4441 profile notes
      url = "https://github.com/gomuks/gomuks/pull/744.patch";
      hash = "sha256-FE1lQgbfRnpwNA9tZWOK5TGztNDT4Ym8iYlYVkmOu7M=";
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
    cp ${twemoji-fonts}/share/fonts/truetype/twemoji-colrv0.ttf web/public/fonts/
  '';
})
