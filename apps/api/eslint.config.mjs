import { createRequire } from "node:module";
import babelParser from "@babel/eslint-parser";
import globals from "globals";

const require = createRequire(import.meta.url);

/** @type {import("eslint").Linter.Config[]} */
export default [
  { ignores: ["eslint.config.mjs", "dist/**"] },
  {
    files: ["src/**/*.ts"],
    languageOptions: {
      parser: babelParser,
      parserOptions: {
        requireConfigFile: false,
        babelOptions: {
          presets: [require.resolve("@babel/preset-typescript")],
          plugins: [["@babel/plugin-proposal-decorators", { version: "legacy" }]],
        },
      },
      globals: {
        ...globals.node,
      },
    },
    rules: {},
  },
];
