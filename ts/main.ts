import * as fs from "fs";

const re = /^-#\s+(?!(?:\|\|\s*)?<:.*:[0-9]+>\s*(?:\|\|)?$).*$/;

fs.writeFileSync("../gen/ts_gen.txt", "");

fs.readFileSync("../gen/gen.txt", "utf-8")
  .split("\n")
  .forEach((i) => {
    fs.appendFileSync("../gen/ts_gen.txt", re.test(i).toString() + "\n");
  });
