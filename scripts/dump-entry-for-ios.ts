import { mkdirSync, writeFileSync } from "node:fs";
import { join } from "node:path";
import { RAW } from "../data/verses-raw.ts";

const root = process.cwd();
const outDir = join(root, "ios/WTFBibleVerses/Resources");
mkdirSync(outDir, { recursive: true });
writeFileSync(join(outDir, "verses.json"), JSON.stringify(RAW), "utf8");
console.log(`Wrote ${RAW.length} verses to ${join(outDir, "verses.json")}`);
