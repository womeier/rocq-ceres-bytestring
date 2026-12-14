{
  ## DO NOT CHANGE THIS
  format = "1.0.0";

  attribute = "ceres-bs";
  default-bundle = "9.2";

  bundles."9.0" = { coqPackages = {
      coq.override.version = "9.0";
      metarocq.job = false;
      metarocq.override.version = "1.4-9.0.1";
    }; rocqPackages = {
      rocq-core.override.version = "9.0";
    };
  };
  bundles."9.1" = { coqPackages = {
      coq.override.version = "9.1";
      metarocq.job = false;
      metarocq.override.version = "1.4.1-9.1";
    }; rocqPackages = {
      rocq-core.override.version = "9.1";
    };
  };

  bundles."9.0".push-branches = ["master"];
  bundles."9.1".push-branches = ["master"];
  bundles."9.2" = {
    push-branches = [ "master" "rocq-9.2-9.3" ];
    rocqPackages = {
      rocq-core.override.version = "9.2";
      rocq-core.job = false;
      coq.override.version = "9.2";
      coq.job = false;
      metarocq.job = false;
      metarocq.override.version = "1.5.1-9.2";
    };
  };
  bundles."9.3" = {
    push-branches = [ "master" "rocq-9.2-9.3" ];
    rocqPackages = {
      rocq-core.override.version = "9.3";
      rocq-core.job = false;
      coq.override.version = "9.3";
      coq.job = false;
      metarocq.job = false;
      metarocq.override.version = builtins.fetchTarball {
        url = "https://github.com/MetaRocq/metarocq/archive/1e7e0c8d8f7ece44be1a151073c091c30508cb2b.tar.gz";
        sha256 = "0bcgjvw1k1q7yxmxky88zf1f8xhxw1jlfcr54vkmqj0jrxd7wirz";
      };
      # The 9.3 branch still uses rocq makefile, unlike MetaRocq's Dune development branch.
      metarocq-utils.job = false;
      metarocq-utils.overrideAttrs = {
        buildPhase = ''make -C utils -j "$NIX_BUILD_CORES"'';
        installPhase = ''make -C utils install COQLIBINSTALL="$out/lib/coq/9.3/user-contrib"'';
      };
    };
  };

  cachix.coq = {};
  cachix.coq-community = {};
  cachix.metarocq = {};
  cachix.peregrine = {};
}
