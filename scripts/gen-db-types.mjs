import { execFileSync } from "node:child_process";
import { writeFileSync } from "node:fs";
import { createRequire } from "node:module";
import { dirname, join } from "node:path";
import { fileURLToPath } from "node:url";

const require = createRequire(import.meta.url);
const supabaseCli = require.resolve("supabase/dist/supabase.js");
const outputPath = join(dirname(fileURLToPath(import.meta.url)), "..", "src", "lib", "database.types.ts");

const types = execFileSync(
  process.execPath,
  [supabaseCli, "gen", "types", "--lang", "typescript", "--schema", "public"],
  { encoding: "utf8" },
);

writeFileSync(outputPath, types);
