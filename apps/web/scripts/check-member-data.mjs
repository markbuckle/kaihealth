// Proves the database gives the dashboard exactly what the demo content does: runs getMember()
// and getHomeSummary() once per source and compares the results. Needs the local database and
// apps/web/.env.local (docs/database.md). Not part of CI, which has no database.
import assert from 'node:assert/strict';
import { once } from 'node:events';
import { existsSync } from 'node:fs';
import * as nodeModule from 'node:module';
import { fileURLToPath } from 'node:url';
import { isMainThread, parentPort, Worker } from 'node:worker_threads';

if (isMainThread) await compare();
else await report();

async function compare() {
  if (!process.features.typescript) {
    console.error(
      `check:member-data needs Node 22.18 or later, which runs TypeScript files directly. This is Node ${process.versions.node}.`,
    );
    process.exit(1);
  }
  const envFile = fileURLToPath(new URL('../.env.local', import.meta.url));
  if (existsSync(envFile)) process.loadEnvFile(envFile);

  const [demo, database] = await Promise.all(['demo', 'database'].map(readFrom));
  let failed = false;
  for (const name of Object.keys(demo)) {
    try {
      assert.deepStrictEqual(database[name], demo[name]);
      console.log(`same       ${name}()`);
    } catch (error) {
      failed = true;
      console.error(`different  ${name}()\n${error.message}`);
    }
  }
  if (failed) process.exitCode = 1;
}

// The source is read once per process, so each one gets its own worker.
async function readFrom(source) {
  const worker = new Worker(new URL(import.meta.url), {
    env: { ...process.env, MEMBER_DATA_SOURCE: source },
  });
  const [result] = await once(worker, 'message');
  await worker.terminate();
  return result;
}

async function report() {
  // stand-ins for the two imports that only work inside Next.js
  const stubs = {
    'server-only': 'data:text/javascript,',
    'next/server': 'data:text/javascript,export const connection = async () => {}',
  };
  // Next.js resolves relative imports without an extension; Node needs the .ts
  nodeModule.registerHooks({
    resolve(specifier, context, next) {
      if (stubs[specifier]) return { url: stubs[specifier], shortCircuit: true };
      const isAppImport = specifier.startsWith('.') && !context.parentURL?.includes('node_modules');
      if (!isAppImport) return next(specifier, context);
      return { ...next(`${specifier}.ts`, context), format: 'module-typescript' };
    },
  });
  const { getMember, getHomeSummary } = await import('../lib/member-data');
  parentPort.postMessage({
    getMember: await getMember(),
    getHomeSummary: await getHomeSummary(),
  });
}
