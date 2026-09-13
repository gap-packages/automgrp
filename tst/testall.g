LoadPackage("automgrp");
dirs := DirectoriesPackageLibrary("automgrp", "tst");
files := Filtered(DirectoryContents(dirs[1]), f -> EndsWith(f, ".tst"));
# automgrp05.tst holds the examples of the FR converters, which need the
# suggested package FR
if not IsPackageMarkedForLoading("fr", "") then
  files := Difference(files, ["automgrp05.tst"]);
fi;
TestDirectory(List(Set(files), f -> Filename(dirs[1], f)), rec(exitGAP := true));
