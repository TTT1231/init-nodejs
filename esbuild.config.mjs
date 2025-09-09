// esbuild.config.mjs
import { build } from 'esbuild';
import { rmSync, existsSync } from 'fs';
import glob from 'fast-glob';

const outdir = 'dist';

// 先清空 dist 目录
if (existsSync(outdir)) rmSync(outdir, { recursive: true });

// 使用 glob 匹配所有 .ts,.js 文件，同时排除prisma生成的文件
// 保留目录结构，适合多入口打包
const entryPoints = await glob([
  'src/**/*.{ts,js}',
  '!src/common/prisma/generated/**/*',
]);

// 打包核心入口
await build({
  // entryPoints: ['./src/main.ts'], // 配置为多个入口
  entryPoints,
  outdir, // 输出到 dist 目录
  bundle: true, // 开启打包
  outbase: 'src', // 保持 src 目录结构
  platform: 'node', // 针对 Node.js 平台
  target: 'node18', // 目标 Node.js 版本
  format: 'esm', // 输出为 ESM 格式
  minify: false, // 不压缩代码，方便调试
  external: [
    // Node.js 内置模块
    'fs',
    'path',
    'http',
    'https',
    'url',
    'net',
    'dns',
    'tls',
    'child_process',
    'cluster',
    'os',
    'process',
    'querystring',
    'readline',
    'repl',
    'stream',
    'tty',
    'util',
    'v8',
    'vm',
    'zlib',
    // 大型外部依赖
    'express',
    'mongoose',
    'redis',
    'mysql2',
  ],
});
