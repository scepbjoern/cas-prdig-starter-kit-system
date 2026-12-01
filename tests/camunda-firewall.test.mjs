import test from 'node:test';
import assert from 'node:assert/strict';
import {execFileSync} from 'node:child_process';
import {fileURLToPath} from 'node:url';
test('Camunda firewall: Windows diagnostics, 11 policy cases, no mutation and script syntax', {skip:process.platform!=='win32'},()=>{
 const result=JSON.parse(execFileSync('pwsh',['-NoProfile','-File',fileURLToPath(new URL('./camunda-firewall.test.ps1',import.meta.url))],{encoding:'utf8'}));
 assert.equal(result.cases,11);assert.equal(result.policyUnchanged,true);assert.equal(result.syntax,'ok');
});
